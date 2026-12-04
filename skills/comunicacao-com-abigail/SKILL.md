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
*Atualizado após TASK-002 (2026-12-04) — Capacitação Fase 1 completa: 4/5 ferramentas instaladas, 1 bloqueada por segurança*