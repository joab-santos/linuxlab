#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
chave=$(find "$PWD" -name chave.txt | head -1)
echo "$chave" > resposta-1.txt
find . -mindepth 1 -type d | wc -l > resposta-2.txt
find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' | wc -l > resposta-3.txt
cp "$chave" segredo.txt
mkdir -p ../todos-txt
find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' -exec cp {} ../todos-txt/ \;
