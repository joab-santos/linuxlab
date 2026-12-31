#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "repositório git inicializado" test -d relatorio-tool/.git
hint  "cd relatorio-tool && git init"
finish
