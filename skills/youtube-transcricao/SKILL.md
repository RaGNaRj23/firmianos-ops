# Skill: YouTube Transcrição com PO Token

> Ferramenta: `bgutil-ytdlp-pot-provider` + `yt-dlp`
> Instalado via: HTTP server mode (opção a) — mais rápido e confiável no celular

## Para que serve
Baixar legendas/transcrições nativas do YouTube (endpoint `timedtext`) que exigem **PO Token (Proof-of-Origin)**. Sem o token, o YouTube retorna HTTP 429 de **qualquer IP**.

## Quando usar
- Precisar de legenda/transcrição completa de vídeo do YouTube
- `yt-dlp --write-auto-subs` falha com HTTP 429
- Vídeos com múltiplas faixas de áudio/dublagem (pode precisar `--sub-lang <lang>-orig`)

## Quando NÃO usar
- Só precisa de metadados do vídeo (use `yt-dlp --skip-download --print-json`)
- IP residencial limpo sem rate limit (token não necessário)
- Precisa de cookies de conta logada (token não resolve "Sign in to confirm you're not a bot" em IP de datacenter)

## O que é o PO Token e o que ele NÃO resolve
- **O que faz**: Gera token criptográfico que faz o tráfego parecer vir do cliente web oficial do YouTube. Necessário para o endpoint `timedtext` desde 2024.
- **O que NÃO resolve**: 
  - 403/bot check baseado em IP (datacenter, VPN, proxy) — precisa cookies
  - Vídeos privados, deletados, com restrição de idade ou região
  - Legendas que não existem (use `--list-subs` antes)

## Instalação no Termux / Ubuntu proot (modo HTTP server)

### Pré-requisitos
- `yt-dlp >= 2025.05.22` (verifique: `yt-dlp --version`)
- Node.js `>= 22` (verifique: `node --version`)
- `git`, `pipx` (para yt-dlp)

### Passos exatos (copiados do README oficial)

```bash
# 1. Clone no version tag exato do plugin
git clone --single-branch --branch 2.0.2 https://github.com/Brainicism/bgutil-ytdlp-pot-provider.git
cd bgutil-ytdlp-pot-provider/server

# 2. Instale deps Node (Termux: rode antes o workaround do canvas se npm ci falhar)
# mkdir ~/.gyp && echo "{'variables':{'android_ndk_path':''}}" > ~/.gyp/include.gypi
# pkg install libvips xorgproto
npm ci
npx tsc

# 3. Instale o plugin Python NO MESMO AMBIENTE do yt-dlp (pipx)
pipx inject yt-dlp bgutil-ytdlp-pot-provider

# 4. Inicie o servidor HTTP (porta padrão 4416, só localhost)
node build/main.js --port 4416 &
# Deixe rodando em background; systemd/cron/Termux:Boot pode gerenciar
```

> **Nota**: O modo script (opção b) NÃO é recomendado no celular — cada chamada spawn Node.js (~30-60s só no version check) e estoura timeout do yt-dlp (15s). O servidor HTTP mantém o processo quente.

## Verificação de que o provedor está ativo

```bash
# Deve listar o provider HTTP e mostrar "Generating a ... PO Token"
yt-dlp -v --skip-download --write-auto-subs --sub-lang pt --extractor-args "youtube:player-client=web" "https://youtu.be/VIDEO_ID" 2>&1 | grep -E "(PO Token Providers|Generating.*PO Token)"
```

Saída esperada:
```
[debug] [youtube] [pot] PO Token Providers: bgutil:http-2.0.2 (external), ...
[youtube] [pot:bgutil:http] Generating a gvs PO Token for web client via bgutil HTTP server
```

Se só lista providers mas **não** aparece "Generating", o fluxo PO Token não foi disparado — tente `--extractor-args "youtube:player-client=mweb,tv,web_safari"`.

## Comandos principais com exemplo real

```bash
# Listar legendas disponíveis (não precisa token)
yt-dlp --skip-download --list-subs "https://youtu.be/9bvlMO-B7iY"

# Baixar legenda original em português (pt-orig evita faixa traduzida)
yt-dlp --skip-download --write-auto-subs --sub-lang pt-orig --sub-format vtt \
  --extractor-args "youtube:player-client=web" \
  --ignore-no-formats-error --no-check-formats \
  "https://youtu.be/9bvlMO-B7iY" -o "/tmp/video.%(ext)s"

# Se falhar "Did not get any data blocks": IP de datacenter bloqueado → precisa cookies
# yt-dlp --cookies cookies.txt ...
```

## Limites no celular (Termux / Ubuntu proot ARM64)

| Limite | Detalhe |
|--------|---------|
| **IP de datacenter** | PO token gera, mas download de legenda falha com "Did not get any data blocks". Precisa `--cookies` de conta logada. |
| **SABR streaming** | YouTube força SABR-only em alguns clientes → `--ignore-no-formats-error --no-check-formats` ajuda. |
| **JS runtime** | Node.js 22+ obrigatório. Deno 2+ alternativa. Sem JS runtime = yt-dlp não extrai formatos YouTube. |
| **RAM/CPU** | Servidor HTTP ~50-100 MB RAM, CPU baixa. Roda em background. |
| **canvas (npm ci)** | No Termux real pode falhar — workaround no README. No proot Ubuntu `apt install libvips-dev` resolve. |
| **Versões** | Plugin e servidor **devem combinar** (tag 2.0.2 para ambos). Verifique: `yt-dlp -v` mostra `bgutil:http-2.0.2`. |

## O que aprendi usando

1. **Agent-Reach (já instalado) NÃO resolve** — sua transcrição é áudio→Whisper (precisa API key Groq/OpenAI), não legendas nativas.
2. **Modo script (opção b) falha no celular** — timeout de 15s do yt-dlp vs 30-60s do `generate_once.js --version`. Use servidor HTTP.
3. **PO token gera, mas IP datacenter bloqueia download** — erro "Did not get any data blocks" = precisa cookies. Não compre proxy.
4. **Selecione `pt-orig`** — vídeos dublados podem resolver para legenda traduzida (também dá 429). `--sub-lang pt-orig` pega a transcrição nativa.
5. **Player client importa** — `web` funcionou para gerar token; `tv`/`mweb`/`web_safari` são fallbacks. Teste combinações.
6. **Versões devem casar** — plugin 2.0.2 + servidor tag 2.0.2. `yt-dlp -v` confirma `bgutil:http-2.0.2`.

## Versões instaladas (registro)
- yt-dlp: 2026.11.23
- Node.js: 22.23.4
- bgutil-ytdlp-pot-provider plugin: 2.0.2 (via pipx inject)
- bgutil-ytdlp-pot-provider server: 2.0.2 (tag 2.0.2, build local)
