#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

commits=$(git -C relatorio-tool rev-list --count HEAD 2>/dev/null)
check "seção '## Caminhos' em relatorio.md" grep -qx '## Caminhos' relatorio-tool/relatorio.md
hint  "mude o relatorio.sh e rode de novo"
check "dois commits ou mais" test "${commits:-0}" -ge 2
hint  "hoje são ${commits:-0} commit(s)"
finish
