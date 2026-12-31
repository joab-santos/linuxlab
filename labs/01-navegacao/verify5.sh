#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

originais=$(find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' | wc -l)
check "contagem de arquivos .txt" test "$(resposta resposta-3.txt)" = "$originais"
hint  "você respondeu [$(resposta resposta-3.txt)]; tire da conta os arquivos que você mesmo criou"
finish
