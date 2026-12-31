#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

instalado(){ command -v cowsay || [ -x /usr/games/cowsay ]; }
check "cowsay instalado" instalado
hint  "sudo apt-get update && sudo apt-get install -y cowsay  (ele cai em /usr/games)"
finish
