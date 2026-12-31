#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check    "relatorio.sh existe" test -f relatorio-tool/relatorio.sh
check_eq "relatorio.sh em 750" "$(stat -c '%a' relatorio-tool/relatorio.sh 2>/dev/null)" "750"
hint     "chmod 750 relatorio.sh"
finish
