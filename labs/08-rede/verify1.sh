#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

escutando(){ ss -ltn | grep -q ':8080'; }
check "porta 8080 está escutando" escutando
hint  "nohup python3 -m http.server 8080 --directory site >/dev/null 2>&1 &"
finish
