#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "contagem de diretórios" test "$(resposta resposta-2.txt)" = "$(find . -mindepth 1 -type d | wc -l)"
hint  "você respondeu [$(resposta resposta-2.txt)]; conte de novo, sem esquecer os diretórios ocultos"
finish
