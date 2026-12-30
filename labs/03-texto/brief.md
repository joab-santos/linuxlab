  LAB 03 · Processamento de texto

  ~/workspace/lab03/acessos.log tem 500 linhas no formato:
    IP - - [data] "GET /caminho HTTP/1.1" STATUS BYTES

  Gere, dentro de lab03, os arquivos abaixo. SEM editor: só pipeline.

  Tarefas
    1. top-ips.txt         os 3 IPs com mais requisições, um por linha,
                           SOMENTE o IP, do maior para o menor
    2. erros.txt           somente o número de requisições com status 404
    3. paths-unicos.txt    todos os caminhos distintos, ordem alfabética,
                           um por linha
    4. maior-consumidor.txt  o IP que somou mais BYTES transferidos
                             (somente o IP)

  Comandos úteis   cut · awk '{print $1}' · sort · uniq -c · sort -rn ·
                   head · grep -c · awk soma: a[$1]+=$9

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
