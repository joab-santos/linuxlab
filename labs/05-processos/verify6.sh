#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

parado(){
  local p; p=$(pgrep -f 'sleep [7]777' | head -1)
  [ -n "$p" ] && [[ $(ps -o stat= -p "$p") == T* ]]
}
check "sleep 7777 está PARADO (estado T)" parado
hint  "kill -STOP \"\$(pgrep -f 'sleep 7777')\"   (se você o matou: labctl resetar)"
finish
