# Prompt para o Breno copiar e colar no Hermes — TASK-007

Copie o bloco abaixo e cole no Hermes:

---
Leia primeiro skills/comunicacao-com-abigail/SKILL.md, depois PROTOCOL.md, depois tasks/inbox/TASK-007-transcricao-youtube-po-token.md.

Execute a TASK-007, um passo por vez, nesta ordem: primeiro teste o Agent-Reach (já instalado) para baixar a transcrição dos vídeos https://youtu.be/9bvlMO-B7iY e https://youtu.be/Q51iPAd7j4k. Se funcionar, documente e crie a skill, sem instalar nada novo.

Só se o Agent-Reach falhar, audite e instale o bgutil-ytdlp-pot-provider no modo script (não use o servidor HTTP). Antes de instalar, faça a auditoria da tarefa: licença open source, peso, compatibilidade com Termux/ARM, se precisa de API key ou conta paga, risco. Não instale se reprovar. Não faça teste cego, entenda primeiro. Não crie conta paga e não peça API key no chat.

Verifique de verdade: o yt-dlp -v tem que mostrar o provedor bgutil E uma linha "Generating a ... PO Token", e as legendas dos dois vídeos têm que baixar completas. Se falhar, registre o erro exato e pare — não compre proxy.

Crie a skill em skills/youtube-transcricao/SKILL.md com o que funcionou.

Código só via OpenCode: use `opencode run "<prompt>"`, nunca rode `opencode` sozinho. Se der 403, registre o erro e siga manual, como na TASK-003.

Ao terminar, escreva o handoff em handoffs/2026-12-09-task-007.md, mova a tarefa para tasks/done/, atualize skills/comunicacao-com-abigail/SKILL.md, faça git pull antes e git push depois, com commits claros. Não commite senha, token ou chave.
---
