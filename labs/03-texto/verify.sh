#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"; L="$D/acessos.log"
e_top=$(awk '{print $1}' "$L" | sort | uniq -c | sort -rn | head -3 | awk '{print $2}')
e_404=$(awk '$8==404' "$L" | wc -l)
e_pth=$(awk '{print $6}' "$L" | sort -u)
e_big=$(awk '{b[$1]+=$9} END{m=0; for(i in b) if(b[i]>m){m=b[i];k=i} print k}' "$L")
f(){ sed -e 's/[[:space:]]*$//' -e '/^$/d' "$D/$1" 2>/dev/null; }

check_eq "top-ips.txt"          "$(f top-ips.txt)"        "$e_top"
hint     "awk '{print \$1}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print \$2}'"
check_eq "erros.txt (404)"      "$(f erros.txt)"          "$e_404"
hint     "o status é o campo 8; use awk '\$8==404' | wc -l"
check_eq "paths-unicos.txt"     "$(f paths-unicos.txt)"   "$e_pth"
check_eq "maior-consumidor.txt" "$(f maior-consumidor.txt)" "$e_big"
hint     "some o campo 9 por IP com awk e ordene"
check_desafio
finish
