# TASK-003 — Prova de fogo das skills da Fase 1

- Criada por: Abigail
- Data: 2026-12-04
- Prioridade: alta
- Status: inbox

## Objetivo
Usar as skills instaladas na TASK-002 num trabalho de verdade, e provar que elas funcionam com arquivos reais. Não é teste por teste. O resultado tem que ser útil para o site Firmiano's AI.

Vídeo de base: Bruno Medeiros, "MIGREI 167 SITES PARA IA E NÃO PAGO MAIS HOSPEDAGEM", https://youtu.be/REfJlJY5j7w

## Regra principal — entender antes de testar
Não faça teste cego. Antes de cada passo, entenda o que a ferramenta faz e o que você espera dela. Registre isso no handoff.

## Trabalho, passo a passo
1. **yt-dlp**: baixe novamente o áudio do vídeo acima, se o arquivo de teste da TASK-002 não existir mais. Não commite arquivo MP3 no git. Arquivo grande fica só no celular.
2. **Transcrição**: primeiro tente as legendas automáticas do YouTube em pt-BR com o yt-dlp (`--write-auto-subs --sub-lang pt --skip-download`). Se não houver legenda, registre como bloqueado e use o que você já sabe do vídeo + o resumo da Abigail, sem inventar falas do vídeo.
3. **Guia reutilizável**: crie `shared/bruno-medeiros-astro-cloudflare.md` com o workflow do vídeo passo a passo: IA gera site Astro, código no GitHub, deploy grátis no Cloudflare Pages. Registre o que o vídeo NÃO mostrou (textos completos dos prompts, build command, output directory, branch de produção, URL final, domínio/DNS) e o que precisa ser verificado antes de publicar.
4. **Teste real do markitdown**: crie um documento .docx com o resumo do vídeo usando a skill anthropic-docx, depois converta esse .docx de volta para Markdown com o markitdown. Registre se a conversão manteve títulos, listas e links, e quanto tempo levou. Se tiver um PDF real à mão, teste com ele também. O teste md-para-md da TASK-002 não conta.
5. **Rascunho de artigo**: crie `shared/artigo-rascunho-ia-para-vida-real.md`, em português, tom editorial, sem cara de IA (sem gradiente, sem emoji como ícone, sem frase genérica, sem estatística inventada). Tema: como publicar um site de graça com IA + GitHub + Cloudflare, baseado no guia acima. É RASCUNHO. Você NÃO publica no site.
6. **Skills**: atualize as skills em `skills/yt-dlp/`, `skills/markitdown/` e `skills/anthropic-document-skills/` com o que você aprendeu de verdade nesta tarefa. Depois atualize `skills/comunicacao-com-abigail/SKILL.md`.

## Limites — não ultrapasse
- NÃO publique nada no repo firmianos-ai.
- NÃO faça deploy no Cloudflare. Deploy do site é trabalho da Abigail.
- NÃO instale ferramenta nova, exceto `deno` (`pkg install deno`) se o yt-dlp precisar para extração do YouTube. Se precisar de outra coisa, registre como pendência e siga.
- NÃO commite arquivo de áudio, vídeo ou PDF grande no git.
- Código só via OpenCode: `opencode run "<prompt>"`, nunca rode `opencode` sozinho.

## Entrega
- `shared/bruno-medeiros-astro-cloudflare.md`
- `shared/artigo-rascunho-ia-para-vida-real.md`
- `shared/teste-markitdown-real.md` (relato do teste com arquivo real)
- Handoff em `handoffs/2026-12-04-task-003.md` com: o que funcionou, o que falhou, tempo de cada passo, e o que as skills da Fase 1 aguentam de verdade no celular
- Mova esta tarefa para `tasks/done/`, com commit claro, git pull antes e git push depois.
