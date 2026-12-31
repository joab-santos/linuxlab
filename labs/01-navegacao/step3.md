`find` percorre tudo a partir de um ponto:

    find . -name chave.txt          # caminho relativo
    find ~/workspace/lab01 -name chave.txt    # caminho ABSOLUTO

O `>` grava a saída do comando num arquivo em vez de mostrá-la na
tela (é o que você treinou no lab 00 — `labctl iniciar 0` se ainda
não fez). Escreva o caminho absoluto no arquivo de resposta:

    find ~/workspace/lab01 -name chave.txt > resposta-1.txt
    cat resposta-1.txt
