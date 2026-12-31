# biblioteca de verificação, usada pelos verifyN.sh
# CHECK_JSON=1  finish imprime {"ok":..,"checks":[{name,ok,expected,actual,hint}]}
FAIL=0; LAST=0; CHECKS='[]'
_json(){ CHECKS=$(jq -c "$@" <<<"$CHECKS"); }
_reg(){ [ -z "${CHECK_JSON:-}" ] || _json --arg n "$1" --argjson ok "$2" '. + [{name:$n, ok:$ok}]'; }
_ok(){ _reg "$1" true; [ -n "${CHECK_JSON:-}" ] || printf '  \e[32m✔\e[0m %s\n' "$1"; LAST=0; }
_no(){ _reg "$1" false; [ -n "${CHECK_JSON:-}" ] || printf '  \e[31m✘\e[0m %s\n' "$1"; FAIL=$((FAIL+1)); LAST=1; }

# check "descrição" comando args...
check(){ local d="$1"; shift; if "$@" >/dev/null 2>&1; then _ok "$d"; else _no "$d"; fi; }

# check_eq "descrição" "$obtido" "$esperado"
check_eq(){
  if [ "$2" = "$3" ]; then _ok "$1"; else
    _no "$1"
    if [ -n "${CHECK_JSON:-}" ]; then
      _json --arg e "${3:0:300}" --arg a "${2:0:300}" '.[-1] += {expected:$e, actual:$a}'
      return 0
    fi
    printf '     \e[2mesperado:\e[0m %s\n     \e[2mobtido  :\e[0m %s\n' \
      "$(printf '%s' "${3:-<vazio>}" | head -c 300)" "$(printf '%s' "${2:-<vazio>}" | head -c 300)"
  fi
}

hint(){
  [ "$LAST" -eq 1 ] || return 0
  if [ -n "${CHECK_JSON:-}" ]; then _json --arg h "$*" '.[-1].hint = $h'; return 0; fi
  printf '     \e[33m↳\e[0m %s\n' "$*"
}

finish(){
  [ -z "${CHECK_JSON:-}" ] || jq -c '{ok: all(.[]; .ok), checks: .}' <<<"$CHECKS"
  exit $((FAIL > 0))
}

# leitura de arquivos do aluno, sem erro se eles ainda não existem
resposta(){ cat "$1" 2>/dev/null | tr -d '[:space:]'; }            # um valor só
limpo(){ sed -e 's/[[:space:]]*$//' -e '/^$/d' "$1" 2>/dev/null; }  # sem espaços no fim nem linhas vazias
linhas(){ cat "$1" 2>/dev/null | wc -l; }
