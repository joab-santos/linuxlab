#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK/relatorio-tool"
git init -q
git config user.email learner@linuxlab
git config user.name learner
cat > relatorio.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
log="${1:-../acessos.log}"
{
  echo "# Relatório de acessos"
  echo
  echo "## Top IPs"
  awk '{print $1}' "$log" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}'
  echo
  echo "## Erros"
  echo "- 404: $(awk '$8==404' "$log" | wc -l)"
} > relatorio.md
EOF
chmod 750 relatorio.sh
./relatorio.sh
printf '*.log\n*.md\n' > .gitignore
git add relatorio.sh .gitignore
git commit -qm "ferramenta de relatorio"

# desafio: seção extra + segundo commit
cat > relatorio.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
log="${1:-../acessos.log}"
{
  echo "# Relatório de acessos"
  echo
  echo "## Top IPs"
  awk '{print $1}' "$log" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}'
  echo
  echo "## Erros"
  echo "- 404: $(awk '$8==404' "$log" | wc -l)"
  echo
  echo "## Caminhos"
  awk '{print $6}' "$log" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}'
} > relatorio.md
EOF
chmod 750 relatorio.sh
./relatorio.sh
git commit -qam "secao de caminhos mais pedidos"
