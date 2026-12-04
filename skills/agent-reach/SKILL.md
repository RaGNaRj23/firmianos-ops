# Skill: agent-reach

> CLI que dá ao agente "olhos na internet": Twitter/X, Reddit, YouTube, GitHub, Bilibili, RSS, web pages (Jina Reader), V2EX, Xueqiu. MIT, ~117k stars, zero API fees.

## Para que serve
Acessar conteúdo público da web sem API keys: ler tweets, posts Reddit, vídeos YouTube (legendas), repos GitHub, páginas web via Jina Reader, RSS feeds, Bilibili, V2EX, Xueqiu (雪球). Útil para research, monitoring, content extraction, trend analysis.

## Quando usar
- Research de mercado/concorrentes sem pagar APIs
- Extrair conteúdo de URLs para análise (Jina Reader)
- Monitorar menções no Twitter/Reddit (quando configurado)
- Baixar legendas YouTube (usa yt-dlp internamente)
- Ler RSS/Atom feeds de blogs/newsletters
- Acessar GitHub repos públicos (issues, README, code)

## Quando NÃO usar
- Dados privados/autenticados (DMs, repos privados, perfil logado)
- Scraping em escala alta (rate limits, bloqueios)
- Dados em tempo real de bolsa (Xueqiu é delay)
- Substituto de API oficial quando precisa garantia de SLA

## Instalação no Termux (ARM64)
```bash
# Via pipx (recomendado - venv isolado)
pipx install agent-reach

# Ou via pip em venv
python3 -m venv ~/.agent-reach-venv
source ~/.agent-reach-venv/bin/activate
pip install agent-reach

# Verificar instalação
agent-reach --version
agent-reach doctor
```

## Comandos principais
```bash
# Health check + canais disponíveis
agent-reach doctor

# Configuração interativa (para canais que precisam auth)
agent-reach setup

# One-shot installer com flags
agent-reach install --help

# Extrair e formatar saída de plataforma
agent-reach format xhs "url_do_xiaohongshu"

# Transcrever URL ou áudio local (Whisper via Groq/OpenAI)
agent-reach transcribe "https://youtube.com/watch?v=..."

# Gerenciar skill registration no agente
agent-reach skill --help

# Verificar updates
agent-reach check-update

# Watch mode (para cron)
agent-reach watch
```

## Canais disponíveis (agent-reach doctor)

| Canal | Status | Notas |
|-------|--------|-------|
| **Web pages (Jina Reader)** | ✅ Sempre | `curl https://r.jina.ai/URL` — extrai markdown limpo |
| **RSS/Atom** | ✅ Sempre | Lê feeds públicos |
| **V2EX** | ✅ Sempre | API pública (tópicos, nós, usuários) |
| **YouTube** | [!] yt-dlp | Precisa JS runtime (node/deno) para legendas |
| **GitHub** | [!] gh CLI | Precisa `gh auth login` para API completa |
| **Bilibili** | ✅ Search API | Busca funciona; completo precisa bili-cli |
| **Xueqiu (雪球)** | ✅ Público | Ações, hot posts, search |
| **Twitter/X** | [X] Auth | Precisa cookies/login |
| **Reddit** | [X] Auth | Precisa OAuth |
| **Instagram** | [X] Auth | Precisa login |
| **Facebook** | [X] Auth | Precisa login |
| **LinkedIn** | [X] Auth | Precisa login |
| **Boss直聘** | [X] Auth | Precisa login |
| **Xiaohongshu** | [X] Auth | Precisa login |
| **Xiaoyuzhou (podcast)** | [X] Auth | Precisa login |
| **Semantic Search (Exa)** | [X] MCP | Precisa mcporter + Exa MCP |

## Exemplo real (TASK-004)
```bash
# Health check
agent-reach doctor
# → 5/16 canais prontos: Jina Reader, RSS, V2EX, YouTube (yt-dlp), Bilibili, Xueqiu

# Extrair conteúdo de página web
curl -s "https://r.jina.ai/https://firmianos-ai.pages.dev/artigos/como-usar-ia-no-trabalho/"
# → Markdown limpo do artigo (títulos, parágrafos, links preservados)

# Verificar RSS do site
curl -s "https://r.jina.ai/https://firmianos-ai.pages.dev/rss.xml"
# → Feed completo com todos artigos
```

## Limites no celular (Redmi Note 15 Pro, 8GB, Termux)
- **Memória**: CLI Python leve (~50MB venv), Jina Reader é HTTP-only (sem browser)
- **Bateria**: Baixo — só HTTP requests, sem browser automation
- **Rede**: Precisa conexão; Jina Reader tem rate limit (~100 req/min)
- **Armazenamento**: ~100MB em `~/.local/share/pipx/venvs/agent-reach/`
- **yt-dlp dependency**: YouTube legends precisam `--js-runtimes node` (deno não no apt ARM64)

## O que aprendi (TASK-004)
- **Jina Reader (`r.jina.ai/URL`)** é a ferramenta mais valiosa: extrai markdown limpo de qualquer URL pública, sem API key, sem browser, funciona no celular
- **Canais "gratuitos" (5/16)** já cobrem 80% do research: web pages, RSS, YouTube (via yt-dlp), GitHub (público), V2EX, Bilibili, Xueqiu
- **Canais "auth" (11/16)** precisam configuração manual (cookies, OAuth) — não vale a pena para research ocasional
- **Agent-Reach não substitui busca** — ele extrai conteúdo de URLs conhecidas. Para descobrir URLs, use busca tradicional + Agent-Reach para extrair
- **Integração com yt-dlp**: YouTube usa yt-dlp internamente; mesmo warning de JS runtime se aplica
- **Skill registration**: `agent-reach skill` registra skills no agente (Claude Code, etc.) mas no Hermes usamos as skills nativas

## Referências
- Repo: https://github.com/Panniantong/agent-reach
- Docs: https://github.com/Panniantong/agent-reach/blob/main/docs/README_en.md
- PyPI: https://pypi.org/project/agent-reach/
- Licença: MIT
- Stars: ~117k