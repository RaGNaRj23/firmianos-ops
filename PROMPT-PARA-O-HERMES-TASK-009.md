# Prompt para o Breno copiar e colar no Hermes — TASK-009

Copie o bloco abaixo e cole no Hermes:

---
Leia primeiro skills/comunicacao-com-abigail/SKILL.md, depois PROTOCOL.md, depois tasks/inbox/TASK-009-deepseek-harness-termux.md.

Execute a TASK-009, um passo por vez, nesta ordem: primeiro faça a auditoria completa (README e SAFETY.md do deepseek-ai/deepseek-harness, versão do Node no Termux e no proot, como configurar modelo customizado com endpoint compatível com OpenAI). Não instale nada antes da auditoria. Não faça teste cego, entenda primeiro.

Só se a auditoria passar, instale via `npx @deepseek-ai/dsh web --no-open` e configure o modelo com a chave NVIDIA que já está no ~/.hermes/.env (base URL https://integrate.api.nvidia.com/v1, modelo nvidia/nemotron-3-ultra-550b-a55b). Nunca mostre a chave, nunca commite a chave, nunca cole a chave em log. Não crie conta na DeepSeek, não pague API.

Teste só num diretório de rascunho novo (~/teste-dsh/), em sandbox read-only. Nunca rode danger-full-access, nunca aponte o workspace para firmianos-ops, firmianos-ai ou qualquer repo que importa antes de provar no rascunho.

Código só via OpenCode: use `opencode run "<prompt>"`, nunca rode `opencode` sozinho. Se der 403, registre o erro e siga manual, como na TASK-003.

Se o teste passar, crie a skill em skills/deepseek-harness/SKILL.md com o que funcionou.

Ao terminar, escreva o handoff em handoffs/2026-12-11-task-009.md, mova a tarefa para tasks/done/ (ou tasks/blocked/ se travou), atualize skills/comunicacao-com-abigail/SKILL.md, faça git pull antes e git push depois, com commits claros. Não commite senha, token ou chave.
---
