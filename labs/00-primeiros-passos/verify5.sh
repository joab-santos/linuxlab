#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "teste.txt existe" test -f teste.txt
hint  "echo eu uso linux > teste.txt"
finish
