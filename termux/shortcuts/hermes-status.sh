#!/data/data/com.termux/files/usr/bin/bash
# hermes-status.sh — botão do Widget "Status"
# Vai em ~/.shortcuts/ — mostra o estado, não muda nada.
REPO="$HOME/firmianos-ops"
cd "$REPO" 2>/dev/null || { echo "Repo firmianos-ops não encontrado em $REPO"; exit 1; }
git pull --ff-only 2>/dev/null || true
echo "Último commit:"
git log -1 --format='%ci %s' 2>/dev/null || echo "sem commits"
echo ""
echo "Inbox: $(ls tasks/inbox/*.md 2>/dev/null | wc -l) tarefa(s)"
echo "Doing: $(ls tasks/doing/*.md 2>/dev/null | wc -l) tarefa(s)"
echo "Done: $(ls tasks/done/*.md 2>/dev/null | wc -l) tarefa(s)"
echo ""
if pgrep -f watch-loop.sh >/dev/null 2>&1; then echo "Loop: RODANDO"; else echo "Loop: PARADO — use o botão hermes-start-watch"; fi
cat heartbeat.md 2>/dev/null || true
