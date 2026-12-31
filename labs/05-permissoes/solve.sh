#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
chmod 640 relatorio.txt
chmod 750 deploy.sh
chmod 600 privado.txt
sudo groupadd -f equipe
sudo chgrp equipe compartilhado
# setgid com grupo do qual você não participa: só root (ou entre no grupo)
sudo chmod 2770 compartilhado
setfacl -m u:nobody:r relatorio.txt
sudo touch compartilhado/nota.txt
