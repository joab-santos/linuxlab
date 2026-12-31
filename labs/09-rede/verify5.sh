#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "meu-ip.txt existe" test -s meu-ip.txt
check "meu-ip.txt com o IP do container" test "$(resposta meu-ip.txt)" = "$(hostname -I | awk '{print $1}')"
hint  "meu-ip.txt está com [$(resposta meu-ip.txt)]; grave só o primeiro IP do hostname -I"
finish
