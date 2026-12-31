#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

travas(){ grep -qE '^[[:space:]]*set -(eu|ue)o pipefail' "$1"; }
check    "restaura.sh existe" test -f restaura.sh
check_eq "restaura.sh em 750" "$(stat -c '%a' restaura.sh 2>/dev/null)" "750"
hint     "chmod 750 restaura.sh"
check    "restaura.sh usa set -euo pipefail" travas restaura.sh
check    "shellcheck sem erros em restaura.sh" shellcheck -S error restaura.sh
check    "restaurado/dados-teste/a.txt existe" test -f restaurado/dados-teste/a.txt
hint     "rode o restaura.sh com o .tar.gz que está em backups/"

# recusa <args>: sai com código != 0 E explica o motivo no stderr
recusa(){ local e; e=$(./restaura.sh "$@" 2>&1 >/dev/null) && return 1; [ -n "$e" ]; }
if [ -x restaura.sh ]; then
  check "sem argumento: erro no stderr e código diferente de 0" recusa
  check "arquivo inexistente: erro no stderr e código diferente de 0" recusa /nao/existe.tar.gz
  hint  "teste com [ ! -f \"\$1\" ], avise com >&2 e saia com exit"

  # um backup que o aluno nunca viu: prova que o script extrai de verdade
  tmp=$(mktemp -d); nome="prova-$$"
  mkdir "$tmp/$nome"; echo ok > "$tmp/$nome/x.txt"
  tar -czf "$tmp/$nome.tar.gz" -C "$tmp" "$nome"
  saida=$(./restaura.sh "$tmp/$nome.tar.gz" 2>/dev/null); rc=$?
  check_eq "backup válido: código de saída" "$rc" "0"
  check    "extrai qualquer backup dentro de restaurado/" test -f "restaurado/$nome/x.txt"
  hint     "use o arquivo que vem em \$1, não um nome fixo"
  check    "imprime no stdout o que foi restaurado" grep -q "$nome" <<<"$saida"
  hint     "tar -tzf lista o conteúdo do arquivo"
  rm -rf "${tmp:?}" "restaurado/${nome:?}"
fi
finish
