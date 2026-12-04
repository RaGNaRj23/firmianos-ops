# Teste Real do markitdown com arquivo .docx

## Arquivo testado
- **Origem:** `/tmp/guia_bruno_medeiros.docx` (criado via docx-js / anthropic-docx skill)
- **Tamanho:** 11.6 KB
- **Conteúdo:** Guia completo com títulos, listas, código, tabela, checkboxes

## Comando executado
```bash
markitdown /tmp/guia_bruno_medeiros.docx > /tmp/teste-markitdown-real.md
```

## Tempo de execução
~1-2 segundos (warning de GPU inofensivo ignorado)

## Resultado da conversão

### ✅ O que funcionou bem
| Elemento | Preservado? | Observação |
|----------|-------------|------------|
| Títulos (Heading 1, Title) | ✅ Sim | Convertidos para `# ` e `## ` |
| Negrito/Itálico | ✅ Sim | `**texto**`, `*texto*` |
| Blocos de código | ✅ Sim | Fences `` ``` `` mantidos |
| Listas com bullets | ✅ Sim | `- item` preservado |
| Tabelas | ⚠️ Parcial | Primeira linha vazia; dados OK |
| Checkboxes | ✅ Sim | `☐ texto` preservado |
| Links/URLs | ✅ Sim | Mantidos como texto |

### ⚠️ Problemas menores
1. **Tabela**: Primeira linha saiu com células vazias (`| | |` / `| --- | --- |` / `| **Item** | **Detalhes** |`) — a header row original foi duplicada
2. **Warning GPU**: `onnxruntime` warning sobre `/sys/class/drm` — inofensivo (sem GPU no container)
3. **Escapamento**: Underscores em URLs escapados (`SEU\_USUARIO`) — correto para Markdown

## Comparação com teste anterior (TASK-002)
| Teste | Arquivo | Tempo | Qualidade |
|-------|---------|-------|-----------|
| TASK-002 | .md → .md | <1s | Perfeito (identidade) |
| TASK-003 | .docx → .md | ~1-2s | Muito bom (pequenos issues na tabela) |

## Conclusão
**markitdown é viável para produção** no celular para converter .docx → .md:
- Velocidade aceitável (< 2s para 11KB)
- Fidelidade alta para estrutura de documento
- Tabela precisa de pós-processamento leve se crítica
- Dependências pesadas (onnxruntime, torch) só na 1ª execução

## Próximos passos recomendados
- Testar com PDF real (pymupdf)
- Testar com .docx mais complexo (imagens, tracked changes)
- Validar se `pandoc -t markdown` dá resultado melhor para tabelas