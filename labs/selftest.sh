#!/usr/bin/env bash
# Prova que cada lab é resolvível: setup -> verify (tem que falhar)
#   -> solve.sh -> verify (tem que passar). Rode DENTRO do container:
#   docker compose exec -u learner linuxlab bash /opt/labs/selftest.sh
# Roda numa pasta temporária: não toca no ~/workspace nem no seu progresso.
LABS_DIR=${LABS_DIR:-/opt/labs}
# área descartável: o selftest resolve tudo, não pode sujar o ~/workspace
# de quem está estudando
WORK=$(mktemp -d /tmp/linuxlab-selftest.XXXXXX)
trap 'rm -rf "$WORK"' EXIT
rc=0
for d in "$LABS_DIR"/[0-9]*/; do
  id=$(basename "$d")
  [ -f "$d/solve.sh" ] || { printf 'SKIP  %s (sem gabarito)\n' "$id"; continue; }
  export LAB_DIR="$d" LAB_WORK="$WORK/lab${id%%-*}"
  if ! bash "$d/setup.sh" >"/tmp/setup-$id.log" 2>&1; then
    printf 'FALHA %s: setup (veja /tmp/setup-%s.log)\n' "$id" "$id"; rc=1; continue
  fi
  if bash "$d/verify.sh" >/dev/null 2>&1; then
    printf 'FALHA %s: verify passou ANTES de resolver\n' "$id"; rc=1
  fi
  if ! bash "$d/solve.sh" >"/tmp/solve-$id.log" 2>&1; then
    printf 'FALHA %s: gabarito quebrou (veja /tmp/solve-%s.log)\n' "$id" "$id"; rc=1; continue
  fi
  n=0
  while [ "$n" -lt "$(grep -c '^### ' "$d/passos.md" 2>/dev/null || echo 0)" ]; do
    n=$((n+1))
    chk=$(awk -v n="$n" '/^### /{c++} c==n && /^@check:/{sub(/^@check:[[:space:]]*/,"");print}' "$d/passos.md")
    [ -n "$chk" ] || continue
    ( cd "$LAB_WORK" && eval "$chk" ) >/dev/null 2>&1 ||
      { printf 'FALHA %s: @check do passo %d reprova o gabarito\n' "$id" "$n"; rc=1; }
  done
  if out=$(cd "$WORK" && bash "$d/verify.sh" 2>&1); then
    printf 'OK    %s\n' "$id"
  else
    printf 'FALHA %s: verify reprovou o gabarito\n' "$id"
    printf '%s\n' "$out" | sed 's/^/      /'; rc=1
  fi
done
exit "$rc"
