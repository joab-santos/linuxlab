#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cd "$LAB_WORK"
echo eu uso linux > teste.txt
mkdir -p sobre-mim
echo eu uso linux > sobre-mim/perfil.txt
echo o terminal nao morde >> sobre-mim/perfil.txt
echo "$PWD/sobre-mim" >> sobre-mim/perfil.txt
rm -f lixo.txt
touch vazio.txt
echo pinguim > resposta.txt
# desafio: o > grava a saída de qualquer comando
pwd > relatorio.txt
ls >> relatorio.txt
