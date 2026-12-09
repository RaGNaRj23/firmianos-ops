#!/data/data/com.termux/files/usr/bin/bash
# hermes-um-comando.sh — abre o Hermes de uma vez só, com UM comando.
# Uso (no Termux, fora do Ubuntu):
#   cd ~/firmianos-ops && git pull && bash termux/hermes-um-comando.sh
# O que ele faz, na ordem:
#   1. Segura o wake lock (o Android não mata o Termux em segundo plano).
#   2. Sobe o gateway em segundo plano, com log em ~/hermes-gateway.log.
#      Se já estiver rodando, reaproveita e não abre outro.
#   3. Espera o gateway ficar PRONTO (não só vivo: ele leva ~1 min
#      inicializando); se ele morrer, mostra o fim do log e para.
#   4. Entra no Ubuntu (proot), ativa o venv e abre o cliente `hermes` em
#      primeiro plano — é aqui que o Breno conversa com o Hermes.
# Se falhar: mande o fim do log (tail -40 ~/hermes-gateway.log) para a Abigail.
# Nada aqui tem senha, token ou chave. Nada publica nada sozinho.

set -u
LOG="$HOME/hermes-gateway.log"

echo "== Hermes: subindo tudo com um comando =="

termux-wake-lock 2>/dev/null || echo "Aviso: termux-wake-lock não rodou (Termux:API?). Continuando..."

# Dentro do Ubuntu (proot) ou no Termux? Dentro do proot o usuário é root
# e o proot-distro não roda aninhado — então o cliente abre direto aqui.
DENTRO_PROOT=0
if [ "$(id -u)" -eq 0 ]; then DENTRO_PROOT=1; fi
if grep -qi proot /proc/self/mountinfo 2>/dev/null; then DENTRO_PROOT=1; fi
if [ "$DENTRO_PROOT" -eq 1 ]; then
  echo "Você está dentro do Ubuntu (proot). Gateway e cliente vão rodar aqui mesmo."
  echo "Da próxima vez rode no Termux (fora do Ubuntu), assim o gateway sobrevive mesmo depois que você sair do Ubuntu."
fi

# 1. Gateway já rodando?
if pgrep -f "hermes gateway" >/dev/null 2>&1; then
  echo "Gateway já está rodando (PID $(pgrep -f 'hermes gateway' | head -n 1)). Indo direto pro cliente..."
else
  echo "Subindo o gateway em segundo plano (log: $LOG)..."
  : > "$LOG"
  nohup hermes gateway >> "$LOG" 2>&1 &
  GW_PID=$!
  echo "Gateway iniciado (PID $GW_PID). Esperando ele ficar pronto (leva ~1 min)..."
  # O gateway leva ~1 min inicializando (o log mostrou linhas até ~80 s
  # depois da subida). Só estar vivo não basta: espera pelo menos 60 s
  # E o log quieto por 20 s seguidos, no máximo ~2,5 min. Se morrer no
  # meio, mostra o log e para.
  ULTIMO_TAMANHO=$(stat -c %s "$LOG" 2>/dev/null || echo 0)
  QUIETO=0
  PRONTO=0
  for i in $(seq 1 30); do
    sleep 5
    if ! kill -0 "$GW_PID" 2>/dev/null; then
      echo "O gateway morreu durante a subida. Fim do log:"
      echo "---"
      tail -n 40 "$LOG"
      echo "---"
      echo "Mande esse log para a Abigail."
      exit 1
    fi
    TAMANHO=$(stat -c %s "$LOG" 2>/dev/null || echo 0)
    if [ "$TAMANHO" = "$ULTIMO_TAMANHO" ]; then
      QUIETO=$((QUIETO + 5))
    else
      QUIETO=0
      ULTIMO_TAMANHO=$TAMANHO
    fi
    if [ "$i" -ge 12 ] && [ "$QUIETO" -ge 20 ]; then
      PRONTO=1
      echo "Gateway pronto (PID $GW_PID). Seguindo..."
      break
    fi
  done
  if [ "$PRONTO" -eq 0 ]; then
    echo "Gateway ainda inicializando após ~2,5 min; seguindo mesmo assim..."
  fi
fi

if [ "$DENTRO_PROOT" -eq 1 ]; then
  echo "Abrindo o cliente aqui dentro do Ubuntu..."
  cd ~/hermes-agent || exit 1
  if [ -f venv/bin/activate ]; then source venv/bin/activate; else echo "venv não encontrado, rodando hermes direto..."; fi
  exec hermes
else
  echo "Abrindo o cliente no Ubuntu..."
  exec proot-distro login ubuntu -- bash -lc 'cd ~/hermes-agent || exit 1; if [ -f venv/bin/activate ]; then source venv/bin/activate; else echo "venv não encontrado, rodando hermes direto..."; fi; exec hermes'
fi
