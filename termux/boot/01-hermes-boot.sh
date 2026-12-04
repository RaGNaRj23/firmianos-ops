#!/data/data/com.termux/files/usr/bin/sh
# 01-hermes-boot.sh — vai em ~/.termux/boot/
# Roda quando o celular liga. Segura o wake lock e liga o loop do Hermes.
termux-wake-lock
sleep 20
. $PREFIX/etc/profile 2>/dev/null || true
nohup bash "$HOME/firmianos-ops/termux/watch-loop.sh" > "$HOME/firmianos-ops/watch.log" 2>&1 &
