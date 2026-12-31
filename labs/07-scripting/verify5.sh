#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check "shellcheck sem erros em backup.sh" shellcheck -S error backup.sh
hint  "rode: shellcheck -S error backup.sh"
finish
