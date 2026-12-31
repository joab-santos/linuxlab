#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "baixado.html existe" test -s baixado.html
hint  "curl -s http://localhost:8080/index.html -o baixado.html"
check "baixado.html idêntico ao original" cmp -s site/index.html baixado.html
finish
