### 1 · Onde você está

  Todo caminho começa na raiz `/`. Entre no diretório do lab e olhe:

      cd ~/workspace/lab01
      pwd
      ls -la

  `ls -la`: o `-l` mostra dono/permissões, o `-a` mostra os OCULTOS
  (nomes começando com ponto). Guarde isso: tem coisa escondida aqui.

### 2 · Veja a árvore inteira

      tree -a
      tree -a -L 2        # só dois níveis

  Repare no diretório `.oculto` — ele não aparece sem o `-a`.

### 3 · Tarefa 1 · achar a chave.txt

  `find` percorre tudo a partir de um ponto:

      find . -name chave.txt          # caminho relativo
      find ~/workspace/lab01 -name chave.txt    # caminho ABSOLUTO

  O `>` grava a saída do comando num arquivo em vez de mostrá-la na
  tela (é o que você treinou no lab 00 — `labctl iniciar 0` se ainda
  não fez). Escreva o caminho absoluto no arquivo de resposta:

      find ~/workspace/lab01 -name chave.txt > resposta-1.txt
      cat resposta-1.txt

@check: [ "$(tr -d '[:space:]' 2>/dev/null < resposta-1.txt)" = "$(find "$PWD" -name chave.txt | head -1)" ]
@dica: resposta-1.txt está com [$(cat resposta-1.txt 2>/dev/null)] — o caminho tem que ser absoluto (começar com /)

### 4 · Tarefa 2 · contar diretórios

  `find` filtra por tipo e conta com `wc -l`:

      find . -mindepth 1 -type d | wc -l

  `-type d` = só diretórios · `-mindepth 1` = não conta o próprio lab01.
  Mande o número para o arquivo com `>`.

@check: [ "$(tr -d '[:space:]' 2>/dev/null < resposta-2.txt)" = "$(find . -mindepth 1 -type d | wc -l)" ]
@dica: você respondeu [$(cat resposta-2.txt 2>/dev/null)]; conte de novo, sem esquecer os diretórios ocultos

### 5 · Tarefa 3 · contar os .txt originais

  Mesma ideia, agora com `-type f` e um padrão de nome. Os arquivos que
  VOCÊ criou não contam, então exclua-os com `!`:

      find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' | wc -l

@check: [ "$(tr -d '[:space:]' 2>/dev/null < resposta-3.txt)" = "$(find . -type f -name '*.txt' ! -name 'resposta-*' ! -name 'segredo.txt' | wc -l)" ]
@dica: você respondeu [$(cat resposta-3.txt 2>/dev/null)]; tire da conta os arquivos que você mesmo criou

### 6 · Tarefa 4 · copiar o conteúdo

  `cp origem destino` copia o arquivo; `cat` mostra o conteúdo.
  Use o caminho que você descobriu no passo 3.

      cp "$(find ~/workspace/lab01 -name chave.txt)" segredo.txt
      cat segredo.txt

@check: cmp -s segredo.txt "$(find "$PWD" -name chave.txt | head -1)"

### ⚑ Desafio · reúna os .txt originais

  Sem passo a passo agora. Crie `~/workspace/todos-txt/` — FORA do
  lab01, para não estragar as contagens que você acabou de fazer — e
  copie para dentro dele os 4 arquivos `.txt` ORIGINAIS do lab, em
  qualquer profundidade (suas respostas e o segredo.txt ficam de fora).

  Pista única: `find` sabe executar um comando em cada achado, com
  `-exec cp {} destino/ \;`

@check: [ "$(ls ../todos-txt 2>/dev/null | sort | tr '\n' ' ')" = "chave.txt jan.txt mar.txt notas.txt " ]
@dica: em ~/workspace/todos-txt tem [$(ls ../todos-txt 2>/dev/null | tr '\n' ' ')] e faltam os 4 .txt originais do lab
