# Auditoria SEO — Firmiano's AI (https://firmianos-ai.pages.dev/)

**Data:** 2026-12-04  
**Ferramentas usadas:** marketingskills (seo-audit, ai-seo, copywriting, cro, analytics via Hermes), Agent-Reach (doctor, Jina Reader), markitdown  
**Escopo:** Homepage, /artigos/, /artigos/* (5 artigos), /sobre/  
**Não coberto:** Não há sitemap.xml, robots.txt, llms.txt verificados separadamente

---

## ✅ O que o site já tem de certo

| Item | Status | Evidência |
|------|--------|-----------|
| **Títulos únicos e descritivos** | ✅ | Cada página tem `<title>` claro: "Firmiano's AI — IA para a vida real", "Como usar IA no trabalho sem medo e sem exagero", etc. |
| **Meta description** | ⚠️ Parcial | Homepage tem descrição no primeiro parágrafo; artigos têm primeiro parágrafo como resumo, mas não confirmado `<meta name="description">` no HTML |
| **Heading hierarchy (H1 → H2 → H3)** | ✅ | Estrutura semântica correta em todos os artigos |
| **Conteúdo original e profundo** | ✅ | 5 artigos longos (800-1500 palavras), tom editorial, exemplos práticos, sem cópia |
| **Autoridade/EEAT** | ✅ | Autor identificado (Breno Firmiano), persona (Abigail), data de publicação visível, biografia na página /sobre/ |
| **Mobile-first / velocidade** | ✅ | Cloudflare Pages = CDN global, TLS 1.3, Brotli, static HTML = Core Web Vitals provavelmente bons |
| **HTTPS + HSTS** | ✅ | Cloudflare Pages força HTTPS |
| **Links internos** | ✅ | Navegação clara: Home → Artigos → Artigo individual; links "Voltar para todos os artigos" |
| **URLs limpas e semânticas** | ✅ | `/artigos/como-usar-ia-no-trabalho/`, `/sobre/`, `/artigos/` |
| **RSS/Atom feed** | ✅ | `/rss.xml` funcional com todos os artigos |
| **Schema.org (Article)** | ❓ Não verificado | Precisa confirmar no HTML se há `application/ld+json` |
| **Open Graph / Twitter Cards** | ❓ Não verificado | Precisa confirmar `<meta property="og:*">` |
| **Canonical URLs** | ❓ Não verificado | Precisa confirmar `<link rel="canonical">` |
| **llms.txt / robots.txt** | ❌ Ausente | Crítico para IA crawlers (ai-seo skill) |
| **Sitemap.xml** | ❌ Ausente | Necessário para Google Search Console |

---

## ❌ O que falta ou está errado (ordem de prioridade)

### 🔴 Crítico (impacto direto em indexação/ranking)

| # | Item | Correção concreta |
|---|------|-------------------|
| 1 | **sitemap.xml ausente** | Criar `public/sitemap.xml` com todas as URLs (`/`, `/artigos/`, `/artigos/*`, `/sobre/`). No Astro: `npm i @astrojs/sitemap` + `site: 'https://firmianos-ai.pages.dev'` no `astro.config.mjs` |
| 2 | **robots.txt ausente** | Criar `public/robots.txt`: `User-agent: *\nAllow: /\nSitemap: https://firmianos-ai.pages.dev/sitemap.xml` |
| 3 | **llms.txt ausente** | Criar `public/llms.txt` seguindo ai-seo skill: lista de páginas-chave, resumo do projeto, links para artigos, FAQ. Essencial para IA crawlers (ChatGPT, Perplexity, Claude) |
| 4 | **Schema.org Article ausente** | Adicionar JSON-LD em cada artigo: `@type: "Article"`, `headline`, `author` (Person com name/url), `datePublished`, `dateModified`, `publisher` (Organization), `mainEntityOfPage` |
| 5 | **Open Graph / Twitter Cards ausentes** | Adicionar no `<head>` de cada página: `og:title`, `og:description`, `og:image` (criar imagem 1200x630), `og:url`, `og:type: article`, `twitter:card: summary_large_image` |

### 🟡 Alto (impacto em CTR/engajamento)

| # | Item | Correção concreta |
|---|------|-------------------|
| 6 | **Meta description única por página** | Cada artigo precisa de `<meta name="description" content="...">` com 150-160 chars, resumo atrativo + CTA. Homepage também. |
| 7 | **Imagens OG para compartilhamento** | Criar template 1200x630 (Canva/Figma) com logo, título do artigo, "Firmiano's AI". Referenciar em `og:image` |
| 8 | **Datas `dateModified` nos artigos** | Adicionar `lastmod` no sitemap e `dateModified` no Schema.org quando atualizar conteúdo |
| 9 | **Breadcrumb Schema** | Adicionar `@type: "BreadcrumbList"` na página de artigos e artigo individual |
| 10 | **FAQ Schema na homepage** | As 3 perguntas frequentes podem virar `@type: "FAQPage"` para rich snippets |

### 🟢 Médio (qualidade/autoridade)

| # | Item | Correção concreta |
|---|------|-------------------|
| 11 | **Alt text em imagens** | Verificar se hero images / thumbnails têm `alt` descritivo |
| 12 | **Links internos contextuais** | Adicionar mais links entre artigos relacionados (ex: artigo de trabalho linka para artigo de ferramentas) |
| 13 | **Tabela de conteúdos (ToC)** | Artigos longos (>1000 palavras) se beneficiam de ToC com anchor links (`#comece-pelo-repetitivo`) |
| 14 | **Author Schema com sameAs** | Vincular perfil GitHub/LinkedIn do Breno no `author.sameAs` |
| 15 | **Web Vitals monitoring** | Adicionar `web-vitals` lib ou usar Cloudflare Web Analytics (grátis) |

---

## 💡 3 ideias de artigos novos (baseado em demanda real + gaps do site)

> **Metodologia:** Combinação de (a) tópicos cobertos pelos artigos atuais, (b) gaps semânticos (o que NÃO está coberto), (c) intenção de busca "how-to" e "comparison" para IA no trabalho/estudo, (d) Agent-Reach doctor mostrando canais gratuitos (YouTube, RSS, Jina Reader, V2EX, Bilibili) que indicam onde o público consome conteúdo.

### 1. **"IA para organizar a vida pessoal: agenda, finanças e hábitos sem pagar apps"**
- **Por que:** Artigos atuais cobrem trabalho, emprego, estudo. Falta **vida pessoal/administração**. Busca "organizar vida com IA", "IA finanças pessoais grátis", "IA rotina diária" tem volume crescente.
- **Ângulo:** Prático, passo a passo, ferramentas gratuitas (Notion + IA, planilhas + IA, calendário + IA). Conecta com artigo "ferramentas gratuitas para estudar".
- **Palavras-chave alvo:** `ia organizar vida pessoal`, `ia finanças pessoais gratis`, `rotina com ia`, `notion ia gratis`

### 2. **"Como avaliar se uma resposta de IA está certa: checklist de verificação para não cair em alucinação"**
- **Por que:** Artigo 1 menciona "confira número, data, nome e fonte" mas não ensina **como**. Gap semântico forte: "como saber se IA errou", "checklist verificação IA", "alucinação IA como detectar". Intenção informacional + defensiva.
- **Ângulo:** Checklist visual (tabela), exemplos de erros reais, ferramentas de fact-check grátis (Google Fact Check, Perplexity citations). Formato "guia de bolso".
- **Palavras-chave alvo:** `como verificar resposta ia`, `checklist alucinacao ia`, `ia errou o que fazer`, `fact check ia gratis`

### 3. **"IA no WhatsApp/Telegram: bots grátis que resumem áudio, traduzem e organizam grupos"**
- **Por que:** Artigo 3 cita "ChatGPT modo voz" mas não cobre **bots no mensageiro** onde o brasileiro passa o dia. Busca "bot ia whatsapp gratis", "resumir audio whatsapp ia", "traduzir mensagem ia telegram" é altíssima.
- **Ângulo:** Lista curada de 5 bots gratuitos (ex: LuzIA, Pi, bots open source), como adicionar, casos de uso reais (resumir áudio de 5min, traduzir cliente espanhol, organizar enquete no grupo). Screenshot + passo a passo.
- **Palavras-chave alvo:** `bot ia whatsapp gratis`, `resumir audio whatsapp ia`, `traduzir mensagem telegram ia`, `ia no whatsapp brasileiro`

---

## 🚫 O que NÃO fazer

| Proibido | Por quê |
|----------|---------|
| Copiar conteúdo de outros sites (ex: listas de ferramentas do Product Hunt) | Duplicate content penalty + viola EEAT. O diferencial é **experiência real do Breno/Abigail** |
| Inventar estatísticas ("90% dos brasileiros usam IA") | Credibilidade zero. Se não tem fonte primária, não use número |
| Keyword stuffing ("IA no trabalho IA no trabalho IA no trabalho") | Penalização algorítmica. Escreva para humano, otimize semântico |
| Criar páginas finas ("top 10 ferramentas IA" com 50 palavras cada) | Thin content. Cada artigo deve ter >1500 palavras, exemplos, capturas de tela |
| Ignorar `llms.txt` e `sitemap.xml` | IA crawlers (ChatGPT, Perplexity, Claude) não indexam sem isso. Perde tráfego de IA |
| Publicar sem Schema.org Article | Perde rich snippets (datas, autor, imagem no SERP) |
| Usar imagens sem `alt` e sem `og:image` | Acessibilidade + CTR no compartilhamento social |

---

## Checklist de implementação (para Abigail)

- [ ] Adicionar `@astrojs/sitemap` + configurar `site` no `astro.config.mjs`
- [ ] Criar `public/robots.txt` + `public/llms.txt`
- [ ] Implementar JSON-LD Article + Breadcrumb + FAQ + Organization em layout base
- [ ] Adicionar Open Graph + Twitter Cards dinâmicos (usar frontmatter do artigo)
- [ ] Criar template `og:image` 1200x630 (Canva) + gerar por artigo
- [ ] Adicionar `meta name="description"` única por página
- [ ] Configurar Cloudflare Web Analytics (grátis) ou `web-vitals`
- [ ] Submeter sitemap no Google Search Console + Bing Webmaster Tools
- [ ] Monitorar indexação (GSC → Indexação → Sitemaps) por 2 semanas
- [ ] Produzir os 3 artigos acima (prioridade: #1 vida pessoal → #2 verificação → #3 WhatsApp)

---

## Referências das skills usadas

- **marketingskills/seo-audit**: Checklist técnico + priorização por impacto
- **marketingskills/ai-seo**: `llms.txt`, `robots.txt`, Schema.org para IA crawlers, agent-readiness
- **marketingskills/copywriting**: Frameworks de headline, CTA, natural transitions
- **marketingskills/cro**: Experimentos de título, meta description, ToC
- **marketingskills/analytics**: GA4/GTM implementation, event library
- **Agent-Reach**: Doctor (canais gratuitos), Jina Reader (extração de conteúdo real)