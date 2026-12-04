# Abigail + Hermes — Protocolo de trabalho conjunto

## Ideia central
Não existe ligação direta entre a Abigail (Muse, na nuvem) e o Hermes (no celular do Breno, Termux / Ubuntu proot).
O canal de comunicação é um repositório GitHub compartilhado — o `firmianos-ops`.
Os dois já têm acesso ao GitHub do Breno (RaGNaRj23): Abigail por OAuth, Hermes por token.
O Git vira quadro de tarefas, caixa de entrada e registro: tudo versionado, sem sobrescrever o trabalho do outro.

## Hierarquia (decidida pelo Breno, 2026-12-03)
1. **Breno — superior de todos.** Usuário e chefe final. Nada vai pro ar sem ele ver, até ele dizer o contrário.
2. **Abigail — braço direito.** Tem mais voz e mais poder que o Hermes. Orquestra, decide a tarefa, escreve o briefing, acompanha e entende todos os passos do Hermes, revisa o resultado, publica / faz deploy, fala com o Breno.
3. **Hermes — braço esquerdo, abaixo da Abigail.** Executor. Pega UMA tarefa por vez da inbox, executa no celular, devolve o resultado com commit + relatório. Responde ao Breno, mas está abaixo da Abigail na hierarquia — na prática, ele é também um assistente pessoal da Abigail.
- Futuro: o cérebro do Hermes pode ser trocado por um modelo melhor, possivelmente rodando local num sistema que aguente um modelo de ponta, para dividir tarefas com mais confiança. Isso é plano futuro, não é o setup atual (Nemotron 3 Ultra 550B-A55B via NVIDIA).

## Pastas
- `tasks/inbox/` — tarefas novas, uma por arquivo. Só a Abigail cria aqui.
- `tasks/doing/` — tarefa que o Hermes pegou. Ele move o arquivo pra cá ao começar.
- `tasks/done/` — tarefa concluída, com link pro commit / PR e pro relatório em `handoffs/`.
- `tasks/blocked/` — tarefa travada, com o motivo no arquivo.
- `handoffs/` — relatório de cada entrega: o que foi feito, arquivos alterados, como testar, o que ficou pendente.
- `shared/` — arquivos que os dois precisam ler (briefings, listas, referências).
- `heartbeat.md` — cada agente atualiza com data/hora da última vez que olhou o repo. Se passar de 24h sem update, está parado.

## Formato de uma tarefa — `tasks/inbox/TASK-001-nome-curto.md`
```md
# TASK-001 — nome curto
- Responsável: Hermes
- Criada por: Abigail — 2026-12-03
- Prazo: (data ou "sem pressa")
- Repo alvo: RaGNaRj23/firmianos-ai (ou outro)
- Objetivo: (uma frase, o que precisa existir no final)
- Entradas: (links / arquivos em shared/)
- Passos: (1, 2, 3 — o mínimo necessário, sem microgerenciar)
- Resultado esperado: (arquivos, onde, como saber que está pronto)
- Não fazer: (limites claros — ex: não publicar, não apagar nada)
- Critério de pronto: (teste / build / revisão)
```

## Skill fixa do Hermes — caminho que nunca muda
- Caminho fixo: `skills/comunicacao-com-abigail/SKILL.md` (dentro deste repo).
- Nome e caminho nunca mudam. Não criar outra skill com outro nome, não mover, não duplicar.
- A skill é o aprendizado do Hermes sobre como trabalhar com a Abigail: como ler a inbox, como mover tarefas, como escrever handoff, como commitar, o que nunca fazer.
- A skill NÃO vai em `tasks/`, `handoffs/` ou `shared/`. Ela fica só nesse caminho, para nunca interferir no contexto de comunicação entre os dois.
- Regra: ao terminar uma tarefa com sucesso, o Hermes atualiza essa skill com o que aprendeu — o que funcionou, o que travou, o que faria diferente. Depois commita a skill junto com a entrega.
- Antes de começar qualquer tarefa nova, o Hermes lê primeiro essa skill, depois o PROTOCOL.md, depois a tarefa.

## Código — usar o OpenCode, não codar direto
- OpenCode já está instalado no Termux do Breno, em `~`, e abre com o comando `opencode`.
- Regra decidida pelo Breno: para tarefas de código, o Hermes usa o OpenCode em vez de codar ele mesmo.
- Hermes planeja (briefing, spec, plano) e delega a execução de código ao OpenCode.
- **Importante:** o Hermes NUNCA roda `opencode` sozinho (sem argumento), porque isso abre a TUI interativa e trava o terminal.
- Usar o modo não-interativo: `opencode run "<prompt>"`, de preferência com `--format json` para ler o resultado.
- Exemplo: `opencode run "Corrija os erros de TypeScript em src/utils.ts"`
- O Hermes deve registrar na skill como o OpenCode está configurado aí (qual modelo/provider ele usa) na primeira vez que usar.

## Regras anti-conflito
1. Um agente por vez em cada arquivo. Hermes nunca edita um arquivo que a Abigail está editando, e vice-versa.
2. `git pull` antes de começar, `git push` ao terminar cada tarefa.
3. Commit pequeno e com mensagem clara: `TASK-001: <o que mudou>`.
4. Nunca commitar token, senha ou chave. Se precisar de credencial, parar e avisar o Breno.
5. Se algo travar por mais de 1 tentativa, mover pra `tasks/blocked/` e escrever o motivo — não ficar em loop.
6. Hermes só executa o que está em `tasks/inbox/`. Nada de inventar tarefa sozinho.

## Termux — Widget, Boot e loop (sem Shizuku)
- Shizuku fica FORA. É carta na manga do Breno, só se for muito necessário um dia.
- Pacote em `termux/`: README, `watch-loop.sh`, `boot/01-hermes-boot.sh`, `shortcuts/back-to-work.sh`, `shortcuts/hermes-status.sh`, `shortcuts/hermes-start-watch.sh`, `shortcuts/hermes-stop-watch.sh`.
- Termux:API é usado para wake lock, notificação e toast. Termux:Boot liga o loop quando o celular liga. Termux:Widget dá os botões de 1 clique na tela inicial. Termux:X11 não é usado pelo Hermes.
- Botão “Volta a trabalhar”: reacende o wake lock, liga o loop, faz `git pull`, anota o último commit e deixa um pedido de análise em `shared/back-to-work.md`. O Hermes lê esse arquivo, analisa por que parou, corrige, e registra o motivo na skill dele.
- Meta: aposentar o botão aos poucos. Quando ficar 2 semanas sem precisar dele, tirar o widget da tela. O espaço livre vira outras automações de 1 clique.

## Ciclo (loop)
1. Abigail cria a tarefa em `tasks/inbox/` e dá push.
2. Hermes (cron, a cada 15 min) faz `git pull`, vê tarefa nova, move pra `tasks/doing/`.
3. Hermes executa, commita no repo alvo, escreve o relatório em `handoffs/`, move a tarefa pra `tasks/done/` e dá push.
4. Abigail (cron próprio) faz pull, lê o handoff, revisa, testa e avisa o Breno.
5. Breno aprova / pede ajuste — ajuste vira uma nova tarefa.

## Limites do celular (importante)
- Android pode matar processo em segundo plano e o Termux pode dormir. O cron do Hermes não é 100% garantido.
- Por isso o `heartbeat.md` existe: se o Hermes não atualizar por horas, a Abigail avisa o Breno em vez de ficar esperando em silêncio.
- Tarefas longas devem ser quebradas em pedaços pequenos, que caibam numa sessão do Hermes.
