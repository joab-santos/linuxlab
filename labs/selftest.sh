#!/usr/bin/env bash
# Prova que cada lab é resolvível: setup -> todo verify reprova
#   -> solve.sh -> todo verify aprova. Rode DENTRO do container:
#   docker compose exec -u learner linuxlab bash /opt/labs/selftest.sh [NN ...]
# Sem argumentos testa todos; com números, só esses labs.
# Roda numa pasta temporária: não toca no ~/workspace nem no seu progresso.
LABS_DIR=${LABS_DIR:-/opt/labs}
WORK=$(mktemp -d /tmp/linuxlab-selftest.XXXXXX)
trap 'rm -rf "$WORK"' EXIT
rc=0
falha(){ printf 'FALHA %s: %s\n' "$id" "$1"; lab_ok=0; rc=1; }

# campos obrigatórios, e os arquivos citados são exatamente os que existem
confere_index(){
  local dif
  jq -e '(.type|IN("lab","challenge")) and (.title|length>0) and (.description|length>0)
    and (.difficulty|IN("Beginner","Intermediate","Advanced")) and (.time|type=="number")
    and (.details.steps|length>0) and all(.details.steps[]; .title and .text)
    and any(.details.steps[]; .verify) and .details.intro.text and .details.finish.text' \
    "$d/index.json" >/dev/null 2>&1 || { falha "index.json inválido ou incompleto"; return 1; }
  dif=$(diff <(jq -r '.details | .intro.text, .finish.text, (.steps[] | .text, .verify // empty)' "$d/index.json" | sort) \
             <(cd "$d" && ls -- *.md verify*.sh | sort) | grep '^[<>]')
  [ -z "$dif" ] || { falha "index.json (<) e arquivos da pasta (>) não batem: $(tr '\n' ' ' <<<"$dif")"; return 1; }
}

confere_passos(){ # antes|depois
  local v out ok
  while IFS= read -r v; do
    out=$(CHECK_JSON=1 bash "$d/$v" 2>"$WORK/stderr" </dev/null) && ok=true || ok=false
    [ "$(jq -r .ok <<<"$out" 2>/dev/null)" = "$ok" ] || falha "$v: JSON não bate com o código de saída"
    [ ! -s "$WORK/stderr" ] || falha "$v vazou erro ($1): $(head -1 "$WORK/stderr")"
    case "$1:$ok" in
      antes:true)   falha "$v passou ANTES de resolver" ;;
      depois:false) falha "$v reprovou o gabarito: $(jq -c '.checks[]|select(.ok|not)' <<<"$out")" ;;
    esac
  done < <(jq -r '.details.steps[].verify // empty' "$d/index.json")
}

[ "$#" -gt 0 ] || set -- '[0-9][0-9]'
for n in "$@"; do
  for d in "$LABS_DIR"/$n-*/; do
    id=$(basename "$d"); lab_ok=1
    [ -d "$d" ] || { falha "lab não encontrado"; continue; }
    [ -f "$d/solve.sh" ] || { falha "sem gabarito (solve.sh)"; continue; }
    confere_index || continue
    export LAB_WORK="$WORK/lab${id%%-*}"
    bash "$d/setup.sh" >"/tmp/setup-$id.log" 2>&1 ||
      { falha "setup (veja /tmp/setup-$id.log)"; continue; }
    confere_passos antes
    bash "$d/solve.sh" >"/tmp/solve-$id.log" 2>&1 ||
      { falha "gabarito quebrou (veja /tmp/solve-$id.log)"; continue; }
    confere_passos depois
    [ "$lab_ok" = 0 ] || printf 'OK    %s\n' "$id"
  done
done
exit "$rc"
