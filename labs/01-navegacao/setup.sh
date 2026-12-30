#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D"
mkdir -p "$D"/projetos/{alpha,beta,gama}/{src,docs}
mkdir -p "$D"/projetos/beta/docs/.oculto
mkdir -p "$D"/arquivo/{2024,2025}/relatorios
echo "o segredo esta nos detalhes" > "$D/projetos/beta/docs/.oculto/chave.txt"
echo 'int main(void){return 0;}' > "$D/projetos/alpha/src/main.c"
echo 'print("oi")'               > "$D/projetos/beta/src/app.py"
echo '# leiame'                  > "$D/projetos/gama/docs/leiame.md"
echo 'relatorio de janeiro'      > "$D/arquivo/2024/relatorios/jan.txt"
echo 'relatorio de marco'        > "$D/arquivo/2025/relatorios/mar.txt"
echo 'notas soltas'              > "$D/arquivo/notas.txt"
