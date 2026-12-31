#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

commits=$(git -C relatorio-tool rev-list --count HEAD 2>/dev/null)
check "ao menos 1 commit" test "${commits:-0}" -ge 1
hint  "git add relatorio.sh .gitignore   e depois   git commit -m \"...\""
check "relatorio.sh está versionado" git -C relatorio-tool ls-files --error-unmatch relatorio.sh
finish
