#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print $2}' > top-ips.txt
awk '$8==404' acessos.log | wc -l > erros.txt
awk '{print $6}' acessos.log | sort -u > paths-unicos.txt
awk '{b[$1]+=$9} END{m=0; for(i in b) if(b[i]>m){m=b[i];k=i} print k}' acessos.log > maior-consumidor.txt
{ echo status,quantidade
  awk '{print $8}' acessos.log | sort | uniq -c | awk '{print $2","$1}'
} > resumo.csv
