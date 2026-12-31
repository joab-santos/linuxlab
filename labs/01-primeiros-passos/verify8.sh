#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "resposta.txt com a palavra secreta" test "$(resposta resposta.txt)" = pinguim
hint  "resposta.txt está com [$(resposta resposta.txt)] — a palavra está escrita dentro do leia-me.txt"
finish
