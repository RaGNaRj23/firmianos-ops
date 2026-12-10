#!/data/data/com.termux/files/usr/bin/bash
# watch-loop.sh — loop de vigilância do Hermes (15 min)
# Roda em segundo plano, a partir do Termux (não dentro do Ubuntu).
# Só lê o repo e avisa. Não executa tarefa, não coda, não publica.
# Parar: toque no widget "hermes-stop-watch" ou crie ~/firmianos-ops/STOP-WATCH
# Log: ~/firmianos-ops/watch.log

REPO="$HOME/firmianos-ops"
LOG="$REPO/watch.log"

termux-wake-lock 2>/dev/null || true

while true; do
  if [ -f "$REPO/STOP-WATCH" ]; then
    echo "$(date '+%Y-%m-%d %H:%M') loop parado por STOP-WATCH" >> "$LOG"
    rm -f "$REPO/STOP-WATCH"
    break
  fi

  cd "$REPO" 2>/dev/null || { sleep 900; continue; }
  git pull --ff-only >> "$LOG" 2>&1 || true

  echo "Hermes — última verificação: $(date '+%Y-%m-%d %H:%M %Z')" > heartbeat.md
  # Heartbeat só é commitado 1x por hora, para não poluir o histórico com 1 commit a cada 15 min.
  LAST_HB=$(git log -1 --format=%ct -- heartbeat.md 2>/dev/null || echo 0)
  NOW=$(date +%s)
  if [ $((NOW - LAST_HB)) -gt 3600 ]; then
    git add heartbeat.md 2>/dev/null || true
    git commit -m "heartbeat: loop verificou o repo" >> "$LOG" 2>&1 || true
    git push >> "$LOG" 2>&1 || true
  fi

  INBOX_COUNT=$(ls tasks/inbox/*.md 2>/dev/null | grep -v TASK-000 | wc -l)
  if [ "$INBOX_COUNT" -gt 0 ]; then
    termux-notification --title "Hermes: tarefa nova" --content "Tem $INBOX_COUNT tarefa(s) na inbox do firmianos-ops. Abra o Hermes para executar." 2>/dev/null || true
  fi

  sleep 900
done
