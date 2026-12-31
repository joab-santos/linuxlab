`find` percorre tudo a partir de um ponto:

    find . -name chave.txt          # caminho relativo
    find ~/workspace/lab02 -name chave.txt    # caminho ABSOLUTO

O `>` grava a saída do comando num arquivo em vez de mostrá-la na
tela (é o que você treinou no lab 01 — `labctl iniciar 1` se ainda
não fez). Escreva o caminho absoluto no arquivo de resposta:

    find ~/workspace/lab02 -name chave.txt > resposta-1.txt
    cat resposta-1.txt
