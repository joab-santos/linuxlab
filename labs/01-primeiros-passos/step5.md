`echo` só repete na tela o que você mandar:

    echo eu uso linux

O `>` pega essa saída e GRAVA num arquivo em vez de mostrar:

    echo eu uso linux > teste.txt
    cat teste.txt

Atenção: `>` SOBRESCREVE o arquivo inteiro. Para ACRESCENTAR uma
linha no fim, use `>>`:

    echo segunda linha >> teste.txt
    cat teste.txt

Esse par `>` e `>>` é a base de tudo que vem nos próximos labs.
