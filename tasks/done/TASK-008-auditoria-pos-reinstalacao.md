# TASK-008 — Auditoria pós-reinstalação do Hermes (v1.0.0)

## Contexto
Hermes foi reinstalado do zero em 10/12/2026 (v1.0.0, salto da 0.22.5). O `~/.hermes` antigo foi apagado: skills, sessões, state e cron zerados. O repo firmianos-ops não foi tocado. Depois disso, `hermes` puro (uma aba só) voltou a funcionar e a TASK-007 foi executada e relatada como concluída. Não se sabe o que sobreviveu da instalação antiga nem se o modelo voltou para o Nemotron 3 Ultra.

## Ordem
1. `git pull` no `~/firmianos-ops` antes de começar.
2. Confirmar o modelo ativo. Mostrar o modelo atual. Se ainda for `upstage/solar-mini-4-5:free`, trocar para o Nemotron 3 Ultra da NVIDIA via `hermes model` ou edição da config (verificar o nome exato do modelo na config antes) e confirmar a troca com um teste curto. NÃO trocar para Nemotron-4 340B Instruct (pior: 131K de contexto, só avaliação).
3. Confirmar que a chave NVIDIA está presente no `~/.hermes/.env` (só confirmar presença, nunca mostrar a chave, nunca commitar).
4. Auditar o que está instalado. Para cada item, dizer INSTALADO ou FALTANDO, e a versão quando der:
   - skills: markitdown, ponytail (6 skills), anthropic docs, yt-dlp, marketingskills, agent-reach, bgutil-ytdlp-pot-provider (modo servidor na porta 4416? ou modo script?), skills/youtube-transcricao (criada na TASK-007)
   - plugin REA (morluto/rea)
   - watch-loop.sh (15 min), heartbeat horário, boot/01-hermes-boot.sh
   - OpenCode: ainda dá 403? Qual o erro exato?
5. Verificar se os arquivos da TASK-007 estão no repo: skills/youtube-transcricao/SKILL.md, handoffs/2026-12-09-task-007.md, tasks/done/TASK-007-*.md.
6. NÃO instalar nem reinstalar nada nesta tarefa. Só auditar e listar o que falta, com o comando exato para reinstalar cada item, para decisão posterior.
7. Escrever handoff em handoffs/2026-12-11-task-008.md com: modelo ativo confirmado, tabela do inventário, o que falta e os comandos de reinstalação.
8. Atualizar skills/comunicacao-com-abigail/SKILL.md com o que aprendeu (o que verificar antes de nova tarefa, o que sobreviveu ao wipe).
9. Mover a tarefa para tasks/done/, `git push` depois.

## Regras
- Ordens diretas, sem persona.
- Nunca colocar segredos (chaves, tokens) no repo, no handoff ou no commit.
- Não comprar nada, não criar conta, não gastar dinheiro.
