#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

esperado=$(awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print $2}')
check "top-ips.txt com os 3 IPs, em ordem" test "$(limpo top-ips.txt)" = "$esperado"
hint  "top-ips.txt tem $(linhas top-ips.txt) linha(s) e precisa de 3, só o IP em cada uma, do maior para o menor"
finish
