    chmod 640 relatorio.txt
    chmod 750 deploy.sh
    chmod 600 privado.txt
    stat -c '%a %n' relatorio.txt deploy.sh privado.txt

Teste que o script roda agora: `./deploy.sh`
