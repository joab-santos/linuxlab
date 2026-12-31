SIGSTOP pausa o processo (estado **T**); SIGCONT continua. Nada se
perde, ele só para de receber CPU:

    kill -STOP "$(pgrep -f 'sleep 7777')"
    ps -o pid,stat,cmd -p "$(pgrep -f 'sleep 7777')"
