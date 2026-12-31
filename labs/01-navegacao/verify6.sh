#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "conteúdo da chave copiado" cmp -s segredo.txt "$(find . -name chave.txt | head -1)"
hint  "copie com cp o arquivo que você achou no passo 3 para segredo.txt"
finish
