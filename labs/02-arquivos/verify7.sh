#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

inode(){ stat -c %i "$1" 2>/dev/null || echo sem-arquivo; }
hardlink(){ [ ! -L dados-link.csv ] && [ dados-link.csv -ef organizado/dados/dados-1.csv ]; }
check "dados-link.csv é hard link de dados-1.csv" hardlink
hint  "inodes: dados-link.csv [$(inode dados-link.csv)] × dados-1.csv [$(inode organizado/dados/dados-1.csv)] — num hard link eles são iguais"
finish
