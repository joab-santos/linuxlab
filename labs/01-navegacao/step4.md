`find` filtra por tipo e conta com `wc -l`:

    find . -mindepth 1 -type d | wc -l

`-type d` = só diretórios · `-mindepth 1` = não conta o próprio lab01.
Mande o número para o arquivo com `>`.
