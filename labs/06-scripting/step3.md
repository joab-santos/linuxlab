    dir="$1"
    if [ ! -d "$dir" ]; then
      echo "erro: diretorio nao encontrado: $dir" >&2
      exit 3
    fi

Teste:  `./backup.sh /nao/existe; echo "codigo=$?"`
