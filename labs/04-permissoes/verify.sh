#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
D="$LAB_WORK"
m(){ stat -c '%a' "$D/$1" 2>/dev/null; }

check_eq "relatorio.txt em 640"       "$(m relatorio.txt)" "640"
check_eq "deploy.sh em 750"           "$(m deploy.sh)"     "750"
check    "deploy.sh executa"          test -x "$D/deploy.sh"
check_eq "privado.txt em 600"         "$(m privado.txt)"   "600"
check    "grupo equipe existe"        getent group equipe
hint     "sudo groupadd equipe"
check_eq "compartilhado/ é do grupo equipe" "$(stat -c '%G' "$D/compartilhado" 2>/dev/null)" "equipe"
hint     "sudo chgrp equipe compartilhado"
check_eq "compartilhado/ em 2770"     "$(m compartilhado)" "2770"
hint     "chmod 2770 compartilhado  (setgid)"
check    "ACL de leitura para nobody em relatorio.txt" \
         bash -c "getfacl -c '$D/relatorio.txt' 2>/dev/null | grep -qE '^user:nobody:r'"
hint     "setfacl -m u:nobody:r relatorio.txt"
check_desafio
finish
