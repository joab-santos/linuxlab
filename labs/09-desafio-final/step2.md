`relatorio.sh`, modo 750, lê `../acessos.log` por padrão ou o
caminho que vier em `$1`:

    log="${1:-../acessos.log}"

Tudo que ele imprimir deve ir para `relatorio.md`. O jeito limpo é
agrupar a saída inteira com chaves e redirecionar uma vez só:

    { echo "# Relatório de acessos"; ... ; } > relatorio.md
