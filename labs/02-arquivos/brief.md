  LAB 02 · Organizando arquivos

  ~/workspace/lab02/inbox está cheia de arquivos bagunçados.

  Tarefas
    1. Crie  organizado/logs, organizado/textos e organizado/dados
    2. Mova cada arquivo da inbox pela extensão:
         .log -> logs     .txt -> textos     .csv -> dados
       Ao final a inbox deve ficar SEM nenhum arquivo.
    3. Apague os arquivos de tamanho ZERO que foram movidos.
    4. Crie um link simbólico  logs-atalho  (em lab02) apontando
       para organizado/logs
    5. Faça uma cópia recursiva de organizado/dados em  backup-dados

  Comandos úteis   mkdir -p · mv · cp -r · ln -s · rm · find -size 0 · ls -l

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
