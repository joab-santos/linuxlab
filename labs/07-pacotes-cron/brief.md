  LAB 07 · Pacotes, agendamento e logs

  Tarefas
    1. Instale o pacote  cowsay  com apt (precisa de sudo).
    2. Crie  ~/workspace/lab07/coleta.sh  (executável) que ANEXA uma
       linha em ~/workspace/lab07/metricas.log no formato:
         2026-01-01T12:00:00 carga=0.15
       (data ISO + a primeira média de carga de /proc/loadavg)
    3. Agende o coleta.sh no SEU crontab para rodar a cada minuto.
    4. Ligue o serviço cron:  sudo service cron start
    5. Espere ~70s e confirme que metricas.log recebeu pelo menos
       uma linha escrita pelo cron.

  Comandos úteis   sudo apt-get update · apt-get install -y ·
                   crontab -e / crontab -l · date -Is ·
                   cut -d' ' -f1 /proc/loadavg · service cron status · >>

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
