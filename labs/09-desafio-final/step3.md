Reaproveite os pipelines do lab 03. Os títulos têm que bater
exatamente: `# Relatório de acessos`, `## Top IPs`, `## Erros`.
As linhas de IP no formato `- <ip> <quantidade>`:

    awk '{print $1}' "$log" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}'

E uma linha `- 404: <N>` sob "## Erros". Rode o script e confira
com `cat relatorio.md`.
