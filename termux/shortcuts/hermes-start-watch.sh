#!/data/data/com.termux/files/usr/bin/bash
# hermes-start-watch.sh — botão do Widget "Ligar loop"
termux-wake-lock
REPO="$HOME/firmianos-ops"
if pgrep -f watch-loop.sh >/dev/null 2>&1; then
  echo "Loop já estava rodando."
  exit 0
fi
nohup bash "$REPO/termux/watch-loop.sh" > "$REPO/watch.log" 2>&1 &
echo "Loop ligado. Verificação a cada 15 minutos."
termux-toast "Loop do Hermes ligado." 2>/dev/null || true
