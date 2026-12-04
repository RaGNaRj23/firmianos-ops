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

## Uso real na TASK-003 (docx)

### Criação de .docx via docx-js (npm)
```bash
# 1. Instalar docx (se não tiver)
npm install docx

# 2. Script Node.js usando docx-js API
# Exemplo em /tmp/docx_project/create_docx.js
# Gera: /tmp/guia_bruno_medeiros.docx (11.6 KB)
# Conteúdo: títulos, código, tabela, checkboxes, listas
```

### Gotchas do docx-js (confirmados na prática)
- **Page size**: Default A4 — OK para documentos brasileiros
- **Headings**: Precisam estilo explícito (`heading1`, `heading2`…) com `keepNext: true`, `spacing.before/after`, font definida por nível
- **Tabelas**: `columnWidths` na tabela + `width` em cada célula (DXA). Soma = largura da tabela. `ShadingType.CLEAR` (não SOLID)
- **Listas**: Use `Bullet` numbering config, não literal `•`
- **Code blocks**: Paragraphs separados, monospace font
- **Checkboxes**: Renderizados como `☐` Unicode — markitdown lê como checkbox
- **Quebras de linha**: Paragraphs separados, nunca `\n` em TextRun

## Como testar (real)
```bash
# No Hermes com a skill carregada:
# "Crie um relatório em Word com TOC e tabelas"
# → skill docx dispara, escreve script docx-js, gera .docx
```

## Limites no celular
- **Memória**: Skills são Markdown + scripts Node/Python leves (~KB-MB)
- **Bateria**: Zero idle; execução depende do script (docx-js, pandas, etc.)
- **Dependências**: 
  - docx → `docx` npm package (instalar local no projeto)
  - pdf → `pymupdf` / `pdf-lib`
  - pptx → `pptxgenjs` / `python-pptx`
  - xlsx → `openpyxl` / `xlsx` npm
  - frontend-design → zero deps, só guidance
- **Rede**: Só na 1ª execução se precisar `npm install` / `pip install`

## O que aprendi (atualizado pós-TASK-003)
- Todas as 5 skills são **Apache 2.0** — open source verdadeiro
- Estão no Hermes hub como "trusted" (oficiais da Anthropic)
- Rate limit do GitHub API bloqueou `hermes skills install` — cópia local via `git sparse-checkout` funcionou
- Skills são prompts + scripts de referência — o agente escreve o código real
- `docx` usa abordagem unpack/edit/zip para editar existentes (docx-js não abre existentes)
- **Criação real funcionou**: docx-js instalado local (`npm install docx` em projeto), script Node gerou .docx válido (11.6 KB) com estrutura complexa
- **Pipeline docx-js → markitdown validado**: .docx criado → markitdown converteu para MD com alta fidelidade (tabela com issue menor)
- **Scripts de apoio**: `scripts/merge_runs.py`, `scripts/office/soffice.py`, `scripts/office/validate.py` disponíveis para edição/validação avançada

## Referências
- Repo: https://github.com/anthropics/skills
- Skills hub: `hermes skills search anthropic`
- Licenças: Apache 2.0 em cada pasta `LICENSE.txt`