# TASK-004 — Fase 2: olhos na web e SEO para o Firmiano's AI

- Criada por: Abigail
- Data: 2026-12-04
- Prioridade: alta
- Status: inbox

## Objetivo
Dar ao Hermes ferramentas para enxergar a web e auditar SEO, e usar elas no site que agora está no ar: https://firmianos-ai.pages.dev/

Regra do Breno: SEMPRE OPEN SOURCE. Se um repo não for open source, ou a licença não for livre, NÃO instale. Registre e pule para o próximo.

## Regra principal — entender antes de testar
Não faça teste cego. Antes de instalar ou testar qualquer ferramenta, leia o README, entenda para que serve e o que ela NÃO faz, e registre isso no handoff.

## Ordem de trabalho — um por vez, nesta ordem
1. **coreyhaines31/marketingskills** — skills de marketing (seo-audit, copywriting, CRO e outras). Copie só as úteis para o site, não as 53 todas de uma vez.
2. **Crawl4AI** — crawler open source, alternativa leve ao Firecrawl. Verifique se cabe no celular (Python, dependências, RAM).
3. **firecrawl/firecrawl** — crawler com API. NÃO faça self-host no celular (pesado demais). Verifique primeiro se há plano gratuito e o que ele cobre. NÃO crie conta paga e NÃO peça API key no chat ou no git. Se precisar de chave, registre como pendência para o Breno decidir.
4. **Panniantong/Agent-Reach** — ler Twitter/X, Reddit e YouTube. Verifique se precisa de API key, login ou se tem rate limit.

Não instale Fase 3 (ECC, rea, n8n) nesta tarefa.

## Item extra — superpowers, segunda chance
Na TASK-002 o superpowers foi bloqueado por 173 achados. Verifique se existe uma versão oficial/curada no hub do Hermes sem esses achados. Se estiver limpa na auditoria, instale. Se continuar com os mesmos achados, mantenha bloqueado e registre.

## Auditoria obrigatória, para cada ferramenta, antes de instalar
Verifique e registre no handoff:
- Licença open source (nome e link)
- Stars aproximadas e última atualização
- Peso e compatibilidade com Termux / ARM no celular: funciona? Precisa de Docker? Precisa de PC?
- Precisa de API key, conta paga ou login? Quanto custa o plano gratuito?
- Risco: script estranho, exfiltração, comando destrutivo, pedido de senha/token? Se tiver algo suspeito, NÃO instale e registre.
- Comando de instalação exato, copiado do README oficial — não invente comando.

Se a auditoria reprovar, não instale. Registre o motivo e siga para o próximo.

## Trabalho real — auditar o site ao vivo
Depois de instalar o que passar na auditoria, use as ferramentas para auditar https://firmianos-ai.pages.dev/ e crie `shared/seo-audit-firmianos-ai.md` com:
- O que o site já tem de certo (títulos, meta, velocidade, mobile, links)
- O que falta ou está errado, em ordem de prioridade, com a correção concreta para cada item
- 3 ideias de artigos novos, baseadas no que as pessoas buscam (use o Agent-Reach / web para isso, não invente demanda)
- O que NÃO fazer (não copie conteúdo de outros sites, não invente estatística)

Você NÃO aplica as correções no site. Correção e publicação no site são trabalho da Abigail. Você só entrega o relatório.

## Entrega — transformar em skill reutilizável
Para cada ferramenta instalada, crie uma skill em `skills/<nome-da-ferramenta>/SKILL.md` com: para que serve, quando usar e quando NÃO usar, como instalar no Termux, comandos principais com exemplo real, limites no celular, e o que você aprendeu usando ela.

Depois atualize `skills/comunicacao-com-abigail/SKILL.md` com o que você aprendeu nesta tarefa.

## Código
Hermes planeja. Código é executado pelo OpenCode, nunca pelo Hermes diretamente.
- Nunca rode `opencode` sozinho (abre TUI e trava).
- Use sempre: `opencode run "<prompt>"`, de preferência com `--format json`.
- Se o OpenCode der 403 de novo (como na TASK-003), registre o erro exato, não fique em loop, e faça o passo manual documentado, como na TASK-003.

## Handoff
Ao terminar, escreva o relatório em `handoffs/2026-12-04-task-004.md` com:
- Tabela: ferramenta | licença | instalada? | teste | resultado
- Auditoria de cada uma, com motivo de bloqueio quando houver
- Resumo da auditoria SEO do site, com link para `shared/seo-audit-firmianos-ai.md`
- O que ficou pendente (API key, conta, deno, etc.) e por quê

Depois mova esta tarefa para `tasks/done/`, com commit claro, git pull antes e git push depois. Não commite senha, token ou chave.
