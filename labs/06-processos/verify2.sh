#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# o travado.sh grava o próprio PID em .pid-real ao começar
real=$(resposta .pid-real)
bate(){ [ -n "$real" ] && [ "$(resposta pid-travado.txt)" = "$real" ]; }
check "pid-travado.txt com o PID do travado.sh" bate
hint  "pid-travado.txt está com [$(resposta pid-travado.txt)]; tem que ser só o número que o pgrep -f travado.sh mostra (se ele já morreu: labctl resetar)"
finish
