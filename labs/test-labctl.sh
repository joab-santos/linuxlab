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
t  "iniciar 4 funciona"                              labctl iniciar 4
eq "dir aponta para ~/workspace/lab04"               "$(labctl dir)" "$HOME/workspace/lab04"
t  "a pasta do lab foi criada"                       test -d "$HOME/workspace/lab04"
eq "o lab atual foi gravado"                         "$(cat "$HOME/.linuxlab/atual")" "04-texto"
t  "aceita o nome completo do lab"                   labctl iniciar 04-texto
t  "aceita o número com zero à esquerda"             labctl iniciar 04

# regressão: iniciar num lab já começado não pode apagar o trabalho do aluno
echo meu > "$HOME/workspace/lab04/meu.txt"
labctl iniciar 4 >/dev/null 2>&1
t  "iniciar de novo preserva os arquivos do aluno"   test -f "$HOME/workspace/lab04/meu.txt"

# regressão: grep -f com arquivo vazio matava o sort do labs() com SIGPIPE
eq "progresso não escreve nada no stderr"            "$(labctl progresso 2>&1 >/dev/null)" ""
eq "banner não escreve nada no stderr"               "$(labctl banner 2>&1 >/dev/null)" ""
t  "lista marca o lab atual com ▸"                   bash -c "labctl lista | grep -q '▸.*04-texto'"

# regressão: estado fantasma quando o setup falha (workspace sem permissão)
chmod 500 "$HOME/workspace"
nt "iniciar falha se o workspace não for gravável"   labctl iniciar 1
eq "e o lab atual continua o anterior"               "$(cat "$HOME/.linuxlab/atual")" "04-texto"
chmod 700 "$HOME/workspace"

# guia
eq "iniciar abre o guia no passo 1"                  "$(cat "$HOME/.linuxlab/passo-04-texto")" "1"
labctl iniciar 4 >/dev/null 2>&1
eq "reabrir o lab não pula passo"                    "$(cat "$HOME/.linuxlab/passo-04-texto")" "1"
labctl passo >/dev/null 2>&1
eq "passo avança quando não há verify"               "$(cat "$HOME/.linuxlab/passo-04-texto")" "2"
t  "passo não avança com o verify reprovando"        bash -c "labctl passo 2>&1 | grep -q 'ainda não está feito'"
t  "e mostra a dica do passo"                       bash -c "labctl passo 2>&1 | grep -q 'top-ips.txt tem 0 linha'"
eq "a dica não vaza erro no stderr"                 "$(labctl passo 2>&1 >/dev/null)" ""
rm -rf "$HOME/workspace/lab04"
t  "passo avisa quando a pasta do lab sumiu"         bash -c "labctl passo 2>&1 | grep -q 'não existe'"

# prova
labctl iniciar 4 >/dev/null 2>&1
nt "verificar reprova o lab por fazer"               labctl verificar
LAB_WORK="$HOME/workspace/lab04" bash /opt/labs/04-texto/solve.sh
t  "verificar aprova o lab resolvido"                labctl verificar
t  "o lab entrou na lista de concluídos"             grep -qx 04-texto "$HOME/.linuxlab/concluidos"
eq "progresso contou 1"                              "$(labctl progresso | grep -o '1/[0-9]*' | head -1)" "1/$(ls -d /opt/labs/[0-9]* | wc -l)"

# resetar (sem tty não pergunta; é o caminho do painel)
echo lixo > "$HOME/workspace/lab04/lixo.txt"
labctl resetar >/dev/null 2>&1 </dev/null
nt "resetar apaga o que o aluno fez"                 test -f "$HOME/workspace/lab04/lixo.txt"
t  "resetar recria a pasta do lab"                   test -f "$HOME/workspace/lab04/acessos.log"
nt "resetar zera o guia"                             test -f "$HOME/.linuxlab/passo-04-texto"
echo guardar > "$HOME/workspace/lab04/guardar.txt"
printf 'n\n' | script -qec "labctl resetar" /dev/null >/dev/null 2>&1
t  "resetar cancelado com 'n' não apaga nada"        test -f "$HOME/workspace/lab04/guardar.txt"

# conteúdo vindo do index.json
labctl iniciar 5 >/dev/null 2>&1
t  "lab 05: lista mostra título e nível"       bash -c "labctl lista | grep -q '05-permissoes.*Permissões.*intermediário'"
t  "lab 05: brief mostra o intro.md"           bash -c "labctl brief | grep -q 'permissões erradas'"
eq "lab 05: passos lista os 6"                 "$(labctl passos | grep -c ' · ')" "6"
labctl passo >/dev/null 2>&1
eq "lab 05: passo sem verify avança"           "$(cat "$HOME/.linuxlab/passo-05-permissoes")" "2"
t  "lab 05: passo por fazer mostra a dica"     bash -c "labctl passo | grep -q 'chmod 640 relatorio.txt'"
eq "lab 05: e não avança"                      "$(cat "$HOME/.linuxlab/passo-05-permissoes")" "2"
nt "lab 05: verificar reprova por fazer"       labctl verificar
nt "lab 05: e não marca como concluído"        grep -qx 05-permissoes "$HOME/.linuxlab/concluidos"
LAB_WORK="$HOME/workspace/lab05" bash /opt/labs/05-permissoes/solve.sh
labctl passo >/dev/null 2>&1
eq "lab 05: passo feito avança"                "$(cat "$HOME/.linuxlab/passo-05-permissoes")" "3"
t  "lab 05: verificar aprova e mostra o resumo" bash -c "labctl verificar | grep -q 'Você aprendeu'"
t  "lab 05: o lab entrou nos concluídos"       grep -qx 05-permissoes "$HOME/.linuxlab/concluidos"

# numeração de 1 a 10
nt "não existe lab 0"                                labctl iniciar 0
t  "iniciar 10 funciona"                             labctl iniciar 10
eq "dir do lab 10 é lab10"                           "$(labctl dir)" "$HOME/workspace/lab10"

# migração do progresso de 00-09 para 01-10, numa pasta à parte
M="$HOME/migra"; mkdir -p "$M/.linuxlab" "$M"/workspace/lab0{0,1,3,9}
for n in 0 1 3 9; do echo "$n" > "$M/workspace/lab0$n/era"; done
echo 01-navegacao > "$M/.linuxlab/atual"
printf '00-primeiros-passos\n08-rede\n09-desafio-final\n' > "$M/.linuxlab/concluidos"
echo 3 > "$M/.linuxlab/passo-01-navegacao"; echo 1 > "$M/.linuxlab/passo-00-primeiros-passos"
estado(){ (cd "$M" && tail -n +1 .linuxlab/* workspace/*/era) | grep -v '^$' | tr '\n' ' '; }
HOME="$M" labctl migrar >/dev/null 2>&1
esperado="==> .linuxlab/atual <== 02-navegacao ==> .linuxlab/concluidos <== 01-primeiros-passos 09-rede 10-desafio-final ==> .linuxlab/passo-01-primeiros-passos <== 1 ==> .linuxlab/passo-02-navegacao <== 3 ==> workspace/lab01/era <== 0 ==> workspace/lab02/era <== 1 ==> workspace/lab04/era <== 3 ==> workspace/lab10/era <== 9 "
eq "migrar converte progresso e pastas"              "$(estado)" "$esperado"
HOME="$M" labctl migrar >/dev/null 2>&1
eq "migrar de novo não muda nada"                    "$(estado)" "$esperado"

printf '\n  %d ok, %d falha(s)\n\n' "$ok" "$bad"
[ "$bad" -eq 0 ]
