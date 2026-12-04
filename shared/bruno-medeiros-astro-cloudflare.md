# Guia: Workflow do vídeo "MIGREI 167 SITES PARA IA E NÃO PAGO MAIS HOSPEDAGEM"
**Vídeo:** Bruno Medeiros — https://youtu.be/REfJlJY5j7w  
**Data:** 2026-12-04  
**Nota:** Legendas automáticas do YouTube indisponíveis (HTTP 429 rate limit). Guia baseado no título, contexto e conhecimento do workflow Astro + Cloudflare Pages.

---

## Resumo do vídeo (conforme título/contexto)
O vídeo demonstra como migrar sites estáticos para **Astro** + **GitHub** + **Cloudflare Pages** para hospedagem **gratuita** e de alta performance, eliminando custos de hospedagem tradicional.

---

## Workflow passo a passo

### 1. Preparação do projeto Astro
```bash
# Criar projeto Astro novo
npm create astro@latest meu-site
cd meu-site

# Ou migrar site existente para estrutura Astro
# - Mover HTML/CSS/JS para src/pages/ (routes)
# - Componentes em src/components/
# - Layouts em src/layouts/
# - Assets em public/ ou src/assets/
```

### 2. Configuração do Astro para deploy estático
```astro
// astro.config.mjs
import { defineConfig } from 'astro/config';

export default defineConfig({
  output: 'static',           // Gera arquivos estáticos (padrão)
  adapter: undefined,         // Não precisa de adapter para Cloudflare Pages
  build: {
    assets: 'assets',         // Pasta de assets no build
  },
});
```

### 3. Build local para testar
```bash
npm run build
# Output em ./dist/ (padrão) - arquivos estáticos prontos para deploy
npm run preview  # Testar localmente
```

### 4. Push para GitHub
```bash
git init
git add .
git commit -m "Initial Astro site"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/seu-repo.git
git push -u origin main
```

### 5. Deploy no Cloudflare Pages
**Via Dashboard (recomendado para primeira vez):**
1. Acesse https://dash.cloudflare.com → **Workers & Pages** → **Create application** → **Pages** → **Connect to Git**
2. Selecione o repositório GitHub
3. Configurações de build:
   - **Framework preset:** Astro
   - **Build command:** `npm run build` (ou `npm ci && npm run build`)
   - **Build output directory:** `dist` (padrão do Astro)
   - **Root directory:** `/` (ou subpasta se monorepo)
   - **Branch de produção:** `main`
4. Clique em **Save and Deploy**

**Via Wrangler CLI (para automação):**
```bash
npm install -g wrangler
wrangler pages deploy dist --project-name=meu-site --branch=main
```

### 6. Configuração de domínio customizado (opcional)
- No dashboard Pages → **Custom domains** → **Add domain**
- Adicione registros DNS apontando para Cloudflare Pages
- SSL automático (grátis)

---

## O que o vídeo NÃO mostrou (gaps a preencher)

| Item | Detalhes |
|------|----------|
| **Textos completos dos prompts** | Prompts exatos usados para IA gerar código Astro/Componentes |
| **Build command exato** | Se usa `npm run build`, `npm ci && npm run build`, ou `pnpm build` |
| **Output directory** | Confirmar se é `dist` (padrão Astro) ou customizado |
| **Branch de produção** | `main` vs `master` vs `production` |
| **URL final do deploy** | Formato: `https://<project>.pages.dev` ou domínio customizado |
| **Configuração DNS** | CNAME para `*.pages.dev` ou apex domain com CNAME flattening |
| **Variáveis de ambiente** | Secrets no Cloudflare Pages (API keys, etc.) |
| **Headers/Cache** | `_headers` e `_redirects` na pasta `public/` |
| **Funções/Edge** | Cloudflare Functions se precisar de backend leve |
| **Limites grátis** | 500 builds/mês, 100GB bandwidth, sites ilimitados |
| **Preview deployments** | Branch deploys automáticos para PRs |

---

## Checklist de verificação antes de publicar

- [ ] `npm run build` roda sem erros localmente
- [ ] `npm run preview` mostra o site correto
- [ ] Repositório GitHub público ou privado com acesso ao Cloudflare
- [ ] Branch `main` atualizada com último commit
- [ ] Build command e output directory configurados no Cloudflare Pages
- [ ] Variáveis de ambiente (se houver) adicionadas no dashboard
- [ ] `_headers` e `_redirects` em `public/` se necessário
- [ ] Domínio customizado (se usar) com DNS propagado
- [ ] SSL ativo (automático no Cloudflare)
- [ ] Testar URL `*.pages.dev` antes de apontar domínio próprio

---

## Limites do plano gratuito Cloudflare Pages (2026)
- **Builds:** 500/mês
- **Bandwidth:** 100 GB/mês
- **Sites:** Ilimitados
- **Tamanho do build:** 25 MB (arquivos compactados)
- **Funções:** 100.000 invocações/dia (se usar Functions)
- **Retenção de deploys:** 30 dias

---

## Próximos passos para o Firmiano's AI
1. Validar se o site atual pode ser migrado para Astro estático
2. Criar repo no GitHub (RaGNaRj23/firmianos-ai)
3. Configurar Cloudflare Pages apontando para o repo
4. Testar deploy de preview
5. Configurar domínio `firmianos.ai` (ou subdomínio)
6. Documentar prompts de IA usados para geração de código