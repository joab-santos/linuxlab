#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

ultima=$(tail -1 metricas.log 2>/dev/null)
check "última linha de metricas.log no formato certo (data ISO + carga=)" \
      grep -qE '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9:+-]+ carga=[0-9.]+$' <<<"$ultima"
hint  "a última linha está [$ultima] e deve ser como 2026-01-01T12:00:00 carga=0.15"
finish
