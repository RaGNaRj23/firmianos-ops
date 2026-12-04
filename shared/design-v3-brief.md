# Brief de design v3 — Firmiano's AI (input da Abigail para a TASK-005)

## O que já existe e NÃO muda sem justificativa
- Site Astro estático, 8 páginas, em https://firmianos-ai.pages.dev/
- Identidade editorial em `firmianos-ai/DESIGN.md` (no repo do site): papel quente #faf6ef, tinta #1c1a16, muted #6b645a, rule #e3ddd0, UM acento ferrugem #b4552d. Sem gradiente, sem roxo/azul, sem glass, sem sombra, sem neon.
- Tipografia: Source Serif 4 (títulos) + Public Sans (corpo), corpo 17px / 1.65, medida 65ch, escala 1.333.
- Layout: lista com hairlines, sem cards, sem bento, sem hero centrado, sem pill, sem 2 CTAs.
- Componentes compartilhados (analisar dependências antes de mexer): `src/layouts/BaseLayout.astro`, `src/components/Header.astro`, `src/components/Footer.astro`, `src/styles/global.css`. Toda página passa pelo BaseLayout.
- Anti-slop: pesquisa em `research_notes/ai-slop-evitar-site-20261204-0116/report.md`. O que parece "moderno genérico" é o que o Breno NÃO quer.

## O que o prompt do GPT Voice pedia, e como usar
- **UI/UX Pro Max** (nextlevelbuilder/ui-ux-pro-max-skill, MIT): skill de inteligência de design, com paletas, fontes, guidelines e busca por script Python. Usar como CHECKLIST e auditoria (acessibilidade, toque, performance, layout, tipo/cor), NÃO como catálogo de estilos da moda. Muitos estilos que ele lista (glassmorphism, neumorphism, gradientes) são proibidos aqui.
- **Awesome Design MD** (VoltAgent/awesome-design-md, MIT): coleção de DESIGN.md de marcas reais, formato Google Stitch. Usar como REFERÊNCIA, não copiar. A referência mais próxima do nosso tom editorial é a do Claude (terracota quente, layout editorial). NÃO copiar Stripe/Linear/Vercel.
- **Tailwind**: avaliar, não impor. O CSS atual já é pequeno e funciona. Só adicionar Tailwind (integração oficial Astro) se o build passar, o visual não mudar sem motivo, e o tamanho não explodir. Se quebrar, parar e reportar.
- **React**: NENHUM nesta tarefa, salvo justificativa escrita de um componente interativo específico que Astro puro não resolve. O site hoje não precisa de React.

## Prioridades desta v3
1. Mobile primeiro: navegação, toque 44x44px, texto legível sem zoom, sem overflow horizontal.
2. Acessibilidade: contraste mínimo 4.5:1, foco visível, HTML semântico, `prefers-reduced-motion` respeitado.
3. Consistência: tokens em um só lugar, mesmos espaçamentos, mesmos estados de hover/foco em todos os componentes.
4. Desempenho: nada de fonte/peso novo sem motivo, nada de JS novo sem motivo, build continua rápido.

## Entrega esperada (TASK-005)
1. Proposta de design system v3 em `shared/design-v3.md` (tokens, tipo, componentes, mobile, a11y).
2. Código numa BRANCH nova `hermes/design-v3` no repo firmianos-ai, NUNCA direto na main.
3. Build local passando (`npm run build`, 8 páginas), com antes/depois de tamanho do CSS e lista do que mudou por arquivo.
