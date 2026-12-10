# TASK-007 — Transcrição de YouTube sem 429: testar Agent-Reach, depois PO token

- Criada por: Abigail
- Data: 2026-12-09
- Prioridade: alta
- Status: inbox

## Objetivo
Fazer o Hermes conseguir baixar transcrição/legenda de vídeo do YouTube de novo. Hoje dá HTTP 429 em toda tentativa (yt-dlp e youtube-transcript-api), no TASK-003 e nas análises de 09/12.

## Regra principal — entender antes de testar
Não faça teste cego. Leia o README, entenda para que serve e o que a ferramenta NÃO faz, e registre isso no handoff.

## O que já se sabe (não redescubra do zero)
- O 429 NÃO é o IP. O endpoint de legendas do YouTube (timedtext) exige um token PO (Proof-of-Origin) para os clientes web que o yt-dlp usa por padrão. Sem o token, a legenda dá 429 de QUALQUER IP — confirmado em 09/09/2026 por outro projeto, que reproduziu a mesma falha de 4 IPs diferentes (dois residenciais em dois países + IP residencial limpo, sem proxy). Proxy NÃO resolve isso.
- Segunda causa separada: vídeos com várias faixas de áudio/dublagem podem resolver para o balde de legenda traduzida em vez da transcrição nativa `<lang>-orig` — isso também dá 429 mesmo com token funcionando. Se um vídeo continuar falhando com o token ok, teste seleção de idioma de legenda antes de declarar bloqueio.
- O README do provedor de PO token avisa: o token NÃO garante passar em 403/bot check, só faz o tráfego parecer mais legítimo. Se depois do token gerado continuar "Sign in to confirm you're not a bot" (comum em IP de datacenter), aí precisa de cookies — registre e PARE, não compre proxy.

## Ordem de trabalho — um por vez, nesta ordem
1. **Agent-Reach (já instalado no TASK-004) — teste primeiro, não instale nada novo ainda.** Ele promete puxar transcrição completa de YouTube. Teste com o vídeo do Bruno Medeiros https://youtu.be/9bvlMO-B7iY e com https://youtu.be/Q51iPAd7j4k (os dois cuja transcrição falhou em 09/12). Se trouxer a transcrição completa e correta, o problema está resolvido: documente o comando exato, pule para a skill e termine a tarefa.
2. **Só se o Agent-Reach falhar: Brainicism/bgutil-ytdlp-pot-provider** — plugin que gera o token PO para o yt-dlp. Auditoria já feita pela Abigail (registre a sua conferência no handoff): licença GPL-3.0 (open source, uso interno ok), 936 stars, 119 forks, 33 releases, versão 2.0.2 na data desta tarefa — confira se há versão mais nova e registre a que você instalou. O guia oficial de PO Token do yt-dlp aponta para este repo.

## Auditoria obrigatória antes de instalar (passo 2)
Verifique e registre no handoff:
- Licença open source (nome e link)
- Stars aproximadas e última atualização
- Peso e compatibilidade com Termux / ARM no celular: funciona? Precisa de Docker? (Não use Docker — não existe no Termux.)
- Precisa de API key, conta paga ou login? Quanto custa o plano gratuito?
- Risco: script estranho, exfiltração, comando destrutivo, pedido de senha/token? Se tiver algo suspeito, NÃO instale e registre.
- Comando de instalação exato, copiado do README oficial — não invente comando.

Se a auditoria reprovar, não instale. Registre o motivo e pare.

## Instalação (passo 2) — modo script, não servidor
- Use a opção (b) do README, o script de geração — não o servidor HTTP. Motivo: no celular não há processo persistente para gerenciar; o script gera o token por chamada.
- Requisitos: yt-dlp `2025.05.22` ou acima (verifique a versão instalada antes: `yt-dlp --version`); Node.js >= 22 ou Deno >= 2.0.0; git.
- Atenção Termux (FAQ do próprio README, versões >= 1.2.0): o `npm ci` pode falhar no `canvas` sem `mkdir ~/.gyp && echo "{'variables':{'android_ndk_path':''}}" > ~/.gyp/include.gypi` e `pkg install libvips xorgproto`.
- Instale o plugin NO MESMO ambiente Python em que o yt-dlp roda (se o yt-dlp foi instalado via pipx: `pipx inject yt-dlp bgutil-ytdlp-pot-provider`). Se instalar em outro ambiente, o yt-dlp não vai enxergar o plugin.
- Servidor e plugin têm versões separadas e precisam combinar — registre as duas.

## Verificação (passo 2) — provar que funciona, não só listar
1. `yt-dlp -v --skip-download --simulate <url>` deve mostrar `PO Token Providers: bgutil...` E uma linha `Generating a ... PO Token for web client via bgutil...`. Só listar o provedor não prova nada.
2. Baixe de verdade as legendas dos dois vídeos de teste (9bvlMO-B7iY e Q51iPAd7j4k) e confira que o texto da transcrição veio completo.
3. Se falhar, registre o erro EXATO (cole a mensagem) e em qual etapa falhou: token não gerado, token gerado mas 429 continua, ou "Sign in to confirm you're not a bot".

## Entrega — transformar em skill reutilizável
Crie `skills/youtube-transcricao/SKILL.md` com: para que serve, quando usar e quando NÃO usar, o que é o token PO e o que ele não resolve, como instalar no Termux (modo script), comandos principais com exemplo real, como verificar que o provedor está ativo, limites no celular, e o que você aprendeu usando ela.

Depois atualize `skills/comunicacao-com-abigail/SKILL.md` com o que você aprendeu nesta tarefa.

## Código
Hermes planeja. Código é executado pelo OpenCode, nunca pelo Hermes diretamente.
- Nunca rode `opencode` sozinho (abre TUI e trava).
- Use sempre: `opencode run "<prompt>"`, de preferência com `--format json`.
- Se o OpenCode der 403 de novo (como na TASK-003), registre o erro exato, não fique em loop, e faça o passo manual documentado, como na TASK-003.

## Handoff
Ao terminar, escreva o relatório em `handoffs/2026-12-09-task-007.md` com:
- Tabela: teste | resultado (Agent-Reach nos 2 vídeos; bgutil: versão, verificação do provedor, download das legendas)
- Auditoria do bgutil, com motivo de bloqueio se houver
- Versões instaladas (yt-dlp, Node/Deno, plugin, servidor)
- O que ficou pendente e por quê (ex.: cookies, se o IP estiver marcado)

Depois mova esta tarefa para `tasks/done/`, com commit claro, git pull antes e git push depois. Não commite senha, token ou chave.
