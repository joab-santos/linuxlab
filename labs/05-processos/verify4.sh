#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "sleep 4242 está rodando" pgrep -f 'sleep [4]242'
hint  "nohup sleep 4242 >/dev/null 2>&1 &   e depois: disown"
finish
