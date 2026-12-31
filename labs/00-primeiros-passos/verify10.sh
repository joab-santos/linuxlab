#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

lista_ok(){
  local f
  for f in sobre-mim resposta.txt vazio.txt; do
    tail -n +2 relatorio.txt | grep -qxF "$f" || return 1
  done
}
check "a 1ª linha de relatorio.txt é o caminho da pasta" test "$(head -1 relatorio.txt 2>/dev/null)" = "$PWD"
hint  "hoje a 1ª linha está [$(head -1 relatorio.txt 2>/dev/null)]"
check "em seguida vem a lista de arquivos" lista_ok
hint  "use >> no segundo comando, para não apagar a primeira linha"
finish
