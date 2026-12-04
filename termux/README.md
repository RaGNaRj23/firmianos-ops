# Termux — Widget, Boot e loop do Hermes

Pacote criado pela Abigail, sem Shizuku. Shizuku fica fora, só como carta na manga do Breno, se for muito necessário um dia.

## O que cada coisa faz

| Arquivo | Onde vai no celular | O que faz |
|---|---|---|
| `boot/01-hermes-boot.sh` | `~/.termux/boot/` | Quando o celular liga: segura o wake lock, espera a rede, e liga o loop de vigilância em segundo plano. |
| `watch-loop.sh` | `~/firmianos-ops/termux/` | Loop a cada 15 min: `git pull`, olha a inbox, atualiza o heartbeat, avisa por notificação se tem tarefa nova. Não coda nada sozinho. |
| `shortcuts/back-to-work.sh` | `~/.shortcuts/` | Botão do Widget “Volta a trabalhar”. Reacende o wake lock, liga o loop, faz `git pull`, anota há quanto tempo o Hermes não commita, e deixa um pedido de análise de correção em `shared/back-to-work.md` para o Hermes ler na próxima vez. |
| `shortcuts/hermes-status.sh` | `~/.shortcuts/` | Botão “Status”: mostra última vez que o Hermes commitou, se tem tarefa em doing/inbox, e se o loop está rodando. |
| `shortcuts/hermes-start-watch.sh` | `~/.shortcuts/` | Botão “Ligar loop”: liga o loop de vigilância sem precisar reiniciar o celular. |
| `shortcuts/hermes-stop-watch.sh` | `~/.shortcuts/` | Botão “Parar loop”: para o loop com segurança (cria um arquivo de parada que o loop respeita). |

## Instalação — passo a passo para o Breno

No Termux, dentro do Ubuntu não, no Termux mesmo:

```sh
cd ~/firmianos-ops
git pull
mkdir -p ~/.shortcuts ~/.shortcuts/tasks ~/.termux/boot
cp termux/shortcuts/* ~/.shortcuts/
cp termux/boot/* ~/.termux/boot/
chmod 700 ~/.shortcuts ~/.termux/boot
chmod +x ~/.shortcuts/* ~/.termux/boot/* ~/firmianos-ops/termux/watch-loop.sh
```

Depois, na tela inicial do Android:
1. Segure a tela inicial > Widgets > Termux:Widget
2. Arraste um widget para a tela e escolha o script, por exemplo `back-to-work`
3. Repita para `hermes-status` e `hermes-start-watch`

Abrir o app Termux:Boot uma vez, para o Android registrar. Depois reiniciar o celular uma vez para testar o boot.

## Como aposentar o botão “Volta a trabalhar”

1. Cada vez que o Breno aperta o botão, o Hermes lê `shared/back-to-work.md` e escreve na skill dele o motivo da parada e o que faria diferente.
2. A Abigail lê os handoffs e conta quantas vezes o botão foi necessário por semana.
3. Quando ficar 2 semanas sem precisar do botão, a gente tira o widget da tela inicial. O loop e o boot continuam, o botão vira só um atalho guardado em `~/.shortcuts/`.
4. O espaço livre no widget vira lugar para outras automações de 1 clique, por exemplo: “Nova tarefa pro Hermes”, “Status do site”, “Deploy do site” — cada uma é um script novo em `~/.shortcuts/`, criado do mesmo jeito.

## Regras de segurança

- Nenhum script aqui tem senha, token ou chave.
- Nenhum script publica nada sozinho. Publicar continua sendo decisão do Breno, com revisão da Abigail.
- O loop só lê o repo e avisa. Quem executa tarefa é o Hermes, quando o Breno chama ele, ou quando o loop avisa que tem tarefa nova.
- Shizuku não é usado por nenhum script aqui.
