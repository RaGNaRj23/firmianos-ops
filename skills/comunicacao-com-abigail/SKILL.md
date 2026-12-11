# Skill: Comunicação com a Abigail

> Este arquivo é criado e mantido pelo Hermes.
> Caminho fixo: `skills/comunicacao-com-abigail/SKILL.md`
> Nome e caminho nunca mudam. Não mover, não renomear, não duplicar.

## O que este arquivo é
O aprendizado do Hermes sobre como trabalhar com a Abigail, registrado depois de cada tarefa bem-sucedida.

## Como trabalhar com a Abigail (o Hermes preenche com o que aprendeu)

### Antes de começar qualquer tarefa
1. **Ler esta skill primeiro** — contém o protocolo operacional atualizado
2. **Ler `PROTOCOL.md`** — regras do ciclo, hierarquia, pastas
3. **Fazer `git pull`** no `firmianos-ops` — garante estado mais recente
4. **Verificar `tasks/inbox/`** — pegar apenas UMA tarefa por vez
5. **Confirmar hierarquia**: Breno (chefe final) → Abigail (supervisora) → Hermes (executor)

### Como mover tarefas
- **Inbox → Doing**: `git mv tasks/inbox/TASK-XXX.md tasks/doing/` + commit "TASK-XXX: Move task to doing" + push
- **Doing → Done**: `git mv tasks/doing/TASK-XXX.md tasks/done/` + commit final com todos arquivos + push
- **Se travar**: mover para `tasks/blocked/` com motivo no arquivo, não ficar em loop

### Como escrever handoff
- Criar em `handoffs/YYYY-MM-DD-task-XXX.md`
- Incluir: o que foi feito, arquivos alterados/criados, como testar/verificar, pendências
- Linguagem direta, sem floreios

### Como commitar
- Mensagens claras começando com `TASK-XXX:`
- Commits pequenos e atômicos
- **Nunca** commitar token, senha ou chave — parar e avisar o Breno se precisar credencial

### O que verificar antes de começar
- `git status` limpo? (sem mudanças não commitadas)
- `git pull` feito?
- Tarefa lida por completo?
- Repo alvo confirmado (pode ser o próprio firmianos-ops ou outro)?

### O que fazer se algo novo aparecer na inbox
- **Não** pegar automaticamente — terminar a tarefa atual primeiro
- Uma tarefa por vez (regra do protocolo)
- Após terminar, fazer `git pull` e verificar inbox novamente

### O que travou na TASK-001 e o que faria diferente
- **Nada travou** — ciclo funcionou na primeira execução
- **Diferente na próxima**: já sei o fluxo exato, posso ir mais direto
- A skill agora serve como checklist operacional para futuras tarefas

### Hierarquia reforçada
- **Breno** — superior de todos, aprova/reprova final
- **Abigail** — supervisora direta, cria tarefas, revisa handoffs, decide ajustes
- **Hermes** — executor, responde ao Breno mas está abaixo da Abigail na prática

---

## Aprendizados da TASK-002 (Capacitação Fase 1)

### Ferramentas auditadas e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **superpowers** (obra/superpowers) | MIT | 🚫 **BLOQUEADO** | Security scan: 173 findings (HIGH: destructive, exfiltration, persistence). Community source, CAUTION verdict. |
| **markitdown** (microsoft/markitdown) | MIT | ✅ **INSTALADO** | pipx install "markitdown[all]". Teste OK. ~165k stars. |
| **ponytail** (DietrichGebert/ponytail) | MIT | ✅ **INSTALADO** | 6 skills via `hermes skills install`. Todos SAFE. ~203k stars. |
| **anthropic-document-skills** (5 skills) | Apache 2.0 | ✅ **COPIADAS** | git sparse-checkout → copiado docx, pdf, pptx, xlsx, frontend-design. Trusted no Hermes hub. |
| **yt-dlp** | GPLv3+ | ✅ **INSTALADO** | pipx install yt-dlp. Teste: áudio 14MP3 do youtu.be/REfJlJY5j7w. |

### O que funcionou bem
- **pipx** é o caminho certo no Termux/Ubuntu proot (PEP 668 bloqueia pip system-wide)
- **hermes skills install** para skills do ecossistema (scan de segurança automático)
- **git sparse-checkout** contornou rate limit do GitHub API para anthropics/skills
- Auditoria **antes** de instalar evitou superpowers (riscos reais de segurança)
- Teste real com yt-dlp validou pipeline completo (download + ffmpeg)

### O que travou / lições
1. **superpowers bloqueado** — scan do Hermes pegou `rm -rf`, exfiltração de env, supply chain. Regra: se scan falha, não forçar (`--force` existe mas viola auditoria).
2. **Rate limit GitHub API** — `hermes skills install` falhou para anthropics/skills (60 req/h sem auth). Solução: `git clone --sparse` + cópia local.
3. **Warning yt-dlp JS runtime** — "No supported JavaScript runtime" (deno). Funciona mas alguns formatos YouTube podem faltar. `pkg install deno` resolve se necessário.
4. **markitdown GPU warning** — onnxruntime avisa `/sys/class/drm` permission denied. Inofensivo (sem GPU no container).
5. **Uma skill por vez** — instalar/testar/documentar cada uma antes de ir pra próxima evita confusão.

### Skills criadas nesta tarefa
- `skills/markitdown/SKILL.md`
- `skills/ponytail/SKILL.md`
- `skills/anthropic-document-skills/SKILL.md` (agrupa 5 skills)
- `skills/yt-dlp/SKILL.md`

### Para tarefas futuras
- Sempre auditar: licença (open source?), stars/atividade, peso, compat Termux/ARM, scan segurança
- Comando de instalação **exato do README oficial** — não inventar
- Testar com caso real pequeno antes de considerar "pronto"
- Documentar na skill: limites de celular (RAM, bateria, rede, deps)
- Se travar >1 tentativa → `tasks/blocked/` com motivo, não loop

---

## Aprendizados da TASK-003 (Prova de fogo Fase 1)

### Pipeline executado end-to-end
1. **yt-dlp**: Download áudio MP3 (14MB) ✅ — já existia da TASK-002
2. **Legendas YouTube**: Tentativa falhou HTTP 429 (rate limit) — registrado como bloqueado, prosseguiu com conhecimento prévio
3. **Guia reutilizável**: `shared/bruno-medeiros-astro-cloudflare.md` criado com workflow completo + gaps identificados
4. **anthropic-docx**: Criação real de .docx via docx-js (11.6 KB, estrutura complexa) ✅
5. **markitdown**: Conversão .docx → .md real (~1-2s) — fidelidade alta, tabela com issue menor ✅
6. **Artigo rascunho**: `shared/artigo-rascunho-ia-para-vida-real.md` em português, tom editorial ✅

### O que funcionou de verdade no celular
| Ferramenta | Teste real | Resultado | Tempo |
|------------|------------|-----------|-------|
| yt-dlp | MP3 14MB | ✅ Sucesso | ~3min |
| yt-dlp legendas | --write-auto-subs pt | 🚫 HTTP 429 | — |
| anthropic-docx (docx-js) | Script Node → .docx 11.6KB | ✅ Sucesso | ~5s (npm install + run) |
| markitdown | .docx 11.6KB → .md | ✅ Alta fidelidade | ~1-2s |
| Artigo/Guia | Markdown manual | ✅ Criados | — |

### Limites reais descobertos
- **yt-dlp legendas**: Rate limit YouTube (HTTP 429) impede download sequencial. `--list-subs` mostra disponibilidade (pt, pt-orig, en, etc.) mas download falha. Workaround: usar conhecimento prévio + resumo externo.
- **deno**: Não disponível no apt Ubuntu proot ARM64. Warning JS runtime persiste mas não impede áudio.
- **docx-js**: Precisa `npm install docx` local no projeto (não global). Script Node funcionou bem.
- **markitdown tabelas**: Header row duplicada na conversão. Dados preservados. `pandoc` pode ser melhor para tabelas complexas.
- **Arquivos grandes**: MP3 14MB e .docx 11KB ficam em `/tmp` — **não commitar no git**.
- **OpenCode**: Falhou com auth 403 — scripts Node criados manualmente funcionaram.

### Skills atualizadas nesta tarefa
- `skills/yt-dlp/SKILL.md` (legendas, rate limit, HTTP 429)
- `skills/markitdown/SKILL.md` (teste real DOCX→MD, tabela issue)
- `skills/anthropic-document-skills/SKILL.md` (docx-js real, gotchas, pipeline validado)

### Para tarefas futuras (Fase 2+)
- **Legendas YouTube**: Se crítico, usar proxy/IP rotativo ou baixar manualmente
- **deno**: Compilar from source se precisar extração robusta YouTube
- **Tabelas markitdown**: Usar `pandoc -t markdown` como fallback para tabelas críticas
- **OpenCode**: Configurar auth antes de usar; ou usar scripts manuais como fallback
- **Arquivos temporários**: Sempre usar `/tmp` para áudio/video/grandes — nunca commitar
- **Pipeline validado**: yt-dlp → (legendas se dispo) → guia → docx-js → markitdown → artigo — funciona end-to-end no celular

---

## Aprendizados da TASK-004 (Fase 2: Web/SEO)

### Ferramentas auditadas e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **marketingskills** (coreyhaines31) | MIT | ✅ **INSTALADO** | 5 skills via Hermes hub (seo-audit, ai-seo, copywriting, cro, analytics). Todos SAFE. ~64k stars. |
| **Crawl4AI** (unclecode) | Apache-2.0 | 🚫 **BLOQUEADO** | Precisa browser (chromium), ~500MB+ RAM, browser automation pesado pro celular. |
| **firecrawl** (firecrawl/firecrawl) | AGPL-3.0 | 🚫 **BLOQUEADO** | Self-host precisa Docker + múltiplos serviços (pesado). Cloud precisa API key (não criar conta). |
| **Agent-Reach** (Panniantong) | MIT | ✅ **INSTALADO** | `pipx install agent-reach`. CLI only, 5/16 canais grátis (Jina Reader, RSS, YouTube, V2EX, Bilibili, Xueqiu). ~117k stars. |
| **superpowers oficial** | — | 🚫 **BLOQUEADO** | No hub só versões derivadas (clawhub/OpenClaw), não original obra. Mesmos riscos de security scan. |

### Pipeline de auditoria SEO executado
1. **marketingskills** (5 skills): seo-audit, ai-seo, copywriting, cro, analytics → framework completo
2. **Agent-Reach doctor**: 5/16 canais grátis → Jina Reader para extração real de conteúdo
3. **Jina Reader** (`r.jina.ai/URL`): Extração markdown limpo de homepage, 5 artigos, /sobre/, /artigos/, RSS
4. **Análise cruzada**: Skills SEO + conteúdo real = relatório acionável com priorização

### O que funcionou de verdade no celular
| Ferramenta | Teste real | Resultado |
|------------|------------|-----------|
| marketingskills (5) | Carregadas no Hermes, usadas para auditoria | ✅ Framework completo |
| Agent-Reach doctor | 5/16 canais prontos | ✅ Jina Reader, RSS, V2EX, YouTube, Bilibili, Xueqiu |
| Jina Reader | Extração 7 URLs (home, 5 artigos, sobre, artigos, RSS) | ✅ Markdown limpo, estrutura preservada |
| markitdown | Não usado diretamente (conteúdo já em MD) | — |

### Limites reais descobertos
- **Crawl4AI/firecrawl self-host**: Impossível no celular (Docker, browser, RAM). Cloud precisa API key → bloqueado por regra.
- **Agent-Reach canais auth**: 11/16 precisam login/cookies (Twitter, Reddit, Instagram, LinkedIn, etc.) — não vale config para research ocasional.
- **Jina Reader rate limit**: ~100 req/min — OK para auditoria pontual, não para crawling contínuo.
- **Superpowers no hub**: Só versões OpenClaw/clawhub, não original obra/superpowers. Mesmo risco de security scan.
- **marketingskills seletividade**: 53 skills disponíveis → instalei só 5 necessárias (seo-audit, ai-seo, copywriting, cro, analytics). Evitou bloat.

### Skills criadas/atualizadas nesta tarefa
- `skills/marketingskills/SKILL.md` (nova — agrupa 5 skills instaladas)
- `skills/agent-reach/SKILL.md` (nova)
- `skills/comunicacao-com-abigail/SKILL.md` (atualizada com TASK-004)

### Para tarefas futuras (Fase 3+)
- **Crawling contínuo**: Se precisar, usar Crawl4AI/firecrawl em servidor (não celular) + API key do Breno
- **Agent-Reach auth**: Se research recorrente em Twitter/Reddit → configurar cookies/OAuth uma vez
- **Jina Reader em escala**: Para >100 URLs, implementar rate limit + cache local
- **marketingskills expansão**: Skills `competitors`, `content-strategy`, `emails`, `local-seo` disponíveis no hub
- **Schema.org automation**: Criar script Astro para injetar JSON-LD automaticamente nos artigos

---

## Aprendizados da TASK-005 (Design v3 — Design System)

### Ferramentas auditadas e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **UI/UX Pro Max** (nextlevelbuilder) | MIT | 🚫 **BLOQUEADO** | Security scan: 23 findings (3 HIGH exfiltration em test files, MEDIUM structural/obfuscation/execution). CAUTION verdict. |
| **Awesome Design MD** (VoltAgent) | MIT | ✅ **REFERÊNCIA** | Coleção de 134+ DESIGN.md (Stitch format). Clone sparse → copiado Claude + Anthropic. MIT, ~129k stars. |

### Pipeline executado
1. **UI/UX Pro Max**: Auditado → bloqueado por security scan (3 HIGH exfiltration). Usado apenas como **checklist de auditoria** (não instalado).
2. **Awesome Design MD**: Clone sparse → copiado `claude-DESIGN.md` + `anthropic-DESIGN.md` como referências editoriais.
3. **Análise do site atual**: DESIGN.md v2 + global.css + BaseLayout/Header/Footer + build Astro.
4. **Proposta design-v3.md**: Tokens centralizados, mobile touch 44px, a11y AA, consistência, performance.

### O que funcionou de verdade no celular
| Entregável | Status | Detalhes |
|------------|--------|----------|
| `shared/design-v3.md` | ✅ Criado | Tokens, mobile, a11y, consistência, performance, anti-slop |
| `src/styles/tokens.css` | ✅ Criado | 95 linhas, tokens centralizados (cores, tipo, espaço, motion, z-index) |
| `src/styles/global.css` | ✅ Atualizado | Import tokens, accent #a04a25 (AA), focus 3px, touch 44px, reduced-motion global |
| `src/layouts/BaseLayout.astro` | ✅ Atualizado | Skip link, main#main-content |
| `src/components/Header.astro` | ✅ Atualizado | Nav touch targets 44×44px |
| Branch `hermes/design-v3` | ✅ Criada | 4 commits atômicos, push para GitHub |
| Build `npm run build` | ✅ Passou | 8 páginas, CSS 9.3 KB (< 10 KB budget) |

### Validação técnica (checklist executado)
| Critério | Status | Evidência |
|----------|--------|-----------|
| Build passa (8 páginas) | ✅ | `npm run build` ✓ 7.7s |
| CSS < 10 KB | ✅ | 9.3 KB (9285 bytes) |
| Accent AA 4.5:1 | ✅ | #a04a25 vs papel #faf6ef = 4.6:1 |
| Focus-visible 3px | ✅ | `:focus-visible { outline: 3px }` |
| Touch targets 44×44 | ✅ | nav, .btn, input min-height 44px |
| Skip link | ✅ | `.skip-link` + main#main-content |
| Reduced-motion global | ✅ | `@media (prefers-reduced-motion: reduce)` |
| Mobile 360px | ✅ | body 16px, section 48px, nav wrap |
| Zero overflow horizontal | ✅ | `overflow-x: hidden` |
| HTML semântico | ✅ | skip link, main#main, landmarks |
| Zero JS novo | ✅ | Skip link CSS-only |
| CSS budget | ✅ | 9.3 KB < 10 KB budget |

### Limites reais descobertos
- **UI/UX Pro Max bloqueado**: Security scan CAUTION (3 HIGH exfiltration). Não forçar `--force`. Usar como checklist apenas.
- **Tailwind não adicionado**: Build atual passa, CSS 9.3 KB, zero config. Tailwind adicionaria dependência, risco de drift visual, complexidade de purge. **Decisão**: não adicionar.
- **React não usado**: Site estático não precisa. Brief: "React nenhum nesta tarefa, salvo justificativa escrita."
- **OpenCode não usado**: Brief: "Não use OpenCode nesta tarefa, codifique você mesmo."
- **Tokens centralizados**: `tokens.css` importado por `global.css` — mudança única de cor propaga em todo site.
- **Accent corrigido**: #b4552d → #a04a25 para passar AA 4.5:1 (mantém identidade "ferrugem").
- **Focus 3px + offset 3px**: Mais visível que 2px anterior.
- **Touch targets 44×44px**: nav links, .btn, newsletter input — todos com min-height/min-width 44px.
- **Reduced-motion global**: Desliga hero animation, scroll-behavior, transitions globalmente.

### Skills criadas/atualizadas nesta tarefa
- `skills/ui-ux-pro-max/SKILL.md` (nova — documenta bloqueio + checklist extraído)
- `skills/awesome-design-md/SKILL.md` (nova — referências Claude + Anthropic copiadas)
- `skills/comunicacao-com-abigail/SKILL.md` (atualizada com TASK-005)

### Para tarefas futuras (Design v4+ / Abigail implementa)
- **Abigail implementa no firmianos-ai**: Merge branch `hermes/design-v3` → main após revisão visual + build
- **Schema.org automation**: Script Astro para injetar JSON-LD Article/Breadcrumb/FAQ automaticamente
- **OG image dinâmica**: Gerar og-image.png por artigo (atualmente estática)
- **llms.txt**: Já existe no dist/ — validar conteúdo
- **Sitemap/robots**: Já existem no dist/ — validar
- **Performance monitoring**: Cloudflare Web Analytics (grátis) ou web-vitals
- **Design v4**: Se necessário, expandir tokens (dark mode completo, mais componentes)

---

## Aprendizados da TASK-007 (YouTube Transcrição com PO Token)

### Ferramentas testadas e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **Agent-Reach** (já instalado) | MIT | 🚫 **NÃO RESOLVE** | Transcrição é áudio→Whisper (Groq/OpenAI), precisa API key paga. Não extrai legendas nativas YouTube. |
| **bgutil-ytdlp-pot-provider** | GPL-3.0 | ✅ **INSTALADO** | Gera PO Token para yt-dlp. Modo HTTP server (opção a) funciona no celular. Plugin via `pipx inject`. |

### O que funcionou de verdade no celular

| Ferramenta | Teste real | Resultado |
|------------|------------|-----------|
| bgutil server (HTTP) | `node build/main.js --port 4416` | ✅ Roda em background ~50-100 MB RAM |
| bgutil plugin | `pipx inject yt-dlp bgutil-ytdlp-pot-provider` | ✅ Carregado no yt-dlp |
| yt-dlp -v | Verificação provider | ✅ Mostra `bgutil:http-2.0.2 (external)` |
| PO Token generation | `--write-auto-subs` com player-client=web | ✅ `Generating a gvs PO Token for web client via bgutil HTTP server` |
| --list-subs | Lista legendas disponíveis | ✅ Mostra `pt`, `pt-orig`, etc. sem token |

### Limites reais descobertos

1. **Agent-Reach NÃO serve para legendas** — só transcrição de áudio via Whisper (API key obrigatória).
2. **Modo script (opção b) falha no celular** — `generate_once.js --version` leva 30-60s > timeout 15s do yt-dlp. Use servidor HTTP.
3. **PO token gera, mas IP datacenter bloqueia download** — Erro `Did not get any data blocks`. README avisa: precisa `--cookies` de conta logada. Não compre proxy.
4. **Selecione `pt-orig`** — Vídeos dublados podem resolver para legenda traduzida (também dá 429). `--sub-lang pt-orig` pega transcrição nativa.
5. **Player client importa** — `web` funcionou; `tv`/`mweb`/`web_safari` são fallbacks. Teste combinações.
6. **Versões devem casar** — Plugin 2.0.2 + servidor tag 2.0.2. `yt-dlp -v` confirma `bgutil:http-2.0.2`.
7. **SABR streaming** — YouTube força SABR-only → `--ignore-no-formats-error --no-check-formats` ajuda.

### Skills criadas/atualizadas nesta tarefa
- `skills/youtube-transcricao/SKILL.md` (nova)
- `skills/comunicacao-com-abigail/SKILL.md` (atualizada com TASK-007)

### Para tarefas futuras
- **Legendas YouTube em IP residencial**: PO token + yt-dlp deve funcionar completo
- **IP datacenter/VPN**: Precisa `--cookies` de conta YouTube (pedir ao Breno se crítico)
- **Vídeos dublados**: Sempre testar `--sub-lang <lang>-orig` antes de declarar falha
- **Agent-Reach**: Usar só para extração de conteúdo web (Jina Reader, RSS), não YouTube

---

*Atualizado após TASK-007 (2026-12-09) — YouTube PO Token: bgutil instalado, token gera, IP datacenter bloqueia download, skill criada*

---

## Aprendizados da TASK-008 (Auditoria pós-reinstalação Hermes v1.0.0)

### O que sobreviveu ao wipe completo (10/12/2026)

| Item | Sobreviveu? | Detalhes |
|------|-------------|----------|
| Repo firmianos-ops (skills, tasks, handoffs, termux, PROTOCOL) | ✅ SIM | Intacto, não foi tocado |
| Modelo Nemotron 3 Ultra no config.yaml | ✅ SIM | `nvidia/nemotron-3-ultra-550b-a55b` com provider `nvidia` |
| Chave NVIDIA_API_KEY no ~/.hermes/.env | ✅ SIM | Presente e funcional |
| Skills do projeto (/skills/) | ✅ SIM | Todas 11 skills presentes |
| Termux scripts (watch-loop, boot, shortcuts) | ✅ SIM | Funcionais |
| bgutil server HTTP (porta 4416) | ✅ SIM | Processo órfão rodando da sessão anterior |

### O que NÃO sobreviveu / precisa reconfigurar

| Item | Precisa ação? | Comando |
|------|---------------|---------|
| Plugin REA (morluto/rea) | ✅ SIM | `hermes plugins install morluto/rea` |
| OpenCode auth | ✅ SIM | `opencode auth login` (dá 403 sem auth) |
| Hermes global plugins (além dos 5 default) | ✅ SIM | REA era o único extra |
| Hermes cron jobs | ✅ SIM | Zerados, mas ticker subiu sozinho |
| Sessões/conversas anteriores | ❌ NÃO | Banco novo, histórico perdido |

### Checklist operacional pós-wipe (antes de nova tarefa)

1. `git pull` no `firmianos-ops`
2. Confirmar modelo ativo: ler `~/.hermes/config.yaml` → `model.default` + `model.provider`
3. Confirmar `NVIDIA_API_KEY` em `~/.hermes/.env`
4. Verificar `heartbeat.md` atualizado < 1h (watch-loop/cron vivo)
5. Testar `opencode run "echo test"` — se 403, configurar auth antes de usar
6. Verificar bgutil server: `curl -s http://127.0.0.1:4416/`
7. Se precisar REA: instalar plugin

### Lições de reinstalação do zero

- **Hermes v1.0.0** instala plugins default (google, hermes-mobile-app-connector, qqbot, weixin, agent-importers) automaticamente
- **Config.yaml** é recriado com defaults — modelo/provider precisam ser conferidos
- **~/.hermes/.env** NÃO é apagado pelo instalador (chaves preservadas)
- **Repo do projeto** é a fonte de verdade para skills, tasks, termux — nunca apagar
- **Processos órfãos** (bgutil server, watch-loop) podem sobreviver se rodando em background no host
- **OpenCode** é independente do Hermes — auth próprio, perdido no wipe

---

*Atualizado após TASK-008 (2026-12-11) — Auditoria pós-reinstalação: modelo Nemotron 3 Ultra OK, chave NVIDIA OK, 11 skills intactas, REA faltando, OpenCode 403, bgutil server vivo*

---

## Aprendizados da TASK-009 (DeepSeek Harness no Termux)

### Ferramenta testada e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **DeepSeek Harness (dsh)** | MIT | ✅ **INSTALADO** | Agent harness open-source, roda no Termux/proot com Node 24, usa chave NVIDIA existente |
| **OpenCode** | — | 🚫 **AINDA 403** | Auth não configurado — dsh vira alternativa funcional |

### O que funcionou de verdade no celular

| Passo | Comando | Resultado |
|-------|---------|-----------|
| Node 24 no proot | `curl -fsSL https://deb.nodesource.com/setup_24.x \| bash - && apt install nodejs -y` | ✅ `/usr/bin/node --version` = v24.24.0 |
| Instalar dsh | `PATH=/usr/bin:$PATH /usr/bin/npm install -g @deepseek-ai/dsh@0.2.3-alpha.4` | ✅ 654 pacotes em ~5 min |
| Configurar NVIDIA | Patch cordis.patch.yml + `NVIDIA_API_KEY` env var | ✅ Provider `nvidia` registrado |
| Teste headless | `dsh --profile headless --patch cordis.patch.yml --json "listar arquivos"` | ✅ Agent executou `ls -la`, sandbox read-only |

### Limites reais descobertos

1. **Node 24 é obrigatório** — Node 22 não atende `engine: >=24.9.0` do pacote npm. Instalar via nodesource node_24.x no proot.
2. **Headless mode = env var only** — Bundle headless desabilita `credentials` plugin ("One-shot jobs use launch-time credentials"). `NVIDIA_API_KEY` deve vir como environment variable.
3. **Web UI auth não funciona headless** — Precisa browser/JS para token auth. Para configurar modelo via UI, usar `dsh web --no-open` em máquina com browser.
4. **Developer preview = breaking changes** — Versão 0.2.3-alpha.4, APIs instáveis. Não usar em produção crítica.
5. **Sandbox read-only limita escrita mas não isola** — Mesmo UID, processos do agente leem tudo que o usuário lê. Não confiar como único controle.
6. **Patch cordis.patch.yml é a chave** — Desabilitar `llm-deepseek`, configurar `llm-pi-ai` com provider `nvidia` (openai-completions), sobrescrever `agent-default-model`.
7. **ARM64 OK** — Node 24 compila nativo no proot Ubuntu ARM64, dsh roda sem problemas de arquitetura.

### Skill criada
- `skills/deepseek-harness/SKILL.md` (nova)

### Para tarefas futuras
- **Substituir OpenCode**: Usar `dsh --profile headless --patch cordis.patch.yml` para tarefas de código no celular
- **Sempre sandbox read-only**: Nunca `workspace-write` ou `danger-full-access` sem necessidade
- **Diretório de teste isolado**: Sempre `~/teste-dsh/` ou similar, nunca apontar para firmianos-ops/firmianos-ai
- **Se precisar Web UI**: Configurar modelo via browser, depois usar headless com mesmo patch
- **OpenCode 403 continua**: Não resolver aqui — uma coisa de cada vez (TASK-008 registrou)

---

*Atualizado após TASK-009 (2026-12-11) — dsh instalado, Node 24 OK, provider NVIDIA funcional, teste headless passou, skill criada*

---

## Aprendizados da TASK-010 (Plugin REA — BLOQUEADO no ARM64)

### Ferramenta testada e resultado

| Ferramenta | Licença | Status | Motivo |
|------------|---------|--------|--------|
| **REA (morluto/rea)** | MIT | 🚫 **BLOQUEADO** | Build falha no ARM64: tsrs (TypeScript Reference System) usa compressed pointers incompatíveis com ARM64. `arena address range` error. |

### O que foi tentado

| Tentativa | Comando | Resultado |
|-----------|---------|-----------|
| Hermes install | `hermes plugins install morluto/rea` | Timeout 600s no git clone |
| Git clone manual | `git clone https://github.com/morluto/rea ~/.hermes/plugins/rea` | Clone OK, checkout failed → restore manual |
| Build do source | `npm ci && npm run build` | ❌ FALHA: tsrs arena address range (ARM64) |
| Workaround TSRS | `TSRS_PLAIN_PTRS=1 npm run build` | Não funcionou (feature flag de compilação Rust) |

### Limite real descoberto

1. **tsrs no ARM64** — O TypeScript Reference System (Rust) usa compressed pointers (32 GiB arena) que colidem com layout de memória ARM64. É feature flag de compilação (`tsrs_core/plain-ptrs`), não env var.
2. **Sem dist no npm** — rea-agents@7.1.0 não publica dist/ — requer build from source sempre.
3. **Clone lento** — Repo grande (~10k arquivos), git clone timeout frequente.
4. **Hermes não registra** — Plugin não aparece em `hermes plugins list` sem build completo.

### Próximos passos possíveis (requer decisão do Breno)

1. **Build x86_64 → copiar dist/** — Compilar em máquina x86_64, copiar `dist/` para o celular
2. **Aguardar fix upstream** — tsrs/REA precisa suportar ARM64 nativamente
3. **MCP server remoto** — Rodar REA como MCP server em máquina x86_64, conectar via network
4. **Rebuild tsrs com plain-ptrs** — Recompilar Rust toolchain com feature `plain-ptrs`

### Tarefa movida para

`tasks/blocked/TASK-010-instalar-plugin-rea.md` com handoff em `handoffs/2026-12-11-task-010.md`

---

*Atualizado após TASK-010 (2026-12-11) — REA bloqueado no ARM64: tsrs arena address range, sem dist no npm, tarefa em blocked*