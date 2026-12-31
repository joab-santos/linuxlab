#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# conta só os que têm conteúdo: os de 0 byte são apagados no próximo passo
n(){ find "organizado/$1" -maxdepth 1 -type f -name "$2" ! -size 0 2>/dev/null | wc -l; }
check_eq "arquivos .log com conteúdo em logs"   "$(n logs '*.log')"   "7"
hint     "mv inbox/*.log organizado/logs/"
check_eq "arquivos .txt com conteúdo em textos" "$(n textos '*.txt')" "5"
check_eq "arquivos .csv com conteúdo em dados"  "$(n dados '*.csv')"  "3"
check    "inbox vazia" test -z "$(find inbox -type f 2>/dev/null)"
hint     "ainda sobraram $(find inbox -type f 2>/dev/null | wc -l) arquivo(s) na inbox"
finish
