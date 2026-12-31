#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check    "grupo equipe existe" getent group equipe
hint     "sudo groupadd equipe"
check_eq "compartilhado/ é do grupo equipe" "$(stat -c '%G' compartilhado 2>/dev/null)" "equipe"
hint     "sudo chgrp equipe compartilhado"
finish
