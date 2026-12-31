#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

out=$(./backup.sh 2>/dev/null); rc=$?
err=$(./backup.sh 2>&1 >/dev/null)
check_eq "sem argumento: código de saída" "$rc" "2"
hint     "exit 2 dentro do if que testa \$#"
check    "sem argumento: mensagem de uso no stderr" grep -qi uso <<<"$err"
hint     "termine o echo da mensagem com >&2"
check    "sem argumento: nada no stdout" test "$rc" = 2 -a -z "$out"
finish
