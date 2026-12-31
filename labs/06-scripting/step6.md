Backup que ninguém sabe restaurar não é backup. Escreva
`restaura.sh` (modo 750, `set -euo pipefail`, shellcheck limpo) que:

- recebe um .tar.gz em $1
- sem argumento ou com arquivo inexistente: erro no stderr e sai != 0
- cria `restaurado/` e extrai o tarball lá dentro
- imprime no stdout o que foi restaurado

Rode-o com o backup que você gerou e confira:
`restaurado/dados-teste/a.txt` tem que existir.
