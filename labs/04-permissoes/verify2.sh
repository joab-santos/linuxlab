#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

modo(){ stat -c '%a' "$1" 2>/dev/null; }
check_eq "relatorio.txt em 640" "$(modo relatorio.txt)" "640"
hint     "chmod 640 relatorio.txt"
check_eq "deploy.sh em 750"     "$(modo deploy.sh)"     "750"
hint     "chmod 750 deploy.sh"
check    "deploy.sh executa"    test -x deploy.sh
check_eq "privado.txt em 600"   "$(modo privado.txt)"   "600"
hint     "chmod 600 privado.txt"
finish
