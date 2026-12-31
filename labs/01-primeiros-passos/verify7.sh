#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "lixo.txt foi apagado" test ! -e lixo.txt
hint  "rm lixo.txt"
check "vazio.txt existe"     test -f vazio.txt
hint  "touch vazio.txt"
check_eq "vazio.txt tem 0 byte" "$(stat -c '%s' vazio.txt 2>/dev/null)" "0"
finish
