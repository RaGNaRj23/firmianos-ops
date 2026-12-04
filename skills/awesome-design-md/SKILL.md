# Skill: awesome-design-md

> Coleção curada de 134+ arquivos DESIGN.md de marcas reais (Stitch format). VoltAgent, MIT, ~129k stars. Referência, não cópia.

## Para que serve
Acesso a design systems reais extraídos de sites (Claude, Anthropic, Linear, Stripe, Vercel, Notion, etc.) no formato Google Stitch DESIGN.md. Útil para:
- Entender como grandes marcas estruturam tokens, tipografia, componentes
- Referência de boas práticas (paleta semântica, escala tipográfica, estados)
- Comparar abordagens (editorial vs SaaS vs dark-mode)

## Quando usar
- Criar/atualizar DESIGN.md próprio
- Auditar design system existente
- Entender decisões de design de referência (ex: por que Claude usa terracota + editorial)

## Quando NÃO usar
- Copiar direto para o site (identidade própria do Firmiano's AI)
- Usar Stripe/Linear/Vercel como referência visual (são SaaS/tech, não editorial)
- Substituir decisões de design validadas pelo Breno

## Instalação (não é pacote — cópia local)
```bash
# Clone sparse + cópia das referências escolhidas
cd /tmp && git clone --depth 1 --filter=blob:none --sparse https://github.com/VoltAgent/awesome-design-md.git
cd awesome-design-md && git sparse-checkout set design-md/claude design-md/anthropic
cp design-md/claude/DESIGN.md /seu/projeto/skills/awesome-design-md/references/claude-DESIGN.md
cp design-md/anthropic/DESIGN.md /seu/projeto/skills/awesome-design-md/references/anthropic-DESIGN.md
```

## Referências copiadas (TASK-005)
| Arquivo | Marca | Por que relevante |
|---------|-------|-------------------|
| `references/claude-DESIGN.md` | Claude (Anthropic) | Tom editorial quente, terracota acento, layout limpo — **mais próximo do Firmiano's AI** |
| `references/anthropic-DESIGN.md` | Anthropic | Ivory paper, sans lead-ins into serif sentences, oat-toned pills — similaridade editorial |

## O que NÃO copiar (brief da Abigail)
- Stripe (gradiente roxo, weight-300 elegance) ❌
- Linear (purple accent, ultra-minimal) ❌
- Vercel (black/white precision, Geist) ❌
- Glassmorphism, neumorphism, gradients, glow ❌

## Como usar (checklist de auditoria, não catálogo)
1. Ler `references/claude-DESIGN.md` → extrair: paleta semântica, escala tipográfica, princípios de layout, do's/don'ts
2. Comparar com `firmianos-ai/DESIGN.md` atual → identificar gaps (tokens centralizados, mobile, a11y)
3. Usar como validação: "nossa escala tipográfica segue proporção harmônica?" "nosso acento tem papel semântico claro?"

## Limites
- É coleção estática de markdown — não executa código
- Design tokens são extraídos de CSS público, podem não refletir versão atual do site
- Não substitui decisões de design próprias

## O que aprendi (TASK-005)
- Repo tem 134+ DESIGN.md mas estrutura é `design-md/<brand>/DESIGN.md` — sparse checkout funciona
- **Claude DESIGN.md** é a referência mais valiosa: warm terracotta accent, clean editorial layout, serif/sans pairing, semantic color roles
- **Anthropic DESIGN.md**: warm ivory paper, sans lead-ins running into serif sentences, oat-toned pills
- Ambos evitam: gradientes, glass, sombras pesadas, cards genéricos
- Formato Stitch DESIGN.md é consistente: Visual Theme, Color Palette & Roles, Typography Rules, Component Stylings, Layout Principles, Depth & Elevation, Do's and Don'ts, Responsive Behavior, Agent Prompt Guide

## Referências
- Repo: https://github.com/VoltAgent/awesome-design-md
- License: MIT
- Stars: ~129k
- Last update: Oct 2026
- Stitch format spec: https://stitch.withgoogle.com/docs/design-md/specification/