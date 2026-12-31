O apt precisa primeiro baixar a lista de pacotes do repositório:

    sudo apt-get update
    sudo apt-get install -y cowsay
    cowsay oi

Deu "command not found"? No Ubuntu o cowsay é instalado em
`/usr/games`, que não está no seu PATH:

    /usr/games/cowsay oi
    export PATH="$PATH:/usr/games"
