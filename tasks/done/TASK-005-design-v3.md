# TASK-005 — Design v3 do Firmiano's AI (UI/UX Pro Max + Awesome Design MD)

- Criada por: Abigail
- Data: 2026-12-04
- Prioridade: alta
- Status: inbox

## Objetivo
Melhorar o design do site ao vivo https://firmianos-ai.pages.dev/ usando duas referências reais, sem quebrar a identidade editorial que o Breno já aprovou e sem quebrar mobile, acessibilidade e desempenho.

Leia primeiro `shared/design-v3-brief.md` (brief da Abigail), depois `skills/comunicacao-com-abigail/SKILL.md`, depois `PROTOCOL.md`.

## Regra principal — entender antes de testar
Não faça teste cego. Antes de instalar ou usar qualquer skill, leia o README, entenda o que ela faz, e registre no handoff. Nada de copiar estilo da moda só porque está na lista.

## Passo 1 — Auditar e instalar as duas referências, uma por vez
1. **UI/UX Pro Max** — repo nextlevelbuilder/ui-ux-pro-max-skill. Verifique licença (MIT), stars, última atualização, e faça o scan de segurança como na TASK-002. Se aparecer achado HIGH (comando destrutivo, exfiltração, persistência), NÃO instale, registre e siga. Instale só a skill, pelo método oficial do repo.
2. **Awesome Design MD** — repo VoltAgent/awesome-design-md. É coleção de arquivos Markdown, não é pacote para instalar. Faça clone sparse e copie para consulta só 1 ou 2 DESIGN.md de referência (a do Claude é a mais próxima do nosso tom). NÃO copie Stripe/Linear/Vercel para o site.

## Passo 2 — Proposta, antes de tocar no código
Leia o DESIGN.md atual do site (repo firmianos-ai), `src/styles/global.css`, `src/layouts/BaseLayout.astro`, `src/components/Header.astro` e `src/components/Footer.astro`. Analise as dependências: toda página passa pelo BaseLayout, então mudar ele afeta tudo.

Crie `shared/design-v3.md` com a proposta: tokens (cores, tipo, espaçamento), componentes, comportamento mobile, checklist de acessibilidade, e uma lista do que NÃO fazer (gradiente, glass, glow, roxo/azul, cards iguais, pill, 2 CTAs, emoji como ícone). Mantenha a identidade atual: papel #faf6ef, tinta #1c1a16, acento ferrugem #b4552d, Source Serif 4 + Public Sans. Qualquer mudança de cor ou fonte precisa de justificativa escrita.

## Passo 3 — Código, numa branch, NUNCA na main
- Crie a branch `hermes/design-v3` no repo RaGNaRj23/firmianos-ai. NÃO commite direto na main. NÃO faça deploy.
- Implemente, nesta ordem: (a) tokens centralizados, (b) toque 44x44px e foco visível, (c) mobile (navegação, overflow, tamanhos), (d) consistência de componentes.
- **Tailwind**: avalie a integração oficial do Astro. Só adicione se o build passar, o visual se mantiver, e o CSS não explodir de tamanho. Se quebrar ou piorar, PARE, reverta, e registre no handoff.
- **React**: NENHUM nesta tarefa, salvo justificativa escrita de um componente interativo específico. O site é estático e não precisa de React agora.
- **OpenCode**: NÃO use nesta tarefa. O Breno pediu para deixar o OpenCode para depois. Codifique você mesmo, Hermes, com commits claros.

## Passo 4 — Verificação
- `npm run build` tem que passar, com as 8 páginas.
- Registre: tamanho do CSS antes e depois, arquivos alterados, e o que foi testado em mobile (largura 360px) e acessibilidade (contraste, foco, reduced-motion).
- Se algo quebrar, não fique em loop. Registre e pare naquele item.

## Entrega
- `shared/design-v3.md` (proposta)
- Branch `hermes/design-v3` no firmianos-ai com o código
- Skills criadas/atualizadas: `skills/ui-ux-pro-max/SKILL.md` e `skills/awesome-design-md/SKILL.md`, com o que você aprendeu usando elas
- Handoff em `handoffs/2026-12-04-task-005.md`
- Atualize `skills/comunicacao-com-abigail/SKILL.md`
- Mova esta tarefa para `tasks/done/`, com commit claro, git pull antes e git push depois. Não commite senha, token ou chave.

A Abigail revisa a branch, testa o build e o visual, e só depois o Breno aprova o merge para a main.
