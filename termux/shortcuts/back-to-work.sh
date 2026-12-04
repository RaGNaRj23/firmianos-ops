#!/data/data/com.termux/files/usr/bin/bash
# back-to-work.sh — botão do Widget "Volta a trabalhar"
# Vai em ~/.shortcuts/ — abre uma janela do Termux e mostra o resultado.
# 1. Reacende o wake lock. 2. Liga o loop. 3. git pull.
# 4. Anota há quanto tempo o Hermes não commita.
# 5. Deixa um pedido de análise em shared/back-to-work.md para o Hermes ler.
set -e
termux-wake-lock

REPO="$HOME/firmianos-ops"
cd "$REPO"
git pull --ff-only || git clone https://github.com/RaGNaRj23/firmianos-ops.git "$REPO" || true
cd "$REPO"

# Liga o loop se não estiver rodando
if ! pgrep -f watch-loop.sh >/dev/null 2>&1; then
  nohup bash "$REPO/termux/watch-loop.sh" > "$REPO/watch.log" 2>&1 &
  echo "Loop ligado."
else
  echo "Loop já estava rodando."
fi

LAST_COMMIT=$(git log -1 --format='%ci %s' 2>/dev/null || echo "sem commits")
INBOX=$(ls tasks/inbox/*.md 2>/dev/null | wc -l)
DOING=$(ls tasks/doing/*.md 2>/dev/null | wc -l)

cat > shared/back-to-work.md <<EOF
# Volta a trabalhar — pedido do Breno
- Data/hora do botão: $(date '+%Y-%m-%d %H:%M %Z')
- Último commit no repo: $LAST_COMMIT
- Tarefas na inbox: $INBOX
- Tarefas em doing: $DOING
- Pedido: Hermes, analise por que você parou de commitar, corrija o que travou,
  execute a tarefa que estiver em doing/inbox, e registre o motivo e a correção
  na sua skill em skills/comunicacao-com-abigail/SKILL.md.
  Não invente tarefa nova. Só a que já está no repo.
EOF

git add shared/back-to-work.md
git commit -m "back-to-work: Breno pediu para o Hermes voltar" || true
git push || true

termux-notification --title "Hermes: volta a trabalhar" --content "Loop ligado. Pedido de análise deixado em shared/back-to-work.md. Último commit: $LAST_COMMIT" 2>/dev/null || true
termux-toast "Hermes acordado. Pedido deixado no repo." 2>/dev/null || true
echo "Pronto. Último commit: $LAST_COMMIT"
