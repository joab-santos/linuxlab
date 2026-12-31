#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

achados=$(ls ../todos-txt 2>/dev/null | sort | tr '\n' ' ')
check "todos-txt com os 4 .txt originais, e só eles" test "$achados" = "chave.txt jan.txt mar.txt notas.txt "
hint  "em ~/workspace/todos-txt tem [$achados] e o lab tem 4 .txt originais"
finish
