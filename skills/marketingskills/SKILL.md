# Skill: marketingskills

> Coleção de skills de marketing (SEO, copywriting, CRO, analytics, AI-SEO) do Corey Haines. MIT, ~64k stars, instalável via Hermes skills hub.

## Skills instaladas (5 de 53+)

| Skill | Função | Quando usar |
|-------|--------|-------------|
| **seo-audit** | Auditoria técnica SEO completa | Antes de publicar, ao migrar site, queda de tráfego |
| **ai-seo** | Otimização para IA crawlers (ChatGPT, Perplexity, Claude) | Novo site, querer aparecer em respostas de IA, `llms.txt` |
| **copywriting** | Frameworks de headline, CTA, transições naturais | Escrever artigos, landing pages, emails, anúncios |
| **cro** | Experimentos de conversão (títulos, forms, ToC) | Melhorar CTR, tempo na página, conversão de newsletter |
| **analytics** | GA4/GTM implementation, event library | Configurar medição, definir eventos, dashboards |

## Quando usar
- Auditar SEO técnico de site próprio ou cliente
- Otimizar para buscadores tradicionais + IA crawlers
- Escrever copy que converte (artigos, landings, emails)
- Configurar analytics corretamente do zero

## Quando NÃO usar
- SEO off-page (link building, PR) — estas skills são on-page/técnico
- SEO local avançado (Google Business Profile) — skill `local-seo` existe separadamente
- Paid ads management — skills `ads`, `ad-creative` existem separadamente

## Instalação no Termux (via Hermes)
```bash
# Via Hermes skills hub (recomendado - scan de segurança automático)
hermes skills install skills-sh/coreyhaines31/marketingskills/seo-audit --yes
hermes skills install skills-sh/coreyhaines31/marketingskills/ai-seo --yes
hermes skills install skills-sh/coreyhaines31/marketingskills/copywriting --yes
hermes skills install skills-sh/coreyhaines31/marketingskills/cro --yes
hermes skills install skills-sh/coreyhaines31/marketingskills/analytics --yes

# Outras skills úteis disponíveis:
# hermes skills install skills-sh/coreyhaines31/marketingskills/content-strategy --yes
# hermes skills install skills-sh/coreyhaines31/marketingskills/emails --yes
# hermes skills install skills-sh/coreyhaines31/marketingskills/competitors --yes
```

## Como usar (no Hermes)
As skills carregam automaticamente na próxima sessão. Para invocar:
```
"Faça uma auditoria SEO completa do site X usando a skill seo-audit"
"Otimize este artigo para IA crawlers usando ai-seo"
"Reescreva este headline usando frameworks de copywriting"
"Sugira experimentos CRO para esta landing page"
"Configure GA4 events para este site usando analytics"
```

## Exemplos reais (testados na TASK-004)

### seo-audit
- Identificou itens críticos: sitemap.xml, robots.txt, llms.txt, Schema.org, OG tags
- Priorizou por impacto: Crítico → Alto → Médio
- Gerou checklist acionável para implementação

### ai-seo
- Explicou necessidade de `llms.txt` e `robots.txt` para IA crawlers
- Detalhou Schema.org Article, FAQPage, BreadcrumbList, Organization
- Cobriu agent-readiness: linked discovery files, citations, format volatility

### copywriting
- Frameworks: PAS, AIDA, 4U, antes/depois/ponte
- Referências: ai-tells.md (evitar "gradiente", "revolucionário", emoji ícone), copy-frameworks.md, natural-transitions.md

### cro
- Experimentos: headline tests, meta description CTR, ToC placement, form length
- Referências: experiments.md (estrutura: hipótese, variante, métrica, duração), form.md

### analytics
- GA4 implementation via GTM, event naming convention (snake_case)
- Referências: ga4-implementation.md, gtm-implementation.md, event-library.md

## Limites no celular
- **Memória**: Skills são apenas Markdown + JSON (evals) + referências — ~KB cada, zero runtime
- **Bateria**: Zero impacto — só carrega prompts no contexto do Hermes
- **Rede**: Só na instalação (download via Hermes hub)
- **Compatibilidade**: Funciona em qualquer Hermes (não precisa Termux específico)

## O que aprendi (TASK-004)
- **Instalação via Hermes hub** é superior a git submodule: scan de segurança automático (SAFE), versionamento, update fácil
- **Seletividade**: Não instale todas as 53 skills — escolha só o que precisa (5 instaladas = suficiente para auditoria completa)
- **Sinergia**: seo-audit + ai-seo + copywriting + cro + analytics = pipeline completo de auditoria → otimização → medição
- **Referências práticas**: Cada skill traz arquivos `.md` de referência (ex: `title-tags.md`, `agent-readiness.md`, `experiments.md`) que servem como cheat sheet
- **Evals incluídos**: Cada skill tem `evals/evals.json` para testar se o agente aplica corretamente

## Referências
- Repo: https://github.com/coreyhaines31/marketingskills
- Skills hub: `hermes skills search marketingskills`
- Site: https://marketing-skills.com/
- Licença: MIT