#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
ip=$(hostname -I | awk '{print $1}')

check "porta 8080 está escutando" bash -c "ss -ltn 2>/dev/null | grep -q ':8080'"
hint  "nohup python3 -m http.server 8080 --directory site >/dev/null 2>&1 &"
check "portas.txt menciona 8080"  bash -c "grep -q ':8080' '$D/portas.txt'"
check "baixado.html existe"       test -s "$D/baixado.html"
check "baixado.html idêntico ao original" cmp -s "$D/site/index.html" "$D/baixado.html"
hint  "curl -s http://localhost:8080/index.html -o baixado.html"
check "cabecalhos.txt contém 200" bash -c "grep -qE '200( OK)?' '$D/cabecalhos.txt'"
hint  "curl -sI http://localhost:8080/ > cabecalhos.txt"
check_eq "meu-ip.txt com o IP do container" "$(tr -d '[:space:]' 2>/dev/null < "$D/meu-ip.txt")" "$ip"
check_desafio
finish
