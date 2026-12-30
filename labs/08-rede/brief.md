  LAB 08 · Rede

  Tarefas
    1. Em ~/workspace/lab08/site existe um index.html. Suba um servidor
       HTTP servindo ESSA pasta na porta 8080, em segundo plano.
         python3 -m http.server 8080 --directory site
    2. Salve em  portas.txt  a saída de  ss -ltnp  (deve conter 8080).
    3. Baixe a página com curl para  baixado.html  — precisa ficar
       idêntica a site/index.html.
    4. Salve só os CABEÇALHOS da resposta em  cabecalhos.txt
       (deve conter "200 OK").
    5. Descubra o IP do container e grave em  meu-ip.txt (só o IP).

  Comandos úteis   ss -ltnp · curl -s · curl -sI · ip -4 addr show eth0 ·
                   hostname -I · diff · nohup ... &

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
