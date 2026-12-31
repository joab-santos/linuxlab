#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check    "compartilhado/nota.txt existe" test -f compartilhado/nota.txt
hint     "crie o arquivo com sudo"
check_eq "nota.txt nasceu do grupo equipe" "$(stat -c '%G' compartilhado/nota.txt 2>/dev/null)" "equipe"
hint     "o setgid precisa estar ligado ANTES de criar o arquivo; apague e crie de novo"
finish
