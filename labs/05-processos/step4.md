Fechou o terminal, o shell manda SIGHUP nos filhos e eles morrem.
`nohup` ignora o HUP, `&` joga para segundo plano:

    nohup sleep 4242 >/dev/null 2>&1 &
    jobs
    disown          # tira da lista de jobs do shell
