    crontab -e        # abre o editor
    crontab -l        # lista o que está agendado

Uma linha, cinco campos: minuto hora dia mês dia-da-semana.
`*` = todos. De minuto em minuto fica:

    * * * * * /home/learner/workspace/lab07/coleta.sh
