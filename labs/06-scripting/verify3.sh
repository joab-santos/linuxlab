#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

./backup.sh /nao/existe >/dev/null 2>&1; rc=$?
check_eq "diretório inexistente: código de saída" "$rc" "3"
hint     "teste com [ ! -d \"\$dir\" ] e saia com exit 3"
finish
