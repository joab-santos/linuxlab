#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
n(){ find "$1" -maxdepth 1 -type f -name "$2" 2>/dev/null | wc -l; }

check    "organizado/logs existe"   test -d "$D/organizado/logs"
check    "organizado/textos existe" test -d "$D/organizado/textos"
check    "organizado/dados existe"  test -d "$D/organizado/dados"
check_eq "7 arquivos .log em logs"      "$(n "$D/organizado/logs" '*.log')" "7"
check_eq "5 arquivos .txt em textos"    "$(n "$D/organizado/textos" '*.txt')" "5"
check_eq "3 arquivos .csv em dados"     "$(n "$D/organizado/dados" '*.csv')" "3"
check_eq "inbox vazia"                  "$(find "$D/inbox" -type f 2>/dev/null | wc -l)" "0"
hint     "mv ~/workspace/lab02/inbox/*.log ~/workspace/lab02/organizado/logs/"
check_eq "nenhum arquivo de 0 bytes sobrou" \
         "$(find "$D/organizado" -type f -size 0 2>/dev/null | wc -l)" "0"
hint     "find organizado -type f -size 0 -delete"
check    "logs-atalho é link simbólico" test -L "$D/logs-atalho"
check_eq "logs-atalho aponta para organizado/logs" \
         "$(readlink -f "$D/logs-atalho" 2>/dev/null)" "$(readlink -f "$D/organizado/logs")"
check_eq "backup-dados com 3 csv"       "$(n "$D/backup-dados" '*.csv')" "3"
check_desafio
finish
