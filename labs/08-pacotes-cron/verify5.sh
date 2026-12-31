#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "cron está rodando" pgrep -x cron
hint  "sudo service cron start"
check "metricas.log tem 2 linhas ou mais" test "$(linhas metricas.log)" -ge 2
hint  "tem $(linhas metricas.log) linha(s); a primeira foi sua, a próxima é o cron que escreve, em até 1 minuto"
finish
