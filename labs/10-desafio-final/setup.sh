#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D/relatorio-tool"
awk 'BEGIN{
  srand(7);
  split("172.16.0.1 172.16.0.2 172.16.0.3 172.16.0.4", ip, " ");
  split("200 200 200 404 404 500", st, " ");
  split("/ /login /api /admin", pa, " ");
  for(i=0;i<400;i++){
    printf "%s - - [%02d/Feb/2026:%02d:%02d:%02d] \"GET %s HTTP/1.1\" %s %d\n",
      ip[int(rand()*4)+1], int(rand()*28)+1, int(rand()*24), int(rand()*60),
      int(rand()*60), pa[int(rand()*4)+1], st[int(rand()*6)+1], int(rand()*3000)+100;
  }}' > "$D/acessos.log"
