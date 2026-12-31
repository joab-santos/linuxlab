#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
mkdir -p organizado/logs organizado/textos organizado/dados
mv inbox/*.log organizado/logs/
mv inbox/*.txt organizado/textos/
mv inbox/*.csv organizado/dados/
find organizado -type f -size 0 -delete
ln -sfn organizado/logs logs-atalho
cp -r organizado/dados backup-dados
ln organizado/dados/dados-1.csv dados-link.csv
