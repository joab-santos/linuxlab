#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D"
awk 'BEGIN{
  srand(42);
  split("10.0.0.1 10.0.0.2 10.0.0.3 10.0.0.4 192.168.1.9", ip, " ");
  split("200 200 200 200 301 404 404 500", st, " ");
  split("/ /login /api/v1/users /static/logo.png /admin", pa, " ");
  for(i=0;i<500;i++){
    printf "%s - - [%02d/Jan/2026:%02d:%02d:%02d] \"GET %s HTTP/1.1\" %s %d\n",
      ip[int(rand()*5)+1], int(rand()*28)+1, int(rand()*24), int(rand()*60),
      int(rand()*60), pa[int(rand()*5)+1], st[int(rand()*8)+1], int(rand()*5000)+200;
  }}' > "$D/acessos.log"
