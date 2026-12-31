#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

real=$(pgrep -f 'sleep [4]242' | head -1)
bate(){ [ -n "$real" ] && [ "$(resposta pid-sleep.txt)" = "$real" ]; }
check "pid-sleep.txt bate com o PID real" bate
hint  "pid-sleep.txt está com [$(resposta pid-sleep.txt)]; confira com: pgrep -af 'sleep 4242'"
finish
