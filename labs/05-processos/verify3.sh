#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# ele pode levar uns segundos para sumir: espera antes de reprovar
for _ in $(seq 14); do pgrep -f '[t]ravado.sh' >/dev/null || break; sleep 0.5; done
check "travado.sh não está mais rodando" test -z "$(pgrep -f '[t]ravado.sh')"
hint  "pkill -f travado.sh   (ou kill <PID>)"
finish
