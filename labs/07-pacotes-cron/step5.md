Em container o cron não sobe sozinho:

    sudo service cron start
    service cron status
    sleep 70; cat metricas.log

Chegou linha nova sem você rodar nada? Está agendado de verdade.
