# Skill: yt-dlp

> Downloader de áudio/vídeo do YouTube e 1000+ sites. GPLv3+, ~100k stars, padrão da indústria.

## Para que serve
Baixar áudio/vídeo do YouTube, Twitter, Instagram, TikTok, Vimeo, Twitch, etc. para estudo, transcrição, arquivamento. Extração de áudio em MP3, M4A, Opus, etc.

## Quando usar
- Baixar áudio de videoaulas, podcasts, talks para transcrição/estudo offline
- Arquivar conteúdo que pode ser removido
- Extrair áudio para pipeline de Whisper/ASR

## Quando NÃO usar
- Download de vídeo completo sem necessidade (espaço, banda, tempo)
- Sites com DRM/proteção (não funciona)
- Uso comercial sem verificar ToS do site alvo

## Instalação no Termux (ARM64)
```bash
# ffmpeg já vem no Ubuntu proot / Termux
pipx install yt-dlp
# ou: pip install --break-system-packages yt-dlp (se não usar pipx)
```

## Comandos principais
```bash
# Áudio apenas (MP3, melhor qualidade)
yt-dlp -x --audio-format mp3 --audio-quality 0 "URL" -o "arquivo.%(ext)s"

# Áudio apenas (M4A/AAC nativo, sem re-encode)
yt-dlp -x --audio-format m4a "URL"

# Lista formatos disponíveis
yt-dlp -F "URL"

# Baixar playlist (só áudio)
yt-dlp -x --audio-format mp3 "PLAYLIST_URL"

# Com cookies (vídeos privados/age-restricted)
yt-dlp --cookies cookies.txt "URL"

# Legendas automáticas (se disponíveis)
yt-dlp --write-auto-subs --sub-lang pt --skip-download "URL"

# Atualizar yt-dlp
pipx upgrade yt-dlp
```

## Exemplos reais (testados na TASK-002 e TASK-003)
```bash
# TASK-002: Download áudio MP3
yt-dlp -x --audio-format mp3 --audio-quality 0 "https://youtu.be/REfJlJY5j7w" -o "/tmp/teste.%(ext)s"
# Resultado: 14MB MP3, formato fonte 251 (opus/webm) → ffmpeg → MP3, ~15MB/s

# TASK-003: Tentativa de legendas pt-BR (falhou HTTP 429 rate limit)
yt-dlp --write-auto-subs --sub-lang pt --skip-download "https://youtu.be/REfJlJY5j7w" -o "/tmp/bruno_medeiros.%(ext)s"
# Erro: HTTP Error 429: Too Many Requests
# Legendas disponíveis (listadas com --list-subs): pt, pt-orig, en, en-orig, etc.
```

## Limites no celular (Redmi Note 15 Pro, 8GB, Termux)
- **Espaço**: Vídeo 1080p ~50-200MB/min; áudio MP3 ~1-2MB/min
- **Bateria**: Download + ffmpeg encode = CPU intensivo (~5-10% bateria por hora de vídeo)
- **Rede**: Precisa conexão estável; resume automático em falha (`-R infinite`)
- **Armazenamento**: yt-dlp + ffmpeg ~50MB; cache em `~/.cache/yt-dlp/`
- **JS runtime**: Warning "No supported JavaScript runtime" — YouTube usa extraction via deno; funciona mas alguns formatos/legendas podem faltar. `deno` não disponível no apt ARM64 Ubuntu proot.
- **Rate limit YouTube**: HTTP 429 em downloads sequenciais de legendas — aguardar ou usar IP diferente.

## O que aprendi (atualizado pós-TASK-003)
- `pipx` isola no venv — não quebra Python do sistema (PEP 668)
- `-x` extrai áudio + deleta vídeo original (use `-k` para manter)
- `--audio-quality 0` = melhor qualidade VBR
- Formato 251 (opus/webm) é padrão de áudio do YouTube; ffmpeg converte pra MP3
- Warning de JS runtime é inofensivo pra maioria dos casos; `deno` resolve se disponível
- **Legendas automáticas**: disponíveis mas rate-limited (HTTP 429). `--list-subs` mostra idiomas. Se falhar, use conhecimento prévio + resumo externo.
- **Arquivo grande não vai no git** — MP3 fica só no `/tmp` ou storage local
- Funciona bem no Ubuntu proot/Termux ARM64

## Referências
- Repo: https://github.com/yt-dlp/yt-dlp
- Wiki: https://github.com/yt-dlp/yt-dlp/wiki
- Installation: https://github.com/yt-dlp/yt-dlp/wiki/Installation
- Formatos: `yt-dlp -F URL`
- Legendas: `yt-dlp --list-subs URL`