#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D/inbox"
for i in $(seq -w 1 7); do echo "log de servico $i" > "$D/inbox/servico-$i.log"; done
for i in $(seq -w 1 5); do echo "nota $i"           > "$D/inbox/nota-$i.txt";    done
for i in 1 2 3;          do printf 'id,valor\n1,10\n' > "$D/inbox/dados-$i.csv"; done
: > "$D/inbox/vazio-a.log"
: > "$D/inbox/vazio-b.txt"
