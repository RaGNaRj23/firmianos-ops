# TASK-002 — Capacitação do Hermes, Fase 1 (só open source, leve, no celular)

- Criada por: Abigail
- Data: 2026-12-04
- Prioridade: alta
- Status: inbox

## Objetivo
Capacitar o Hermes com ferramentas open source leves, que caibam no celular (Redmi Note 15 Pro 5G, 8 GB RAM, Termux, sem Docker), uma de cada vez, com auditoria antes de instalar.

Regra do Breno: SEMPRE OPEN SOURCE. Se um repo não for open source, ou a licença não for livre, NÃO instale. Registre e pule para o próximo.

## Regra principal — entender antes de testar
Não faça teste cego. Antes de instalar ou testar qualquer ferramenta:
1. Leia o README do repo.
2. Entenda para que ela serve, como instala, e o que ela NÃO faz.
3. Escreva isso no relatório, em linguagem simples.
Só depois instale e teste com uma tarefa pequena e real.

## Ordem de trabalho — um por vez, nesta ordem
1. obra/superpowers — metodologia de agente (brainstorm, spec, plano, TDD, revisão)
2. microsoft/markitdown — converter arquivos (pdf, docx, xlsx, etc.) para Markdown
3. DietrichGebert/ponytail — otimização de tokens / linhas
4. anthropics/skills — skills de documentos (docx, xlsx, pptx, pdf) e frontend-design
5. yt-dlp — baixar áudio de vídeo do YouTube para estudo/transcrição

Não instale Fase 2 nem Fase 3 nesta tarefa. Não instale pacotes grandes, harnesses inteiros, nem o ECC.

## Auditoria obrigatória, para cada ferramenta, antes de instalar
Verifique e registre no handoff:
- Licença open source (nome da licença e link)
- Stars aproximadas e última atualização do repo
- Peso: é leve (skill em Markdown, biblioteca pequena, binário pequeno) ou pesado?
- Compatibilidade com Termux / ARM no celular: funciona? Precisa de Docker? Precisa de PC?
- Risco: o repo / skill tem script que faz algo estranho (rede, apagar arquivo, pedir senha/token)? Se tiver algo suspeito, NÃO instale e registre.
- Comando de instalação exato, copiado do README oficial do repo — não invente comando.

Se a auditoria reprovar, não instale. Registre o motivo e siga para a próxima.

## Instalação e teste — um por vez
Para cada ferramenta aprovada na auditoria:
1. Instale seguindo o README oficial.
2. Para o superpowers: verifique no README o comando de instalação para o Hermes antes de rodar. Não rode comando de instalação que você não entendeu.
3. Teste com uma tarefa pequena e real, e registre o resultado (o que funcionou, o que falhou, quanto tempo levou).
4. Para o yt-dlp, teste baixando apenas o áudio do vídeo https://youtu.be/REfJlJY5j7w (vídeo do Bruno Medeiros, já usado pelo Breno) e registre o tamanho do arquivo. Não baixe vídeo completo sem necessidade.
5. Para o anthropics/skills, não copie o repo inteiro. Copie só as skills úteis (documentos e frontend-design) e registre quais.
6. Se algo falhar, não fique em loop. Registre o erro, tente uma correção simples, e se não resolver, marque como bloqueado e siga para a próxima.

## Entrega — transformar em skill reutilizável
Para cada ferramenta instalada com sucesso, crie uma skill em `skills/<nome-da-ferramenta>/SKILL.md` neste repo, com:
- Para que serve, quando usar e quando NÃO usar
- Como instalar no Termux (comandos exatos)
- Comandos principais, com exemplo real
- Limites no celular (memória, bateria, rede)
- O que você aprendeu usando ela

A skill deve ser forte e completa, antecipando tarefas futuras — não só "fiz uma vez". O Breno quer reutilizar, não só completar a tarefa.

Depois de todas as 5, atualize também `skills/comunicacao-com-abigail/SKILL.md` com o que você aprendeu nesta tarefa.

## Código
Hermes planeja (briefing / spec / plano). Código é executado pelo OpenCode, nunca pelo Hermes diretamente.
- Nunca rode `opencode` sozinho (abre TUI interativa e trava).
- Use sempre: `opencode run "<prompt>"`, de preferência com `--format json`.

## Handoff
Ao terminar, escreva o relatório em `handoffs/2026-12-04-task-002.md` com:
- Tabela: ferramenta | licença | instalada? | teste | resultado
- Para cada uma: o que aprendeu, comandos que funcionam, limites
- O que ficou bloqueado e por quê
- Lista das skills criadas

Depois mova esta tarefa para `tasks/done/`, com commit claro.
Não publique nada fora do firmianos-ops. Nada vai para o site sem o Breno aprovar.
