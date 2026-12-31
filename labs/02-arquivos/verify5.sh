#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "logs-atalho é link simbólico" test -L logs-atalho
hint  "ln -s organizado/logs logs-atalho"
check "logs-atalho aponta para organizado/logs" test logs-atalho -ef organizado/logs
hint  "hoje ele aponta para [$(readlink logs-atalho)]"
finish
