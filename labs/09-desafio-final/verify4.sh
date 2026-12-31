#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check ".gitignore ignora *.log" git -C relatorio-tool check-ignore -q teste.log
check ".gitignore ignora *.md"  git -C relatorio-tool check-ignore -q relatorio.md
hint  "printf '*.log\n*.md\n' > .gitignore"
finish
