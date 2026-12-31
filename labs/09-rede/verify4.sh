#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "cabecalhos.txt começa com o status 200" grep -qE '^HTTP/[0-9.]+ 200' <<<"$(head -1 cabecalhos.txt 2>/dev/null)"
hint  "curl -sI http://localhost:8080/ > cabecalhos.txt"
so_cabecalhos(){ grep -qi '^content-type:' cabecalhos.txt && ! grep -q '<' cabecalhos.txt; }
check "só os cabeçalhos, sem o corpo da página" so_cabecalhos
hint  "-I pede só os cabeçalhos; -i traz a página junto"
finish
