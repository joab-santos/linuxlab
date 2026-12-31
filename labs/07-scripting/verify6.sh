#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "restaura.sh existe e é executável" test -x restaura.sh
hint  "chmod 750 restaura.sh"
check "restaurado/dados-teste/a.txt existe" test -f restaurado/dados-teste/a.txt
hint  "rode o restaura.sh com o .tar.gz que está em backups/"
check "shellcheck sem erros em restaura.sh" shellcheck -S error restaura.sh
finish
