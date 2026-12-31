`awk` tem vetores associativos: some o campo 9 na chave do IP e
imprima o maior no fim:

    awk '{b[$1]+=$9} END{for(i in b) print b[i], i}' acessos.log | sort -rn | head -1

Grave só o IP em `maior-consumidor.txt`.
