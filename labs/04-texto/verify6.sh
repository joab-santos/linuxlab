#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

esperado=$(echo status,quantidade; awk '{print $8}' acessos.log | sort | uniq -c | awk '{print $2","$1}')
check "resumo.csv com a contagem de cada status" test "$(cat resumo.csv 2>/dev/null)" = "$esperado"
hint  "a 1ª linha está [$(head -1 resumo.csv 2>/dev/null)] e deve ser o cabeçalho; depois, status,quantidade em ordem de status"
finish
