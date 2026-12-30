  LAB 05 · Processos e sinais

  O setup deixou dois processos rodando no container.

  Tarefas
    1. Descubra o PID do script  travado.sh  e escreva-o em
       ~/workspace/lab05/pid-travado.txt
    2. Encerre o travado.sh — ele não deve mais aparecer em ps.
    3. Inicie em segundo plano um  sleep 4242  que sobreviva ao
       fechamento do shell, e grave o PID em  pid-sleep.txt
    4. Existe um  sleep 7777  rodando: coloque-o em estado
       PARADO (SIGSTOP) sem matá-lo.
    5. Grave em  top-mem.txt  o NOME (comando) do processo que mais
       consome memória residente no momento.

  Comandos úteis   ps -ef · pgrep -f · pkill · kill -STOP · jobs ·
                   nohup cmd & · disown · ps -eo comm,rss --sort=-rss

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
