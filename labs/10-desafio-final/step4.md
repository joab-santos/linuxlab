Dado de entrada e saída gerada não entram no repositório — só o
código entra:

    printf '*.log\n*.md\n' > .gitignore
    git status                       # relatorio.md sumiu da lista
    git check-ignore -v relatorio.md # mostra QUAL regra ignorou
