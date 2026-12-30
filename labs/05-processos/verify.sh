#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
pid_sleep=$(tr -d '[:space:]' < "$D/pid-sleep.txt" 2>/dev/null)
p7777=$(pgrep -f 'sleep 7777' | head -1)
topmem=$(ps -eo comm= --sort=-rss | head -1)

check    "pid-travado.txt existe"   test -s "$D/pid-travado.txt"
check    "travado.sh não está mais rodando" bash -c '! pgrep -f travado.sh >/dev/null'
hint     "pkill -f travado.sh   (ou kill <PID>)"
check    "sleep 4242 está rodando" bash -c "pgrep -f 'sleep 4242' >/dev/null"
hint     "nohup sleep 4242 >/dev/null 2>&1 & disown"
check_eq "pid-sleep.txt bate com o PID real" \
         "$pid_sleep" "$(pgrep -f 'sleep 4242' | head -1)"
check    "sleep 7777 está PARADO (estado T)" \
         bash -c "[ -n '$p7777' ] && [[ \$(ps -o stat= -p $p7777) == T* ]]"
hint     "kill -STOP \$(pgrep -f 'sleep 7777')"
check_eq "top-mem.txt" "$(tr -d '[:space:]' < "$D/top-mem.txt" 2>/dev/null)" "$topmem"
hint     "ps -eo comm,rss --sort=-rss | head"
finish
