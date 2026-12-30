#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"

check    "o diretório sobre-mim existe" test -d "$D/sobre-mim"
hint     "mkdir sobre-mim"
check_eq "perfil.txt com as três linhas certas" \
         "$(cat "$D/sobre-mim/perfil.txt" 2>/dev/null)" \
         "$(printf 'eu uso linux\no terminal nao morde\n%s' "$D/sobre-mim")"
hint     "echo cria a 1ª linha com >, as outras com >>  (o caminho sai do pwd)"
check    "lixo.txt foi apagado" test ! -e "$D/lixo.txt"
hint     "rm lixo.txt"
check    "vazio.txt existe"     test -f "$D/vazio.txt"
hint     "touch vazio.txt"
check_eq "vazio.txt tem 0 byte" "$(stat -c '%s' "$D/vazio.txt" 2>/dev/null)" "0"
check_eq "resposta.txt com a palavra secreta" \
         "$(tr -d '[:space:]' 2>/dev/null < "$D/resposta.txt")" "pinguim"
hint     "cat leia-me.txt   e depois:  echo <palavra> > resposta.txt"
check_desafio
finish
