#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

versao_certa(){
  local v; v=$(resposta versao.txt)
  [ -n "$v" ] && [ "$v" = "$(dpkg-query -W -f='${Version}' cowsay)" ]
}
check "versao.txt com a versão exata do cowsay" versao_certa
hint  "versao.txt está com [$(resposta versao.txt)]; é só o valor, sem o rótulo Version:"
finish
