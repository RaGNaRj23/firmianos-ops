#!/data/data/com.termux/files/usr/bin/bash
# hermes-stop-watch.sh — botão do Widget "Parar loop"
# Para com segurança: cria STOP-WATCH, o loop vê na próxima volta e sai sozinho.
REPO="$HOME/firmianos-ops"
touch "$REPO/STOP-WATCH"
pkill -f watch-loop.sh 2>/dev/null || true
# O arquivo STOP-WATCH era só para o loop sair sozinho.
# Como já matamos o processo, removemos o arquivo para não travar a próxima ligada.
rm -f "$REPO/STOP-WATCH"
echo "Loop parado."
termux-toast "Loop do Hermes parado." 2>/dev/null || true
