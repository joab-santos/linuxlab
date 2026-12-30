  LAB 06 · Escrevendo um script de verdade

  Crie  ~/workspace/lab06/backup.sh  (executável, modo 750) que:

    · Sem argumentos: imprime no STDERR
        uso: backup.sh <diretorio>
      e sai com código 2
    · Com um diretório inexistente: imprime erro no STDERR e sai com 3
    · Com um diretório válido:
        - cria backups/ dentro de lab06 se não existir
        - gera  backups/<nome-do-dir>-<AAAA-MM-DD>.tar.gz
        - imprime no STDOUT o caminho do arquivo gerado
        - sai com código 0
    · Precisa passar no shellcheck sem erros
    · Use  set -euo pipefail  e aspas nas variáveis

  Comandos úteis   basename · date +%F · tar -czf · mkdir -p ·
                   exit N · >&2 · shellcheck backup.sh

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
