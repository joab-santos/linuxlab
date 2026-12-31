#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "coleta.sh é executável" test -x coleta.sh
hint  "chmod +x coleta.sh"
finish
