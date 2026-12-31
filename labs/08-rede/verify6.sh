#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "status-404.txt com o código HTTP" test "$(resposta status-404.txt)" = 404
hint  "status-404.txt está com [$(resposta status-404.txt)]; peça uma página que não existe e grave só os três dígitos"
finish
