#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

agendado(){ crontab -l | grep -v '^#' | grep 'coleta\.sh' | grep -qE '^\*(/1)? '; }
check "crontab roda o coleta.sh de 1 em 1 minuto" agendado
hint  "crontab -l deve mostrar:  * * * * * $PWD/coleta.sh"
finish
