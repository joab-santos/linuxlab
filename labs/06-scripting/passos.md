### 1 · Esqueleto do script

      cd ~/workspace/lab06
      nano backup.sh      # ou vim

  Comece com o cabeçalho e as travas de segurança:

      #!/usr/bin/env bash
      set -euo pipefail

  `-e` aborta em erro · `-u` aborta em variável não definida ·
  `-o pipefail` faz o pipe falhar se QUALQUER etapa falhar.
  Depois: `chmod 750 backup.sh` e teste com `./backup.sh`.

@check: [ -x backup.sh ] && [ "$(stat -c '%a' backup.sh)" = 750 ]
@dica: backup.sh está no modo [$(stat -c %a backup.sh 2>/dev/null || echo inexistente)] e precisa de 750

### 2 · Sem argumento: erro de uso

  Mensagem de erro vai para o STDERR (`>&2`), nunca para o STDOUT —
  assim quem usa o script num pipe não recebe lixo. O código de saída
  diz O QUE deu errado:

      if [ "$#" -lt 1 ]; then
        echo "uso: backup.sh <diretorio>" >&2
        exit 2
      fi

  Teste:  `./backup.sh; echo "codigo=$?"`

@check: ./backup.sh >/dev/null 2>&1; [ "$?" = 2 ]
@dica: sem argumento seu script saiu com código [$(./backup.sh >/dev/null 2>&1; echo $?)], e tem que ser 2

### 3 · Diretório inexistente: código 3

      dir="$1"
      if [ ! -d "$dir" ]; then
        echo "erro: diretorio nao encontrado: $dir" >&2
        exit 3
      fi

  Teste:  `./backup.sh /nao/existe; echo "codigo=$?"`

@check: ./backup.sh /nao/existe >/dev/null 2>&1; [ "$?" = 3 ]
@dica: com diretório inexistente saiu com [$(./backup.sh /nao/existe >/dev/null 2>&1; echo $?)], e tem que ser 3

### 4 · O caso feliz: gerar o tar.gz

  `basename` tira o caminho, `date +%F` dá 2026-12-30:

      mkdir -p backups
      arquivo="backups/$(basename "$dir")-$(date +%F).tar.gz"
      tar -czf "$arquivo" -C "$(dirname "$dir")" "$(basename "$dir")"
      echo "$arquivo"

  O `-C` entra no diretório pai antes de empacotar, senão o tar guarda
  o caminho absoluto inteiro dentro do arquivo. Teste:

      ./backup.sh dados-teste && tar -tzf backups/*.tar.gz

@check: test -f "backups/dados-teste-$(date +%F).tar.gz"

### 5 · Passe no shellcheck

  O shellcheck é o revisor que pega aspas faltando e armadilhas:

      shellcheck backup.sh
      shellcheck -S error backup.sh    # só os erros graves

  Variável sem aspas quebra com espaço no nome — aspas em tudo.

@check: shellcheck -S error backup.sh

### ⚑ Desafio · o caminho de volta

  Backup que ninguém sabe restaurar não é backup. Escreva
  `restaura.sh` (modo 750, `set -euo pipefail`, shellcheck limpo) que:

    · recebe um .tar.gz em $1
    · sem argumento ou com arquivo inexistente: erro no stderr e sai != 0
    · cria `restaurado/` e extrai o tarball lá dentro
    · imprime no stdout o que foi restaurado

  Rode-o com o backup que você gerou e confira:
  `restaurado/dados-teste/a.txt` tem que existir.

@check: [ -x restaura.sh ] && [ -f restaurado/dados-teste/a.txt ] && shellcheck -S error restaura.sh
@dica: restaura.sh: $(test -x restaura.sh && echo existe || echo ainda nao existe) · restaurado/dados-teste/a.txt: $(test -f restaurado/dados-teste/a.txt && echo ok || echo faltando)
