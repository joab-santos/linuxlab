`mkdir` cria diretório. Crie o `sobre-mim` e entre nele para
descobrir o caminho absoluto dele:

    mkdir sobre-mim
    cd sobre-mim
    pwd

Agora o `perfil.txt`, com três linhas EXATAS: a primeira com `>`,
as outras duas com `>>`. A terceira linha é o caminho que o `pwd`
acabou de mostrar:

    echo eu uso linux > perfil.txt
    echo o terminal nao morde >> perfil.txt
    echo <cole aqui o caminho> >> perfil.txt
    cat perfil.txt

Errou uma linha? Refaça o arquivo do zero com `>` na primeira.
Depois volte: `cd ..`
