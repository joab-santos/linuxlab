#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

# apaga e gera de novo: prova que o script cria backups/ sozinho
rm -rf backups
esperado="backups/dados-teste-$(date +%F).tar.gz"
saida=$(./backup.sh "$PWD/dados-teste" 2>/dev/null); rc=$?
check_eq "execução válida: código de saída" "$rc" "0"
hint     "rode ./backup.sh dados-teste e leia a mensagem de erro"
check    "tarball foi criado" test -f "$esperado"
hint     "nome esperado: $esperado"
check    "caminho impresso no stdout" grep -q 'dados-teste-' <<<"$saida"
hint     "termine com: echo \"\$arquivo\""
check    "tarball contém a.txt" grep -q 'a\.txt' <<<"$(tar -tzf "$esperado" 2>/dev/null)"
finish
