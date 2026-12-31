    cd ~/workspace/lab06
    ps -ef | head
    pgrep -af travado.sh
    pgrep -af 'sleep 7777'

`ps -ef` lista tudo; `pgrep -af PADRAO` acha pelo nome e mostra a
linha de comando inteira (`-f`) com o PID na frente (`-a`).
