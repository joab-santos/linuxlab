`-I` faz um HEAD: a resposta vem sem corpo, só os metadados
(status, tipo, tamanho):

    curl -sI http://localhost:8080/
    curl -sI http://localhost:8080/ > cabecalhos.txt
