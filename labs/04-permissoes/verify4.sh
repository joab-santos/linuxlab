#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check_eq "compartilhado/ em 2770" "$(stat -c '%a' compartilhado 2>/dev/null)" "2770"
hint     "sudo chmod 2770 compartilhado  (o 2 é o setgid)"
finish
