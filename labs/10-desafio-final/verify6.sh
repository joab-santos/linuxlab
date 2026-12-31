#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

md=relatorio-tool/relatorio.md
commits=$(git -C relatorio-tool rev-list --count HEAD 2>/dev/null)
top=$(awk '{print $6}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}')
check "seção '## Caminhos' em relatorio.md" grep -qx '## Caminhos' "$md"
hint  "mude o relatorio.sh e rode de novo"
check "os 3 caminhos mais pedidos, em ordem" \
      test "$(sed -n '/^## Caminhos/,/^## [^C]/p' "$md" 2>/dev/null | grep '^- ')" = "$top"
hint  "são só 3 linhas, no formato - <caminho> <quantidade>; o caminho é o campo 6"
check "a seção vem do relatorio.sh já commitado" \
      grep -q '## Caminhos' <<<"$(git -C relatorio-tool show HEAD:relatorio.sh 2>/dev/null)"
hint  "faça o commit da mudança no relatorio.sh"
check "dois commits ou mais" test "${commits:-0}" -ge 2
hint  "hoje são ${commits:-0} commit(s)"
finish
