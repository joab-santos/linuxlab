#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

md=relatorio-tool/relatorio.md
check "relatorio.md foi gerado" test -s "$md"
hint  "rode ./relatorio.sh dentro de relatorio-tool"
for t in '# Relatório de acessos' '## Top IPs' '## Erros'; do
  check "cabeçalho '$t'" grep -qx "$t" "$md"
done
top=$(awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}')
check "top 3 IPs corretos" \
      test "$(sed -n '/^## Top IPs/,/^## [^T]/p' "$md" 2>/dev/null | grep '^- ' | head -3)" = "$top"
hint  "formato: - <ip> <quantidade>, maior primeiro"
check "contagem de 404 correta" grep -qxF -- "- 404: $(awk '$8==404' acessos.log | wc -l)" "$md"
hint  "uma linha no formato: - 404: <N>"
finish
