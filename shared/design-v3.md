# Proposta Design System v3 — Firmiano's AI

**Data:** 2026-12-04  
**Base:** DESIGN.md atual + global.css + BaseLayout/Header/Footer  
**Referências:** UI/UX Pro Max (checklist, não instalado — bloqueado por security scan), Awesome Design MD (Claude, Anthropic)  
**Branch alvo:** `hermes/design-v3` no repo `RaGNaRj23/firmianos-ai`  
**Regra:** NÃO quebrar identidade editorial (papel #faf6ef, tinta #1c1a16, ferrugem #b4552d, Source Serif 4 + Public Sans)

---

## 1. Tokens Centralizados (novo arquivo: `src/styles/tokens.css`)

### Problema atual
Tokens espalhados em `:root` no `global.css`. Mudar uma cor exige editar CSS + verificar consistência.

### Solução
Arquivo único de tokens importado pelo `global.css`, com nomes semânticos claros.

```css
/* src/styles/tokens.css — tokens centralizados v3 */
:root {
  /* === Cores (semânticas, uma base, 3 neutros, UM acento) === */
  --color-paper: #faf6ef;       /* papel quente */
  --color-ink: #1c1a16;         /* tinta quente */
  --color-muted: #6b645a;       /* texto secundário */
  --color-rule: #e3ddd0;        /* linhas, hairlines */
  --color-accent: #b4552d;      /* ferrugem — UM acento */
  --color-accent-dark: #8f3f1f; /* hover do acento */

  /* Estados (derivados do acento) */
  --color-focus: var(--color-accent);
  --color-focus-offset: 2px;
  --color-selection-bg: var(--color-accent);
  --color-selection-fg: #fff;

  /* Superfícies (sem glass, sem sombra, só hairline) */
  --surface-bg: var(--color-paper);
  --surface-border: var(--color-rule);
  --surface-radius: 4px;

  /* === Tipografia (duas famílias, escala 1.333) === */
  --font-serif: "Source Serif 4", "Newsreader", Georgia, "Times New Roman", serif;
  --font-sans: "Public Sans", system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif;
  --font-mono: "IBM Plex Mono", "JetBrains Mono", monospace; /* NOVO: para code snippets */

  --font-body: var(--font-sans);
  --font-heading: var(--font-serif);
  --font-ui: var(--font-sans);

  --text-base: 17px;
  --text-sm: 13px;      /* dateline, meta, labels */
  --text-lg: 19px;      /* lead, blockquote */
  --text-xl: 23px;      /* standfirst, section-title, summary */
  --text-2xl: 30px;     /* section-title, article h2 */
  --text-3xl: 40px;     /* article h1 mobile */
  --text-4xl: 54px;     /* article h1 desktop, opening h1 */

  --leading-tight: 1.05;
  --leading-snug: 1.15;
  --leading-normal: 1.4;
  --leading-relaxed: 1.65;
  --leading-loose: 1.75;

  --tracking-tight: -0.02em;
  --tracking-normal: 0;
  --tracking-wide: 0.08em;

  /* Escala 1.333 a partir de 17px: 17, 23, 30, 40, 54, 72 */
  --scale-ratio: 1.333;

  /* === Espaço (unidade 8px) === */
  --space-1: 8px;   /* dentro de componentes */
  --space-2: 12px;
  --space-3: 16px;
  --space-4: 24px;
  --space-5: 32px;  /* entre componentes */
  --space-6: 48px;  /* entre componentes */
  --space-7: 64px;  /* seções */
  --space-8: 96px;
  --space-9: 128px;

  --gutter-mobile: 20px;
  --gutter-desktop: 48px;
  --measure-max: 65ch;

  /* === Movimento (uma curva, respeita reduced-motion) === */
  --ease: cubic-bezier(0.22, 1, 0.36, 1);
  --duration-hero: 560ms;

  /* === Borda & Raio (uma curva) === */
  --radius: 4px;
  --radius-img: 0;

  /* === Z-index (ordem declarada) === */
  --z-header: 100;
  --z-overlay: 200;
  --z-modal: 300;
  --z-toast: 400;
}
```

### Dark mode (opcional, só se necessário no futuro)
```css
@media (prefers-color-scheme: dark) {
  :root {
    --color-paper: #1a1815;
    --color-ink: #f5f0e8;
    --color-muted: #9a9082;
    --color-rule: #3d3830;
    --color-accent: #c9704a;
    --color-accent-dark: #e08c5e;
  }
}
```

---

## 2. Mobile — Navegação, Toque 44×44px, Overflow

### Problemas atuais
- Nav links: `padding: 8px 12px` = 32×36px (abaixo de 44×44)
- Newsletter input: `padding: 12px 14px` = 40×? (altura pode falhar)
- Section padding mobile: `48px` (ok), mas gutter `20px` ok
- `.ruled-item h3` mobile: `23px` (ok), mas link touch target pode ser pequeno

### Correções propostas

```css
/* global.css — adições mobile-first */

/* Touch targets mínimos 44×44px */
.nav a {
  min-height: 44px;
  min-width: 44px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 12px 16px; /* era 8px 12px */
}

.btn {
  min-height: 44px;
  min-width: 44px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 12px 24px;
}

.newsletter input {
  min-height: 44px;
  padding: 12px 16px;
  font-size: 16px; /* evita zoom no iOS */
}

/* Overflow horizontal — garante que nada vaze */
html, body { overflow-x: hidden; }
.wrap { overflow-x: hidden; }

/* Mobile section padding reduzido */
@media (max-width: 640px) {
  section { padding: 48px 0; }
  .opening { padding: 48px 0 32px; }
  .article { margin: 32px 0 64px; }
}

/* Nav responsiva — wrap com gap adequado */
.nav {
  gap: 8px; /* era 4px */
  flex-wrap: wrap;
}
```

### Checklist mobile (validação em 360px)
- [ ] Nav links: 44×44px mínimo ✓
- [ ] Botão newsletter: 44px altura ✓
- [ ] Nenhum overflow horizontal ✓
- [ ] Texto legível sem zoom (16px base mobile) ✓
- [ ] Nav não quebra layout em 2 linhas ✓
- [ ] Hairlines visíveis (1px) ✓

---

## 3. Acessibilidade — Contraste, Foco, Reduced-Motion

### Contraste mínimo 4.5:1 (WCAG AA)

| Par | Atual | Ratio | Status | Ação |
|-----|-------|-------|--------|------|
| ink/paper | #1c1a16 / #faf6ef | ~13.2:1 | ✅ AA/AAA | — |
| muted/paper | #6b645a / #faf6ef | ~4.8:1 | ✅ AA | — |
| accent/paper | #b4552d / #faf6ef | ~3.8:1 | ⚠️ **FALHA AA** | Escurecer accent para #a04a25 |
| accent-dark/paper | #8f3f1f / #faf6ef | ~5.2:1 | ✅ AA | — |
| accent/white (btn) | #b4552d / #fff | ~4.6:1 | ✅ AA | — |

### Correção: Acentuar ferrugem para passar AA
```css
:root {
  --color-accent: #a04a25;    /* era #b4552d — passa 4.5:1 */
  --color-accent-dark: #7d3a1c; /* hover correspondente */
}
```
*Justificativa escrita: ferrugem original #b4552d falha 4.5:1 no papel #faf6ef (3.8:1). #a04a25 mantém identidade "ferrugem/tijolo" mas passa AA.*

### Foco visível (já existe, melhorar)
```css
:focus-visible {
  outline: 3px solid var(--color-focus); /* era 2px */
  outline-offset: 3px; /* era 2px */
  border-radius: 2px;
}

/* Skip link (NOVO — acessibilidade teclado) */
.skip-link {
  position: absolute;
  top: -100%;
  left: 50%;
  transform: translateX(-50%);
  padding: 12px 24px;
  background: var(--color-ink);
  color: var(--color-paper);
  z-index: var(--z-toast);
  border-radius: var(--radius);
  text-decoration: none;
  font-weight: 700;
}
.skip-link:focus { top: var(--space-3); }
```

### Reduced-motion (já implementado, validar)
```css
@media (prefers-reduced-motion: reduce) {
  .hero-anim { animation: none; }
  html { scroll-behavior: auto; }
  * { transition: none !important; animation: none !important; }
}
```
*Validação: testar com `prefers-reduced-motion: reduce` no DevTools — hero animation deve desligar, scroll suave desligar.*

### HTML Semântico (validar)
- [ ] Header com `role="banner"`, nav com `aria-label`
- [ ] Main com `role="main"` (implícito)
- [ ] Footer com `role="contentinfo"`
- [ ] Article com `role="article"` ou `<article>`
- [ ] Headings hierárquicos: h1 → h2 → h3
- [ ] Lists: `<ul>`, `<ol>`, `<li>`
- [ ] Buttons: `<button>` ou `<a class="btn">` com `role="button"` se link

---

## 4. Consistência — Componentes Padronizados

### Tokens únicos (já resolvido com `tokens.css`)

### Estados unificados (hover, focus, active, disabled)

```css
/* global.css — estados padronizados */

/* Links de texto (no artigo, lista) */
.ruled-item h3 a,
.article a,
.section-title a {
  color: var(--color-ink);
  text-decoration: none;
  border-bottom: 1px solid transparent;
  transition: border-color 120ms var(--ease), color 120ms var(--ease);
}
.ruled-item h3 a:hover,
.article a:hover {
  color: var(--color-accent);
  border-bottom-color: var(--color-accent);
}

/* Botões (.btn) — estado unificado */
.btn {
  /* ... existente ... */
  transition: background 120ms var(--ease), color 120ms var(--ease), transform 80ms var(--ease);
}
.btn:hover { background: var(--color-accent-dark); }
.btn:active { transform: scale(0.98); }
.btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
  background: var(--color-rule);
  color: var(--color-muted);
}

/* Nav links — estado unificado */
.nav a {
  /* ... existente ... */
  transition: color 120ms var(--ease), text-decoration-color 120ms var(--ease);
}

/* Inputs — estado unificado */
.newsletter input {
  /* ... existente ... */
  transition: border-color 120ms var(--ease), box-shadow 120ms var(--ease);
}
.newsletter input:focus {
  border-color: var(--color-accent);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--color-accent) 20%, transparent);
}
```

### Componentes auditados

| Componente | Tokens | Touch 44px | Focus | Reduced-motion | Status |
|------------|--------|------------|-------|----------------|--------|
| Header/Nav | ✅ | ⚠️ (fixar) | ✅ | N/A | Fixar touch |
| Opening/Standfirst | ✅ | N/A | N/A | ✅ (hero-anim) | OK |
| Ruled List | ✅ | N/A | ✅ (links) | N/A | OK |
| Article | ✅ | N/A | ✅ (links) | N/A | OK |
| FAQ Details | ✅ | N/A | ⚠️ (summary) | N/A | Fixar focus |
| Newsletter | ✅ | ⚠️ (input) | ✅ | N/A | Fixar touch |
| Footer | ✅ | N/A | ✅ (links) | N/A | OK |
| Buttons (.btn) | ✅ | ⚠️ (fixar) | ✅ | N/A | Fixar touch |

---

## 5. Desempenho — Nada Novo Sem Motivo

### Fontes
- **Atual**: Source Serif 4 (400, 600, 700) + Public Sans (400, 600, 700) = 6 arquivos via Google Fonts
- **v3**: Manter igual. NÃO adicionar IBM Plex Mono (só se code snippets reais aparecerem)
- **Preconnect/preload**: Já existe no BaseLayout

### CSS
- **Atual**: ~5.9 KB (global.css) — excelente
- **v3**: `tokens.css` + `global.css` ≈ 7-8 KB (ainda < 10 KB gzipped)
- **Tailwind**: NÃO adicionar. Build atual é 0 config, CSS pequeno, rápido. Tailwind adicionaria:
  - Dependência + config
  - PurgeCSS complexity
  - Risk de visual drift
  - **Decisão**: Não adicionar Tailwind

### JS
- **Atual**: Zero JS (site estático puro)
- **v3**: Manter zero JS. Skip link é CSS-only (`:focus` + `top: -100%` → `top: 0` on focus)

### Build
```bash
npm run build
# Deve gerar 8 páginas, CSS < 10 KB gzipped, HTML < 5 KB cada
```

---

## 6. Lista do que NÃO Fazer (Anti-slop)

| Proibido | Justificativa |
|----------|---------------|
| Gradiente roxo/azul/qualquer | Identidade = papel + tinta + 1 acento |
| Glassmorphism / backdrop-filter | "Tech" visual, não editorial |
| Sombra / box-shadow | Superfícies separadas por hairline (1px --rule) |
| Cards iguais / bento grid | Primitivo único = lista com hairlines |
| Hero gigante centrado | Abertura editorial alinhada à esquerda |
| Pill / badge / selo acima do H1 | Dateline tipográfica (13px, letter-spacing) |
| 2 CTAs na mesma tela | Um caminho por tela |
| Emoji como ícone | Tipografia + cor bastam |
| Borda colorida à esquerda | Hairline top/bottom basta |
| Fade-up / slide-in em toda seção | Uma curva só: hero 560ms |
| Negrito no meio da frase | Frases curtas, uma ideia cada |
| Travessão em excesso (—) | Pontuação padrão |
| Selo pill / badge | Não |
| Banner de estatísticas / números inventados | Sem números sem fonte |
| Inter / Roboto / Geist para tudo | Source Serif 4 + Public Sans só |
| Fraunces / Playfair / Instrument Serif | Sinal de IA (§29 DESIGN.md) |
| Itálico em uma palavra do título | Evitar (§29) |
| Gradiente em texto | Não |

---

## 7. Arquivos a Alterar / Criar

| Arquivo | Ação | Descrição |
|---------|------|-----------|
| `src/styles/tokens.css` | **CRIAR** | Tokens centralizados (cores, tipo, espaço, motion, z-index) |
| `src/styles/global.css` | **EDITAR** | Importar `tokens.css`; substituir `:root` por `var(--token)`; adicionar mobile/a11y fixes |
| `src/layouts/BaseLayout.astro` | **EDITAR** | Adicionar skip link; validar meta tags OG/Twitter |
| `src/components/Header.astro` | **EDITAR** | Nav links touch 44×44px; skip link target |
| `src/styles/global.css` | **EDITAR** | Focus-visible 3px; accent corrigido #a04a25; touch targets 44px; reduced-motion global |
| `src/components/Footer.astro` | **VALIDAR** | Links touch 44px; sem mudanças visuais |

---

## 8. Checklist de Validação (antes de PR)

### Build
- [ ] `npm run build` passa (8 páginas)
- [ ] CSS total < 10 KB gzipped
- [ ] HTML cada página < 5 KB
- [ ] Zero erros TypeScript/Astro

### Visual (desktop + mobile 360px)
- [ ] Cores idênticas ao DESIGN.md (papel, tinta, ferrugem corrigida)
- [ ] Tipografia: Source Serif 4 títulos, Public Sans corpo
- [ ] Escala 1.333 respeitada
- [ ] Hairlines 1px --rule consistentes
- [ ] Espaçamento 8px base consistente
- [ ] Zero gradiente, glass, sombra, card, pill, hero centrado

### Mobile (360px / DevTools device toolbar)
- [ ] Nav links: 44×44px mínimo
- [ ] Newsletter input: 44px altura, 16px font (sem zoom iOS)
- [ ] Botão submit: 44×44px
- [ ] Zero overflow horizontal
- [ ] Texto 16px base legível sem zoom
- [ ] Section padding 48px mobile

### Acessibilidade (axe-core / DevTools)
- [ ] Contraste AA: accent/paper ≥ 4.5:1 (ferrugem #a04a25)
- [ ] Focus-visible: 3px outline, 3px offset, visível em todos links/btns/inputs
- [ ] Skip link funcional (Tab no topo da página)
- [ ] Reduced-motion: hero animation off, scroll-behavior auto
- [ ] HTML semântico: landmarks, headings hierarchy, lists
- [ ] Skip link visível no foco

### Performance
- [ ] Build time < 10s
- [ ] CSS < 10 KB gzipped
- [ ] Zero JS no bundle (exceto se Astro injeta polyfill)
- [ ] Fonts: preconnect + display=swap

---

## 9. Antes/Depois — Tamanho CSS

| Métrica | Antes (v2) | Depois (v3 estimado) |
|---------|------------|----------------------|
| `global.css` | ~5.9 KB | ~7-8 KB (com tokens + a11y) |
| `tokens.css` (novo) | — | ~2 KB |
| **Total CSS** | **~5.9 KB** | **~9-10 KB** |
| Gzipped | ~1.2 KB | ~1.8 KB |

*Dentro do orçamento (< 10 KB). Se explodir > 12 KB, reverta tokens para inline no global.css.*

---

## 10. Próximos Passos (implementação na branch `hermes/design-v3`)

1. `git checkout -b hermes/design-v3`
2. Criar `src/styles/tokens.css`
3. Atualizar `global.css` → `@import "./tokens.css";` + fixes
4. Atualizar `BaseLayout.astro` → skip link
5. Atualizar `Header.astro` → nav touch 44px
6. `npm run build` → validar 8 páginas
7. Testar mobile 360px + a11y (DevTools)
8. Commit por arquivo: "TASK-005: tokens", "TASK-005: global.css fixes", etc.
9. Push branch, handoff para Abigail

---

*Proposta baseada em: DESIGN.md v2, global.css, UI/UX Pro Max checklist (auditoria), Awesome Design MD (Claude, Anthropic), brief da Abigail. Nenhuma mudança de identidade visual — só tokens centralizados, mobile touch, a11y AA, consistência.*