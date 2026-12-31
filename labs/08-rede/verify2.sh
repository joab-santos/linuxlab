#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "portas.txt menciona 8080" grep -q ':8080' portas.txt
hint  "ss -ltnp > portas.txt   (com o servidor no ar)"
finish
