Crie `~/workspace/lab07/backup.sh` (executável, modo 750) que:

- Sem argumentos: imprime no STDERR "uso: backup.sh <diretorio>" e sai
  com código 2
- Com um diretório inexistente: imprime erro no STDERR e sai com 3
- Com um diretório válido: cria `backups/` dentro de lab07 se não
  existir, gera `backups/<nome-do-dir>-<AAAA-MM-DD>.tar.gz`, imprime no
  STDOUT o caminho do arquivo gerado e sai com código 0
- Precisa passar no shellcheck sem erros
- Usa `set -euo pipefail` e aspas nas variáveis

Atenção: a correção apaga a pasta `backups/` e roda o seu script de novo.

Comandos úteis:

    basename · date +%F · tar -czf · mkdir -p
    exit N · >&2 · shellcheck backup.sh

O último passo é um DESAFIO, e ele também conta na correção.
