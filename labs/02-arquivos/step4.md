Arquivos de 0 byte vieram junto. O `find` acha e apaga de uma vez:

    find organizado -type f -size 0          # primeiro OLHE
    find organizado -type f -size 0 -delete  # depois apague

Regra de ouro: rode o `find` sem `-delete` antes.
