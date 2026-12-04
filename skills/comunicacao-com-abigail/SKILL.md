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
*Atualizado após TASK-001 (2026-12-03) — ciclo inbox → doing → done validado*