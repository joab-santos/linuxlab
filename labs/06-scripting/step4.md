`basename` tira o caminho, `date +%F` dá 2026-12-30:

    mkdir -p backups
    arquivo="backups/$(basename "$dir")-$(date +%F).tar.gz"
    tar -czf "$arquivo" -C "$(dirname "$dir")" "$(basename "$dir")"
    echo "$arquivo"

O `-C` entra no diretório pai antes de empacotar, senão o tar guarda
o caminho absoluto inteiro dentro do arquivo. Teste:

    ./backup.sh dados-teste && tar -tzf backups/*.tar.gz
