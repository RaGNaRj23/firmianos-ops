#!/bin/bash
# hermes-watch.sh — roda no celular do Breno (Termux / Ubuntu proot)
# A cada execução: atualiza o repo, procura tarefa nova na inbox e avisa.
# COMO USAR (no Termux, dentro da pasta do repo clonado):
#   1. chmod +x hermes-watch.sh
#   2. Rodar manualmente primeiro: ./hermes-watch.sh
#   3. Agendar: no Termux, o cron puro nem sempre sobrevive ao Android.
#      Opções, em ordem de confiabilidade:
#      a) Termux:Boot + um loop com sleep (ver LOOP abaixo)
#      b) termux-job-scheduler --job-id 1 --period-ms 900000 --script ./hermes-watch.sh
#      c) cronie (pkg install cronie) + crond — funciona, mas o Android pode matar
#
# SETUP REAL DO BRENO (confirmado por ele em 2026-12-03, áudio):
# - Termux -> proot-distro login ubuntu -> cd hermes-agent -> source venv/bin/activate
# - Gateway dá problema se aberto sozinho: abrir 2 abas.
#   Aba 1: hermes gateway (esperar subir)
#   Aba 2: proot-distro login ubuntu, depois: hermes
# - Manter vivo: termux-wake-lock (no Termux, antes de entrar no Ubuntu)
# - Cérebro: NVIDIA Nemotron 3 Ultra 550B-A55B via chave NVIDIA
#   (550B total, 55B ativos por token, feito para agentes longos)
# - Hermes NÃO é autônomo sozinho: precisa ser chamado, ou de cron
#   rodando de tempos em tempos para simular autonomia.
# ADAPTAR: trocar HERMES_CMD pelo comando real que dispara o Hermes Agent
# no celular do Breno (ex: o binário / comando que ele já usa hoje).
# Enquanto isso não estiver preenchido, o script só LISTA a tarefa nova
# e NÃO executa nada sozinho — segurança primeiro.

set -e
REPO_DIR="$HOME/firmianos-ops"
HERMES_CMD=""   # <-- preencher com o comando real do Hermes, ex: hermes run

cd "$REPO_DIR"
git pull --ff-only

# heartbeat: prova que o Hermes está vivo
echo "Hermes — última verificação: $(date '+%Y-%m-%d %H:%M %Z')" > heartbeat.md
git add heartbeat.md
git commit -m "heartbeat: Hermes verificou o repo" || true
git push || true

TASK=$(ls tasks/inbox/*.md 2>/dev/null | head -n 1 || true)
if [ -z "$TASK" ]; then
  echo "Nenhuma tarefa nova na inbox."
  exit 0
fi

echo "Tarefa nova encontrada: $TASK"
cat "$TASK"

if [ -z "$HERMES_CMD" ]; then
  echo "HERMES_CMD vazio — tarefa NÃO executada automaticamente."
  echo "Preencha HERMES_CMD neste script ou rode o Hermes manualmente com o briefing acima."
  exit 0
fi

# Move pra doing, executa, e o Hermes mesmo deve mover pra done/ + escrever o handoff
BASENAME=$(basename "$TASK")
git mv "$TASK" "tasks/doing/$BASENAME"
git commit -m "TASK: Hermes pegou $BASENAME" && git push
$HERMES_CMD --task "tasks/doing/$BASENAME"
