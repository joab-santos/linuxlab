#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
pgrep -f travado.sh | head -1 > pid-travado.txt
pkill -f travado.sh
setsid nohup sleep 4242 >/dev/null 2>&1 </dev/null &
sleep 0.5
pgrep -f 'sleep 4242' | head -1 > pid-sleep.txt
kill -STOP "$(pgrep -f 'sleep 7777' | head -1)"
ps -eo comm= --sort=-rss | head -1 | tr -d '[:space:]' > top-mem.txt
setsid nohup nice -n 19 sleep 9999 >/dev/null 2>&1 </dev/null &
sleep 0.5
pgrep -f 'sleep 9999' | head -1 > desafio.txt
