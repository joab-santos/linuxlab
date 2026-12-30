#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"

check "cowsay instalado" \
      bash -c 'command -v cowsay >/dev/null || [ -x /usr/games/cowsay ]'
hint  "sudo apt-get update && sudo apt-get install -y cowsay  (ele cai em /usr/games)"
check "coleta.sh é executável"      test -x "$D/coleta.sh"
check "crontab tem entrada de 1 em 1 minuto para coleta.sh" \
      bash -c "crontab -l 2>/dev/null | grep -v '^#' | grep 'coleta.sh' | grep -qE '^\*(/1)? '"
hint  "crontab -l deve mostrar:  * * * * * /home/learner/workspace/lab07/coleta.sh"
check "cron está rodando"           pgrep -x cron
hint  "sudo service cron start"
check "metricas.log tem ao menos 1 linha" bash -c "[ \"\$(wc -l < '$D/metricas.log' 2>/dev/null)\" -ge 1 ]"
check "formato da última linha (data ISO + carga=)" \
      bash -c "tail -1 '$D/metricas.log' 2>/dev/null | grep -qE '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9:+-]+ carga=[0-9.]+$'"
hint  "echo \"\$(date -Is) carga=\$(cut -d' ' -f1 /proc/loadavg)\" >> metricas.log"
check_desafio
finish
