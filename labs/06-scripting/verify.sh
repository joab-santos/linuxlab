#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"; S="$D/backup.sh"
cd "$D" || exit 1
rm -rf "$D/backups"

check    "backup.sh existe"    test -f "$S"
check_eq "modo 750"            "$(stat -c '%a' "$S" 2>/dev/null)" "750"
[ -x "$S" ] || { printf '\n  script não executável — parando aqui.\n\n'; finish; }

out=$("$S" 2>/dev/null); err=$("$S" 2>&1 >/dev/null); rc=$?
check_eq "sem argumento: código de saída 2" "$rc" "2"
check    "sem argumento: mensagem de uso no stderr" \
         bash -c "printf '%s' \"\$0\" | grep -qi 'uso'" "$err"
check    "sem argumento: nada no stdout" test -z "$out"

"$S" /nao/existe >/dev/null 2>&1; rc=$?
check_eq "diretório inexistente: código 3" "$rc" "3"

ger=$("$S" "$D/dados-teste" 2>/dev/null); rc=$?
esperado="$D/backups/dados-teste-$(date +%F).tar.gz"
check_eq "execução válida: código 0" "$rc" "0"
check    "tarball foi criado" test -f "$esperado"
hint     "nome esperado: backups/dados-teste-$(date +%F).tar.gz"
check    "caminho impresso no stdout" bash -c "printf '%s' \"\$0\" | grep -q 'dados-teste-'" "$ger"
check    "tarball contém a.txt" bash -c "tar -tzf '$esperado' 2>/dev/null | grep -q 'a.txt'"
check    "shellcheck sem erros" bash -c "shellcheck -S error '$S'"
check_desafio
finish
