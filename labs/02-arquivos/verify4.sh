#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# sem esta checagem, "nenhum vazio" passaria com a pasta ainda por preencher
check "organizado/ já tem os arquivos" test -n "$(find organizado -type f 2>/dev/null)"
hint  "mova os arquivos da inbox primeiro"
check "nenhum arquivo de 0 byte sobrou" test -z "$(find organizado -type f -size 0 2>/dev/null)"
hint  "find organizado -type f -size 0 -delete"
finish
