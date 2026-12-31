#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "pid-travado.txt tem um PID" test "$(resposta pid-travado.txt)" -gt 1
hint  "pid-travado.txt está com [$(resposta pid-travado.txt)]; tem que ser só o número que o pgrep -f travado.sh mostra"
finish
