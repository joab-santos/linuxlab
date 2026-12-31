Duas formas de filtrar:

    grep -c ' 404 ' acessos.log        # frágil: casa em qualquer campo
    awk '$8==404' acessos.log | wc -l  # preciso: só o campo 8

Prefira a segunda e grave em `erros.txt`.
