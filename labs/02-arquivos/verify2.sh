#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

for p in logs textos dados; do
  check "organizado/$p existe" test -d "organizado/$p"
  hint  "mkdir -p organizado/$p"
done
finish
