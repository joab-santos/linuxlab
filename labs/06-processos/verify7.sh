#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# o ranking muda a cada instante: aceita qualquer um do top 3 por RSS
no_topo(){
  local r; r=$(resposta top-mem.txt)
  [ -n "$r" ] && ps -eo comm= --sort=-rss | head -3 | tr -d '[:blank:]' | grep -qxF -- "$r"
}
check "top-mem.txt com o processo que mais usa memória" no_topo
hint  "top-mem.txt está com [$(resposta top-mem.txt)]; veja: ps -eo comm,rss --sort=-rss | head"
finish
