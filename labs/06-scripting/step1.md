    cd ~/workspace/lab06
    nano backup.sh      # ou vim

Comece com o cabeçalho e as travas de segurança:

    #!/usr/bin/env bash
    set -euo pipefail

`-e` aborta em erro · `-u` aborta em variável não definida ·
`-o pipefail` faz o pipe falhar se QUALQUER etapa falhar.
Depois: `chmod 750 backup.sh` e teste com `./backup.sh`.
