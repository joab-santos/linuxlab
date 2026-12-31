#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

prioridade=$(ps -o ni= -p "$(resposta desafio.txt)" 2>/dev/null | tr -d ' ')
check "o processo de desafio.txt tem nice 19" test "$prioridade" = 19
hint  "PID em desafio.txt: [$(resposta desafio.txt)] · nice dele: [${prioridade:-processo não encontrado}]"
finish
