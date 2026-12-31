#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "o diretório sobre-mim existe" test -d sobre-mim
hint  "mkdir sobre-mim"
check "perfil.txt com as três linhas certas" \
      test "$(cat sobre-mim/perfil.txt 2>/dev/null)" = "$(printf 'eu uso linux\no terminal nao morde\n%s' "$PWD/sobre-mim")"
hint  "seu perfil.txt tem $(linhas sobre-mim/perfil.txt) linha(s), precisa de 3 — e a 3ª é exatamente o que o pwd mostra dentro de sobre-mim"
finish
