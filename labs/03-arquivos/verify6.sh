#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check_eq "backup-dados com os csv" "$(find backup-dados -maxdepth 1 -type f -name '*.csv' 2>/dev/null | wc -l)" "3"
hint     "cp -r organizado/dados backup-dados"
finish
