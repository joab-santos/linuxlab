#!/usr/bin/env bash
# Testes do labctl em si (os labs são testados pelo selftest.sh).
#   docker compose exec -u learner linuxlab bash /opt/labs/test-labctl.sh
# Usa um HOME descartável: não encosta no seu progresso.
export HOME=$(mktemp -d /tmp/labctl-test.XXXXXX)
trap 'chmod -R u+w "$HOME" 2>/dev/null; rm -rf "$HOME"' EXIT
cd "$HOME" || exit 1
ok=0; bad=0

t(){ # t "descrição" comando...   (passa se o comando sair 0)
  local d="$1"; shift
  if "$@" >/dev/null 2>&1; then ok=$((ok+1)); printf '  \e[32mok\e[0m    %s\n' "$d"
  else bad=$((bad+1)); printf '  \e[31mFALHA\e[0m %s\n' "$d"; fi
}
nt(){ # igual, mas o comando TEM que falhar
  local d="$1"; shift
  if "$@" >/dev/null 2>&1; then bad=$((bad+1)); printf '  \e[31mFALHA\e[0m %s\n' "$d"
  else ok=$((ok+1)); printf '  \e[32mok\e[0m    %s\n' "$d"; fi
}
eq(){ # eq "descrição" "obtido" "esperado"
  if [ "$2" = "$3" ]; then ok=$((ok+1)); printf '  \e[32mok\e[0m    %s\n' "$1"
  else bad=$((bad+1)); printf '  \e[31mFALHA\e[0m %s\n     esperado: [%s]\n     obtido  : [%s]\n' "$1" "$3" "$2"; fi
}

printf '\n  Testes do labctl (HOME=%s)\n\n' "$HOME"

nt "dir falha quando nenhum lab foi iniciado"        labctl dir
nt "iniciar recusa lab inexistente"                  labctl iniciar 99
t  "iniciar 3 funciona"                              labctl iniciar 3
eq "dir aponta para ~/workspace/lab03"               "$(labctl dir)" "$HOME/workspace/lab03"
t  "a pasta do lab foi criada"                       test -d "$HOME/workspace/lab03"
eq "o lab atual foi gravado"                         "$(cat "$HOME/.linuxlab/atual")" "03-texto"
t  "aceita o nome completo do lab"                   labctl iniciar 03-texto
t  "aceita o número com zero à esquerda"             labctl iniciar 03

# regressão: iniciar num lab já começado não pode apagar o trabalho do aluno
echo meu > "$HOME/workspace/lab03/meu.txt"
labctl iniciar 3 >/dev/null 2>&1
t  "iniciar de novo preserva os arquivos do aluno"   test -f "$HOME/workspace/lab03/meu.txt"

# regressão: grep -f com arquivo vazio matava o sort do labs() com SIGPIPE
eq "progresso não escreve nada no stderr"            "$(labctl progresso 2>&1 >/dev/null)" ""
eq "banner não escreve nada no stderr"               "$(labctl banner 2>&1 >/dev/null)" ""
t  "lista marca o lab atual com ▸"                   bash -c "labctl lista | grep -q '▸.*03-texto'"

# regressão: estado fantasma quando o setup falha (workspace sem permissão)
chmod 500 "$HOME/workspace"
nt "iniciar falha se o workspace não for gravável"   labctl iniciar 1
eq "e o lab atual continua o anterior"               "$(cat "$HOME/.linuxlab/atual")" "03-texto"
chmod 700 "$HOME/workspace"

# guia
eq "iniciar abre o guia no passo 1"                  "$(cat "$HOME/.linuxlab/passo-03-texto")" "1"
labctl iniciar 3 >/dev/null 2>&1
eq "reabrir o lab não pula passo"                    "$(cat "$HOME/.linuxlab/passo-03-texto")" "1"
labctl passo >/dev/null 2>&1
eq "passo avança quando não há verify"               "$(cat "$HOME/.linuxlab/passo-03-texto")" "2"
t  "passo não avança com o verify reprovando"        bash -c "labctl passo 2>&1 | grep -q 'ainda não está feito'"
t  "e mostra a dica do passo"                       bash -c "labctl passo 2>&1 | grep -q 'top-ips.txt tem 0 linha'"
eq "a dica não vaza erro no stderr"                 "$(labctl passo 2>&1 >/dev/null)" ""
rm -rf "$HOME/workspace/lab03"
t  "passo avisa quando a pasta do lab sumiu"         bash -c "labctl passo 2>&1 | grep -q 'não existe'"

# prova
labctl iniciar 3 >/dev/null 2>&1
nt "verificar reprova o lab por fazer"               labctl verificar
LAB_WORK="$HOME/workspace/lab03" bash /opt/labs/03-texto/solve.sh
t  "verificar aprova o lab resolvido"                labctl verificar
t  "o lab entrou na lista de concluídos"             grep -qx 03-texto "$HOME/.linuxlab/concluidos"
eq "progresso contou 1"                              "$(labctl progresso | grep -o '1/[0-9]*' | head -1)" "1/$(ls -d /opt/labs/[0-9]* | wc -l)"

# resetar (sem tty não pergunta; é o caminho do painel)
echo lixo > "$HOME/workspace/lab03/lixo.txt"
labctl resetar >/dev/null 2>&1 </dev/null
nt "resetar apaga o que o aluno fez"                 test -f "$HOME/workspace/lab03/lixo.txt"
t  "resetar recria a pasta do lab"                   test -f "$HOME/workspace/lab03/acessos.log"
nt "resetar zera o guia"                             test -f "$HOME/.linuxlab/passo-03-texto"
echo guardar > "$HOME/workspace/lab03/guardar.txt"
printf 'n\n' | script -qec "labctl resetar" /dev/null >/dev/null 2>&1
t  "resetar cancelado com 'n' não apaga nada"        test -f "$HOME/workspace/lab03/guardar.txt"

# conteúdo vindo do index.json
labctl iniciar 4 >/dev/null 2>&1
t  "lab 04: lista mostra título e nível"       bash -c "labctl lista | grep -q '04-permissoes.*Permissões.*intermediário'"
t  "lab 04: brief mostra o intro.md"           bash -c "labctl brief | grep -q 'permissões erradas'"
eq "lab 04: passos lista os 6"                 "$(labctl passos | grep -c ' · ')" "6"
labctl passo >/dev/null 2>&1
eq "lab 04: passo sem verify avança"           "$(cat "$HOME/.linuxlab/passo-04-permissoes")" "2"
t  "lab 04: passo por fazer mostra a dica"     bash -c "labctl passo | grep -q 'chmod 640 relatorio.txt'"
eq "lab 04: e não avança"                      "$(cat "$HOME/.linuxlab/passo-04-permissoes")" "2"
nt "lab 04: verificar reprova por fazer"       labctl verificar
nt "lab 04: e não marca como concluído"        grep -qx 04-permissoes "$HOME/.linuxlab/concluidos"
LAB_WORK="$HOME/workspace/lab04" bash /opt/labs/04-permissoes/solve.sh
labctl passo >/dev/null 2>&1
eq "lab 04: passo feito avança"                "$(cat "$HOME/.linuxlab/passo-04-permissoes")" "3"
t  "lab 04: verificar aprova e mostra o resumo" bash -c "labctl verificar | grep -q 'Você aprendeu'"
t  "lab 04: o lab entrou nos concluídos"       grep -qx 04-permissoes "$HOME/.linuxlab/concluidos"

printf '\n  %d ok, %d falha(s)\n\n' "$ok" "$bad"
[ "$bad" -eq 0 ]
