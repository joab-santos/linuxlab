#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "resposta-1.txt existe" test -f resposta-1.txt
hint  "grave a saída do find com >"
check "caminho absoluto da chave.txt" test "$(resposta resposta-1.txt)" = "$(find "$PWD" -name chave.txt | head -1)"
hint  "resposta-1.txt está com [$(resposta resposta-1.txt)] — o caminho tem que ser absoluto (começar com /)"
finish
