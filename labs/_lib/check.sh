# biblioteca de verificação
PASS=0; FAIL=0; LAST=0
_ok(){ printf '  \e[32m✔\e[0m %s\n' "$1"; PASS=$((PASS+1)); LAST=0; }
_no(){ printf '  \e[31m✘\e[0m %s\n' "$1"; FAIL=$((FAIL+1)); LAST=1; }

# check "descrição" comando args...
check(){ local d="$1"; shift; if "$@" >/dev/null 2>&1; then _ok "$d"; else _no "$d"; fi; }

# check_eq "descrição" "$obtido" "$esperado"
check_eq(){
  if [ "$2" = "$3" ]; then _ok "$1"; else
    _no "$1"
    printf '     \e[2mesperado:\e[0m %s\n     \e[2mobtido  :\e[0m %s\n' \
      "$(printf '%s' "${3:-<vazio>}" | head -c 300)" "$(printf '%s' "${2:-<vazio>}" | head -c 300)"
  fi
}

hint(){ [ "$LAST" -eq 1 ] && printf '     \e[33m↳\e[0m %s\n' "$*"; return 0; }

finish(){
  printf '\n'
  if [ "$FAIL" -eq 0 ]; then
    printf '  \e[1;32m%d/%d — lab concluído!\e[0m\n\n' "$PASS" "$PASS"; exit 0
  fi
  printf '  \e[1;31m%d de %d verificações falharam.\e[0m  (ajuste e rode labctl verificar)\n\n' \
    "$FAIL" "$((PASS+FAIL))"; exit 1
}
