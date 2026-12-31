#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check    "backup.sh existe" test -f backup.sh
check_eq "backup.sh em 750" "$(stat -c '%a' backup.sh 2>/dev/null)" "750"
hint     "chmod 750 backup.sh"
finish
