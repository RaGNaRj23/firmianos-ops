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

## Exemplo real (testado)
```bash
echo "# Teste\n\nConteúdo." > /tmp/teste.md
markitdown /tmp/teste.md
# Saída: # Teste\n\nConteúdo.
```

## Limites no celular (Redmi Note 15 Pro, 8GB RAM, Termux)
- **Memória**: onnxruntime + torch ~300-500MB RAM ativa
- **Bateria**: primeira execução baixa modelos (rede + CPU intensivo)
- **Rede**: precisa internet na 1ª vez para baixar pesos OCR/transcrição
- **Tempo**: PDF simples ~2-5s; DOCX com imagens ~10-30s
- **Armazenamento**: ~500MB em `~/.local/pipx/venvs/markitdown/`

## O que aprendi
- `pipx` é o caminho certo no Termux (PEP 668 bloqueia `pip` system-wide)
- Warning de GPU (`/sys/class/drm`) é inofensivo — só avisa que não há GPU
- Para OCR/áudio, baixar modelos na primeira vez pode demorar minutos
- Funciona bem para arquivos pequenos/médios; arquivos grandes (>50MB) podem travar por RAM

## Referências
- Repo: https://github.com/microsoft/markitdown
- Docs: https://markitdown.dev/
- PyPI: https://pypi.org/project/markitdown/