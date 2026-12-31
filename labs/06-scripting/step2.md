Mensagem de erro vai para o STDERR (`>&2`), nunca para o STDOUT —
assim quem usa o script num pipe não recebe lixo. O código de saída
diz O QUE deu errado:

    if [ "$#" -lt 1 ]; then
      echo "uso: backup.sh <diretorio>" >&2
      exit 2
    fi

Teste:  `./backup.sh; echo "codigo=$?"`
