# TASK-009 — Instalar o plugin REA no Hermes

## Contexto
A TASK-008 (auditoria pós-reinstalação, 11/12/2026) encontrou o plugin REA (morluto/rea) FALTANDO no Hermes. O REA já foi auditado em 10/12/2026: MIT, plugin oficial do Hermes (Nous Research), MCP com ~170 ferramentas para inspecionar binários, .NET, Electron/JS, APKs Android, firmware e pacotes. Requer Node 22.19+ — o celular tem Node 22.23.4 (confirmado na TASK-007). Uso previsto: analisar APKs (ex.: app Receitas do amigo padeiro).

## Ordem
1. `git pull` no `~/firmianos-ops` antes de começar.
2. Instalar: `hermes plugins install morluto/rea`. Se esse comando falhar, tentar `git clone https://github.com/morluto/rea ~/.hermes/plugins/rea` e registrar qual dos dois funcionou.
3. Habilitar: `hermes plugins enable rea` (só se for necessário).
4. Verificar: listar os plugins instalados e confirmar que o rea aparece ativo. Fazer um teste leve e seguro: listar as ferramentas do MCP rea ou inspecionar um binário do próprio sistema. NÃO inspecionar APK ou software de terceiros neste teste.
5. NÃO usar o REA para inspecionar software de terceiros sem ordem expressa. Deep mode (leitura de internos) só em software do Breno ou autorizado por ele.
6. Escrever handoff em handoffs/2026-12-11-task-009.md com: comando que funcionou, versão, teste feito e resultado.
7. Atualizar skills/comunicacao-com-abigail/SKILL.md com o que aprendeu.
8. Mover a tarefa para tasks/done/, `git push` depois.

## Regras
- Ordens diretas, sem persona.
- Nunca colocar segredos (chaves, tokens) no repo, no handoff ou no commit.
- Não comprar nada, não criar conta, não gastar dinheiro.
