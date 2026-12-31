#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "cabecalhos.txt contém 200" grep -qE '200( OK)?' cabecalhos.txt
hint  "curl -sI http://localhost:8080/ > cabecalhos.txt"
finish
