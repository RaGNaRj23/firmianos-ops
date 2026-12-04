# Skill: anthropic-document-skills

> Skills oficiais da Anthropic para manipulação de documentos Office. Apache 2.0, trusted no Hermes.

## Skills copiadas (5 skills)

| Skill | Função | Licença | Fonte |
|-------|--------|---------|-------|
| **docx** | Criar, ler, editar Word (.docx/.dotx) | Apache 2.0 | anthropics/skills/skills/docx |
| **pdf** | Manipular PDFs (ler, extrair, criar) | Apache 2.0 | anthropics/skills/skills/pdf |
| **pptx** | Criar, editar PowerPoint (.pptx/.potx) | Apache 2.0 | anthropics/skills/skills/pptx |
| **xlsx** | Criar, ler, editar Excel (.xlsx) | Apache 2.0 | anthropics/skills/skills/xlsx |
| **frontend-design** | Design visual intencional para web artifacts | Apache 2.0 | anthropics/skills/skills/frontend-design |

## Para que serve (cada uma)

### docx
- Criar documentos Word profissionais (TOC, headings, page numbers, letterheads)
- Editar .docx existente: unpack → editar `word/document.xml` → zip
- Ler conteúdo: `pandoc -t markdown file.docx`
- Insert/replace images, find-and-replace, tracked changes, comments

### pdf
- Extrair texto/imagens de PDFs
- Criar PDFs via código
- Manipular estrutura (merge, split, rotate)

### pptx
- Criar apresentações PowerPoint
- Editar slides, layouts, masters
- Inserir charts, tabelas, imagens

### xlsx
- Criar/editar planilhas Excel
- Formulas, formatação, charts
- Ler dados estruturados

### frontend-design
- Guidance para design visual distinto e intencional
- Cores, tipografia, spacing, component patterns
- Para web artifacts (HTML/CSS/JS)

## Quando usar
- Qualquer task que envolva criar/editar/ler documentos Office
- Geração de relatórios, apresentações, planilhas automatizadas
- Design de interfaces web (frontend-design)

## Quando NÃO usar
- Google Docs/Sheets/Slides (formato diferente)
- Markdown/texto puro (overkill)
- Tasks puramente de código sem deliverable de documento

## Instalação no Termux (via cópia local)
```bash
# Já copiado para firmianos-ops/skills/
# Para usar no Hermes, as skills carregam automaticamente se estiverem em ./skills/
# ou registrar via hermes skills (quando rate limit permitir)
```

## Como testar (conceitual)
```bash
# No Hermes com a skill carregada:
# "Crie um relatório em Word com TOC e tabelas"
# → skill docx dispara, escreve script docx-js, gera .docx
```

## Limites no celular
- **Memória**: Skills são Markdown + scripts Node/Python leves (~KB-MB)
- **Bateria**: Zero idle; execução depende do script (docx-js, pandas, etc.)
- **Dependências**: 
  - docx → `docx` npm package (preinstalado no skill)
  - pdf → `pymupdf` / `pdf-lib`
  - pptx → `pptxgenjs` / `python-pptx`
  - xlsx → `openpyxl` / `xlsx` npm
  - frontend-design → zero deps, só guidance
- **Rede**: Só na 1ª execução se precisar `npm install` / `pip install`

## O que aprendi
- Todas as 5 skills são **Apache 2.0** — open source verdadeiro
- Estão no Hermes hub como "trusted" (oficiais da Anthropic)
- Rate limit do GitHub API bloqueou `hermes skills install` — cópia local via `git sparse-checkout` funcionou
- Skills são prompts + scripts de referência — o agente escreve o código real
- `docx` usa abordagem unpack/edit/zip para editar existentes (docx-js não abre existentes)

## Referências
- Repo: https://github.com/anthropics/skills
- Skills hub: `hermes skills search anthropic`
- Licenças: Apache 2.0 em cada pasta `LICENSE.txt`