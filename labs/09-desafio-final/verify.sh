#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"; T="$D/relatorio-tool"; L="$D/acessos.log"; M="$T/relatorio.md"
e_top=$(awk '{print $1}' "$L" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}')
e_404=$(awk '$8==404' "$L" | wc -l)

check    "repositório git inicializado" test -d "$T/.git"
check    "relatorio.sh existe"          test -f "$T/relatorio.sh"
check_eq "relatorio.sh em 750"          "$(stat -c '%a' "$T/relatorio.sh" 2>/dev/null)" "750"
check    "relatorio.md foi gerado"      test -s "$M"
check    "cabeçalho '# Relatório de acessos'" grep -qx '# Relatório de acessos' "$M"
check    "seção '## Top IPs'"           grep -qx '## Top IPs' "$M"
check    "seção '## Erros'"             grep -qx '## Erros' "$M"
check_eq "top 3 IPs corretos" \
  "$(sed -n '/^## Top IPs/,/^## /p' "$M" 2>/dev/null | grep '^- ' | head -3)" "$e_top"
hint     "formato: - <ip> <quantidade>"
check    "contagem de 404 correta"      grep -qxF -- "- 404: $e_404" "$M"
check    ".gitignore ignora *.log"      git -C "$T" check-ignore -q teste.log
check    ".gitignore ignora *.md"       git -C "$T" check-ignore -q relatorio.md
check    "ao menos 1 commit"            bash -c "[ \"\$(git -C '$T' rev-list --count HEAD 2>/dev/null)\" -ge 1 ]"
check    "relatorio.sh está versionado" bash -c "git -C '$T' ls-files | grep -q 'relatorio.sh'"
check_desafio
finish
