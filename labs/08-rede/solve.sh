#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
nohup python3 -m http.server 8080 --directory site >/dev/null 2>&1 &
for _ in $(seq 20); do curl -sf -o /dev/null http://localhost:8080/ && break; sleep 0.25; done
ss -ltnp > portas.txt
curl -s http://localhost:8080/index.html -o baixado.html
curl -sI http://localhost:8080/ > cabecalhos.txt
hostname -I | awk '{print $1}' > meu-ip.txt
curl -s -o /dev/null -w '%{http_code}' http://localhost:8080/nao-existe > status-404.txt
