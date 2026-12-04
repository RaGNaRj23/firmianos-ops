# Skill: markitdown

> Conversor universal de arquivos para Markdown. Microsoft, MIT license, ~165k stars.

## Para que serve
Converter PDF, DOCX, XLSX, PPTX, HTML, CSV, JSON, XML, EPUB, imagens (OCR), áudio (transcrição), e mais para Markdown limpo. Útil para ingestão de documentos em LLMs, RAG, indexação.

## Quando usar
- Precisa extrair texto de arquivos Office/PDF para Markdown
- Pipeline de ingestão de documentos
- Converter arquivos diversos para formato legível por LLM

## Quando NÃO usar
- Arquivos já em Markdown/texto puro
- Conversão que precise preservar formatação complexa (layout, estilos)
- Processamento em lote massivo sem teste prévio (pode ser lento)

## Instalação no Termux (ARM64)
```bash
pipx install "markitdown[all]"
```
- Usa `pipx` (já no Termux) → cria venv isolado, não quebra Python do sistema
- Dependências pesadas (onnxruntime, torch, etc.) baixadas na primeira execução
- Requer ~500MB espaço + internet na 1ª vez

## Comandos principais
```bash
# Arquivo único
markitdown arquivo.pdf > saida.md

# Múltiplos arquivos
markitdown *.docx -o pasta_saida/

# Com OCR (imagens)
markitdown imagem.png --ocr

# Ajuda
markitdown --help
```

## Exemplos reais (testados na TASK-002 e TASK-003)
```bash
# TASK-002: Teste identidade MD→MD
echo "# Teste\n\nConteúdo." > /tmp/teste.md
markitdown /tmp/teste.md
# Saída: IDÊNTICA, <1s

# TASK-003: Teste real DOCX→MD (11.6 KB, guia com títulos, código, tabela, checkboxes)
markitdown /tmp/guia_bruno_medeiros.docx > /tmp/teste-markitdown-real.md
# Tempo: ~1-2s
# Warning GPU inofensivo ignorado
```

## Limites no celular (Redmi Note 15 Pro, 8GB RAM, Termux)
- **Memória**: onnxruntime + torch ~300-500MB RAM ativa
- **Bateria**: primeira execução baixa modelos (rede + CPU intensivo)
- **Rede**: precisa internet na 1ª vez para baixar pesos OCR/transcrição
- **Tempo**: PDF simples ~2-5s; DOCX com imagens ~10-30s; DOCX 11KB ~1-2s
- **Armazenamento**: ~500MB em `~/.local/pipx/venvs/markitdown/`

## Qualidade da conversão (DOCX → MD)

| Elemento | Preservado? | Observação |
|----------|-------------|------------|
| Títulos (Heading 1, Title) | ✅ Sim | Convertidos para `# ` e `## ` |
| Negrito/Itálico | ✅ Sim | `**texto**`, `*texto*` |
| Blocos de código | ✅ Sim | Fences `` ``` `` mantidos |
| Listas com bullets | ✅ Sim | `- item` preservado |
| Tabelas | ⚠️ Parcial | Header row duplicada (linha vazia extra) |
| Checkboxes | ✅ Sim | `☐ texto` preservado |
| Links/URLs | ✅ Sim | Mantidos (underscores escapados corretamente) |

## O que aprendi (atualizado pós-TASK-003)
- `pipx` é o caminho certo no Termux (PEP 668 bloqueia `pip` system-wide)
- Warning de GPU (`/sys/class/drm`) é inofensivo — só avisa que não há GPU
- Para OCR/áudio, baixar modelos na primeira vez pode demorar minutos
- Funciona bem para arquivos pequenos/médios; arquivos grandes (>50MB) podem travar por RAM
- **DOCX→MD real**: Fidelidade alta para estrutura; tabela tem issue menor (header duplicado); adequado para ingestão RAG
- **Comparação**: `pandoc -t markdown` pode dar melhor resultado para tabelas complexas
- **Pipeline viável**: docx-js (criar) → markitdown (converter) → Markdown limpo para LLM/RAG

## Referências
- Repo: https://github.com/microsoft/markitdown
- Docs: https://markitdown.dev/
- PyPI: https://pypi.org/project/markitdown/