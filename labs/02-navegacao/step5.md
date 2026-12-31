Mesma ideia, agora com `-type f` e um padrão de nome. Os arquivos que
VOCÊ criou não contam, então exclua-os com `!`:

    find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' | wc -l
