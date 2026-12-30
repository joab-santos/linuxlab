#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D"
echo 'A palavra secreta deste laboratorio e: pinguim' > "$D/leia-me.txt"
echo 'isto aqui nao serve pra nada, pode apagar' > "$D/lixo.txt"
