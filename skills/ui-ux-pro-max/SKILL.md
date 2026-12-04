# Skill: ui-ux-pro-max

> Skill de inteligência de design (UI/UX Pro Max). NextLevelBuilder, MIT, ~150k stars. **BLOQUEADO por security scan** — usar apenas como checklist de auditoria.

## Status: 🚫 BLOQUEADO

**Security scan (Hermes skills guard v10): CAUTION verdict, 23 findings**
- HIGH exfiltration: `os.environ` access em test files (3 ocorrências)
- MEDIUM structural: arquivos grandes (google-font-licenses.json 422KB, google-fonts.csv 729KB, phosphor-icons 804KB)
- MEDIUM obfuscation: regex unicode chains em `scripts/core.py`
- MEDIUM execution: `subprocess.run`/`Popen` em 12 test files

**Decisão**: Não instalar. Regra da TASK-005: "Se aparecer achado HIGH (comando destrutivo, exfiltração, persistência), NÃO instale, registre e siga."

---

## Como usar (como checklist de auditoria, NÃO como catálogo)

Apesar de bloqueado, o conteúdo do skill é útil como **checklist de validação** para design system v3:

### Checklist extraído do UI/UX Pro Max (aplicado na TASK-005)

| Área | Item validado | Status v3 |
|------|---------------|-----------|
| **Tokens** | Cores semânticas centralizadas | ✅ `tokens.css` |
| | Tipografia com escala harmônica | ✅ escala 1.333 |
| | Espaçamento base 8px | ✅ `--space-*` |
| | Motion reduzido (uma curva) | ✅ `--ease`, `--duration-hero` |
| **Mobile** | Touch targets ≥ 44×44px | ✅ nav, btn, input |
| | Base font 16px mobile (sem zoom iOS) | ✅ `body { font-size: 16px }` @media |
| | Zero overflow horizontal | ✅ `overflow-x: hidden` |
| | Viewport meta tag | ✅ BaseLayout |
| **Acessibilidade (AA)** | Contraste ≥ 4.5:1 | ✅ accent #a04a25 (era #b4552d) |
| | Focus visible 3px + offset | ✅ `:focus-visible { outline: 3px }` |
| | Skip link | ✅ `.skip-link` |
| | Reduced-motion global | ✅ `@media (prefers-reduced-motion)` |
| | HTML semântico (landmarks, headings) | ✅ BaseLayout + components |
| **Consistência** | Estados unificados (hover/focus/active) | ✅ global.css |
| | Componentes auditados | ✅ Header, Article, FAQ, Newsletter, Footer |
| **Performance** | CSS < 10 KB gzipped | ✅ 9.3 KB |
| | Zero JS desnecessário | ✅ skip link CSS-only |
| | Fonts otimizadas (preconnect, display=swap) | ✅ BaseLayout |

---

## O que NÃO usar do UI/UX Pro Max (anti-patterns do brief)

| Proibido pelo brief | Motivo |
|---------------------|--------|
| Glassmorphism / neumorphism | "Tech" visual, não editorial |
| Gradientes (roxo/azul/qualquer) | Identidade = papel + tinta + 1 acento |
| Sombras / elevation | Superfícies separadas por hairline |
| Cards iguais / bento grid | Primitivo único = lista com hairlines |
| Hero gigante centrado | Abertura editorial alinhada à esquerda |
| Pill / badge / selo | Dateline tipográfica basta |
| 2 CTAs na mesma tela | Um caminho por tela |
| Emoji como ícone | Tipografia + cor bastam |
| Fade-up em toda seção | Uma curva só: hero 560ms |

---

## Referências

- Repo: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
- License: MIT
- Stars: ~150k
- Last update: Nov 2026
- **Security scan**: Hermes skills-guard-v10 → CAUTION (23 findings, 3 HIGH exfiltration)

---

## Uso na TASK-005

Este skill **não foi instalado no Hermes**. Seu conteúdo foi usado como **checklist de auditoria** para validar o design-v3.md contra práticas de UI/UX profissionais, filtrando apenas o que alinha com a identidade editorial do Firmiano's AI (papel, tinta, ferrugem, Source Serif 4 + Public Sans, lista com hairlines).