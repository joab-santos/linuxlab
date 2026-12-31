#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "erros.txt com o total de 404" test "$(resposta erros.txt)" = "$(awk '$8==404' acessos.log | wc -l)"
hint  "erros.txt está com [$(resposta erros.txt)] — tem que ser só o número; o status é o campo 8"
finish
