#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "paths-unicos.txt" test "$(limpo paths-unicos.txt)" = "$(awk '{print $6}' acessos.log | sort -u)"
hint  "paths-unicos.txt tem $(linhas paths-unicos.txt) linha(s); o caminho é o campo 6, sem repetir e em ordem alfabética"
finish
