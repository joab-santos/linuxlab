`/proc/loadavg` é um arquivo virtual com a carga do sistema; o
primeiro número é a média de 1 minuto:

    cat /proc/loadavg
    cut -d' ' -f1 /proc/loadavg
    date -Is

Crie `~/workspace/lab07/coleta.sh` que ANEXA (`>>`, nunca `>`) uma
linha `<data ISO> carga=<numero>` em `metricas.log`, e dê
`chmod +x` nele. Use caminho ABSOLUTO do log: o cron roda o script
de outro diretório.
