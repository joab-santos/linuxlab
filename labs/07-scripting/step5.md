O shellcheck é o revisor que pega aspas faltando e armadilhas:

    shellcheck backup.sh
    shellcheck -S error backup.sh    # só os erros graves

Variável sem aspas quebra com espaço no nome — aspas em tudo.
