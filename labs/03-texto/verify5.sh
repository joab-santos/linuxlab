#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

esperado=$(awk '{b[$1]+=$9} END{m=0; for(i in b) if(b[i]>m){m=b[i];k=i} print k}' acessos.log)
check "maior-consumidor.txt" test "$(resposta maior-consumidor.txt)" = "$esperado"
hint  "está com [$(resposta maior-consumidor.txt)]; some o campo 9 por IP com awk, ordene e grave só o IP"
finish
