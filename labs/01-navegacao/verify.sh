#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
chave=$(find "$D" -name chave.txt 2>/dev/null | head -1)
dirs=$(find "$D" -mindepth 1 -type d 2>/dev/null | wc -l)
txts=$(find "$D" -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' 2>/dev/null | wc -l)
r(){ tr -d '[:space:]' 2>/dev/null < "$D/resposta-$1.txt"; }

check    "resposta-1.txt existe" test -f "$D/resposta-1.txt"
check_eq "caminho absoluto da chave.txt" "$(r 1)" "$chave"
hint     "find ~/workspace/lab01 -name chave.txt"
check_eq "contagem de diretórios"        "$(r 2)" "$dirs"
hint     "find ~/workspace/lab01 -mindepth 1 -type d | wc -l"
check_eq "contagem de arquivos .txt"     "$(r 3)" "$txts"
hint     "find ... -type f -name '*.txt' | wc -l"
check_eq "conteúdo da chave copiado"     "$(cat "$D/segredo.txt" 2>/dev/null)" "$(cat "$chave" 2>/dev/null)"
check_desafio
finish
