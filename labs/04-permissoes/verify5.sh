#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

le_nobody(){ getfacl -c relatorio.txt 2>/dev/null | grep -qE '^user:nobody:r'; }
check "ACL de leitura para nobody em relatorio.txt" le_nobody
hint  "setfacl -m u:nobody:r relatorio.txt"
finish
