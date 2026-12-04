# Como publicar um site de graça com IA + GitHub + Cloudflare

O Bruno Medeiros migrou 167 sites para infraestrutura zero-custo. O segredo não é mágica — é escolher as ferramentas certas e deixar a IA fazer o trabalho pesado.

---

## O problema real

Hospedagem tradicional custa caro. VPS, Netlify Pro, Vercel Pro, AWS — a fatura sobe rápido quando você tem dezenas de projetos. A maioria dos sites não precisa de servidor dinâmico: são estáticos, servidos via CDN.

---

## A stack que resolve

| Camada | Ferramenta | Custo | Por que |
|--------|------------|-------|---------|
| Framework | Astro | Grátis | Gera HTML estático, islands de interatividade, performance nativa |
| Git/Deploy | GitHub + Cloudflare Pages | Grátis | 500 builds/mês, 100 GB bandwidth, CDN global, SSL automático |
| Geração de código | IA (Claude, GPT, Cursor) | Seu tempo | Escreve boilerplate, componentes, config em segundos |

---

## Passo a passo (o que o vídeo mostra + o que ele pula)

### 1. Crie o projeto Astro
```bash
npm create astro@latest meu-site
cd meu-site
```
Escolha "Empty" ou "Blog" — o Astro detecta TypeScript, Tailwind, etc.

### 2. Configure para saída estática
```js
// astro.config.mjs
import { defineConfig } from 'astro/config';

export default defineConfig({
  output: 'static',
  adapter: undefined,
});
```
Sem adapter, sem Node no runtime. Só arquivos em `dist/`.

### 3. Peça à IA para gerar o site
Prompts que funcionam:
- "Crie um site institucional em Astro + Tailwind: hero, serviços, depoimentos, contato. Componentes reutilizáveis."
- "Migre este HTML/CSS para componentes Astro: [cole o código]. Mantenha semântica e acessibilidade."
- "Gere `astro.config.mjs` otimizado para Cloudflare Pages: headers de cache, compressão, CSP básico."

**O vídeo não mostra os prompts exatos.** Teste, itere, salve os que funcionam.

### 4. Build e teste local
```bash
npm run build
npm run preview
```
Abra `localhost:4321`. Quebrou? A IA corrige — cole o erro.

### 5. Push para GitHub
```bash
git init && git add . && git commit -m "Initial Astro site"
git branch -M main
git remote add origin https://github.com/seu-usuario/seu-repo.git
git push -u origin main
```

### 6. Deploy no Cloudflare Pages
Dashboard → Workers & Pages → Create application → Pages → Connect to Git.

**Configurações que o vídeo assume:**
- Framework preset: **Astro**
- Build command: `npm run build` (ou `npm ci && npm run build`)
- Build output directory: `dist`
- Production branch: `main`

Clique **Save and Deploy**. Em ~1 minuto: `https://seu-projeto.pages.dev`.

### 7. Domínio próprio (opcional)
Pages → Custom domains → Add domain. DNS: CNAME para `seu-projeto.pages.dev`. SSL automático.

---

## O que ninguém te conta (gaps do vídeo)

| Gap | Impacto | Solução |
|-----|---------|---------|
| **Prompts exatos** | Sem eles, você gasta horas testando | Documente seus prompts que funcionam |
| **Build command exato** | `npm run build` vs `npm ci && npm run build` | Use `npm ci` em CI para cache confiável |
| **Variáveis de ambiente** | API keys, tokens não vão no repo | Adicione no dashboard Pages → Settings → Environment variables |
| **Headers de cache** | Performance e SEO | Crie `public/_headers` com `Cache-Control` |
| **Redirects** | URLs legadas, trailing slash | `public/_redirects` |
| **Limites grátis** | 500 builds/mês, 100 GB | Monitore no dashboard; otimize assets |
| **Preview deploys** | Testar PR antes de merge | Automático em branches não-produção |

---

## Checklist antes de publicar

- [ ] `npm run build` passa sem warning
- [ ] `npm run preview` renderiza tudo
- [ ] Repo GitHub acessível pelo Cloudflare
- [ ] Branch `main` com último commit
- [ ] Build command e output directory certos no dashboard
- [ ] Env vars (se houver) configuradas
- [ ] `public/_headers` e `public/_redirects` se precisar
- [ ] Domínio customizado com DNS propagado
- [ ] SSL ativo (automático)
- [ ] Teste `*.pages.dev` antes de apontar domínio

---

## Limites reais do plano gratuito (2026)

| Recurso | Limite | O que fazer se estourar |
|---------|--------|-------------------------|
| Builds/mês | 500 | Otimize: cache `node_modules`, builds incrementais |
| Bandwidth | 100 GB | Comprima imagens, ative Brotli/Gzip |
| Tamanho build | 25 MB | Code-splitting, remova dependências mortas |
| Funções (se usar) | 100k invocações/dia | Mova lógica pesada para Worker separado |
| Retenção deploys | 30 dias | Não confie como backup |

---

## Conclusão: funciona, mas exige disciplina

A stack **IA + Astro + GitHub + Cloudflare Pages** elimina custo de hospedagem para sites estáticos. O vídeo do Bruno prova em escala (167 sites).

O que separa quem consegue de quem trava:
1. **Prompts versionados** — trate prompts como código
2. **Build reprodutível** — `npm ci`, lockfiles, versões fixas
3. **Observabilidade** — monitore builds, bandwidth, erros no dashboard
4. **Fallback** — saiba migrar para Worker/Pages Functions se precisar de backend

Não é "de graça para sempre" — é "grátis enquanto cabe nos limites generosos do Cloudflare". Para 99% dos sites pessoais, portfólios, blogs, documentação e landing pages: cabe.

---

*Rascunho editorial — não publicado. Baseado no vídeo "MIGREI 167 SITES PARA IA E NÃO PAGO MAIS HOSPEDAGEM" (Bruno Medeiros, youtu.be/REfJlJY5j7w) e validação técnica das ferramentas da Fase 1 (yt-dlp, markitdown, anthropic-docx).*