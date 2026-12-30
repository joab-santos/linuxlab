#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
pid_sleep=$(tr -d '[:space:]' 2>/dev/null < "$D/pid-sleep.txt")
p7777=$(pgrep -f 'sleep 7777' | head -1)
resp=$(tr -d "[:space:]" 2>/dev/null < "$D/top-mem.txt")

check    "pid-travado.txt existe"   test -s "$D/pid-travado.txt"
# o bash só trata o TERM quando o `sleep 5` da vez acaba: dá uns segundos
for _ in $(seq 14); do pgrep -f "[t]ravado.sh" >/dev/null || break; sleep 0.5; done
check    "travado.sh não está mais rodando" bash -c '! pgrep -f "[t]ravado.sh" >/dev/null'
hint     "pkill -f travado.sh   (ou kill <PID>)"
check    "sleep 4242 está rodando" bash -c 'pgrep -f "sleep [4]242" >/dev/null'
hint     "nohup sleep 4242 >/dev/null 2>&1 & disown"
real4242=$(pgrep -f "sleep [4]242" | head -1)
check_eq "pid-sleep.txt bate com o PID real" \
         "${pid_sleep:-<vazio>}" "${real4242:-<nenhum sleep 4242 rodando>}"
check    "sleep 7777 está PARADO (estado T)" \
         bash -c "[ -n '$p7777' ] && [[ \$(ps -o stat= -p $p7777) == T* ]]"
hint     "kill -STOP \$(pgrep -f 'sleep 7777')"
# o ranking muda a cada instante: aceita qualquer um do top 3 por RSS
check    "top-mem.txt" \
         bash -c '[ -n "$1" ] && ps -eo comm= --sort=-rss | head -3 | tr -d "[:blank:]" | grep -qxF -- "$1"' _ "$resp"
hint     "ps -eo comm,rss --sort=-rss | head"
check_desafio
finish
