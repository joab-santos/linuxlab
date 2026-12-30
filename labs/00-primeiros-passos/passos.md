### 1 · O que é essa tela

  Aquela linha onde o cursor pisca é o PROMPT. Ele diz quem você é,
  em que máquina está e em que diretório:

    learner@linuxlab:~/workspace$

  Você digita um comando, aperta ENTER, o computador responde. Só isso.
  Experimente o mais inofensivo de todos:

      whoami
      date

  Três teclas que salvam vidas, use agora:
  TAB completa nomes pela metade · SETA PRA CIMA repete o comando
  anterior · CTRL+C cancela um comando que travou.

### 2 · Onde eu estou e o que tem aqui

      pwd
      ls
      ls -l

  `pwd` = print working directory, o diretório onde você está agora.
  `ls` lista o que tem nele; com `-l` mostra tamanho e data.

  O `~` é um apelido para a sua pasta pessoal, `/home/learner`.
  Entre no diretório do lab e confirme onde você parou:

      cd ~/workspace/lab00
      pwd

### 3 · Subir, descer, voltar

      cd ..        # sobe um nível
      pwd
      cd -         # volta para onde você estava
      cd           # sem nada: vai direto pra sua pasta pessoal
      cd ~/workspace/lab00

  `.` é "aqui" e `..` é "o diretório de cima". Caminho que começa com
  `/` é ABSOLUTO (vale de qualquer lugar); sem a barra é RELATIVO
  (depende de onde você está).

### 4 · Ler um arquivo

  O setup deixou dois arquivos aqui. Olhe:

      ls
      cat leia-me.txt

  `cat` despeja o arquivo inteiro na tela. Para arquivos grandes use
  `less arquivo` e saia apertando `q`.

### 5 · Criar o seu primeiro arquivo

  `echo` só repete na tela o que você mandar:

      echo eu uso linux

  O `>` pega essa saída e GRAVA num arquivo em vez de mostrar:

      echo eu uso linux > teste.txt
      cat teste.txt

  Atenção: `>` SOBRESCREVE o arquivo inteiro. Para ACRESCENTAR uma
  linha no fim, use `>>`:

      echo segunda linha >> teste.txt
      cat teste.txt

  Esse par `>` e `>>` é a base de tudo que vem nos próximos labs.

@check: [ -f teste.txt ]

### 6 · Tarefa 1 e 2 · uma pasta e um perfil

  `mkdir` cria diretório. Crie o `sobre-mim` e entre nele para
  descobrir o caminho absoluto dele:

      mkdir sobre-mim
      cd sobre-mim
      pwd

  Agora o `perfil.txt`, com três linhas EXATAS: a primeira com `>`,
  as outras duas com `>>`. A terceira linha é o caminho que o `pwd`
  acabou de mostrar:

      echo eu uso linux > perfil.txt
      echo o terminal nao morde >> perfil.txt
      echo <cole aqui o caminho> >> perfil.txt
      cat perfil.txt

  Errou uma linha? Refaça o arquivo do zero com `>` na primeira.
  Depois volte: `cd ..`

@check: [ "$(cat sobre-mim/perfil.txt 2>/dev/null)" = "$(printf 'eu uso linux\no terminal nao morde\n%s' "$PWD/sobre-mim")" ]
@dica: seu perfil.txt tem $(wc -l < sobre-mim/perfil.txt 2>/dev/null || echo 0) linha(s), precisa de 3 — e a 3ª é exatamente o que o pwd mostra dentro de sobre-mim

### 7 · Tarefa 3 e 4 · apagar e criar vazio

  `rm` apaga. **Não existe lixeira**: o que você apaga, some.

      rm lixo.txt
      ls

  `touch` cria um arquivo vazio (ou só atualiza a data, se já existir):

      touch vazio.txt
      ls -l vazio.txt

@check: [ ! -e lixo.txt ] && [ -f vazio.txt ] && [ ! -s vazio.txt ]
@dica: lixo.txt ainda existe? [$(test -e lixo.txt && echo sim || echo nao)] · vazio.txt já existe? [$(test -e vazio.txt && echo sim || echo nao)]

### 8 · Tarefa 5 · leia e responda

  Veja de novo o que está escrito no `leia-me.txt` e grave SÓ a
  palavra secreta num arquivo chamado `resposta.txt`:

      cat leia-me.txt
      echo <a palavra> > resposta.txt
      cat resposta.txt

  É assim que os próximos labs vão pedir as respostas.

@check: [ "$(tr -d '[:space:]' 2>/dev/null < resposta.txt)" = pinguim ]
@dica: resposta.txt está com [$(cat resposta.txt 2>/dev/null)] — a palavra está escrita dentro do leia-me.txt

### 9 · Escrever sem o echo, e pedir ajuda

  Para textos maiores existe o editor `nano`:

      nano bloco.txt

  Digite qualquer coisa, salve com CTRL+O e ENTER, saia com CTRL+X.
  As teclas aparecem no rodapé: `^` quer dizer CTRL.

  E quando não souber um comando, pergunte a ele mesmo:

      ls --help
      man ls        # manual completo; saia com q

### ⚑ Desafio · o > serve para qualquer comando

  Até agora você gravou só o que o `echo` falou. Mas o `>` grava a
  saída de QUALQUER comando — é isso que o lab 01 vai cobrar.

  Monte `relatorio.txt` dentro de lab00 com, nesta ordem:

    · na primeira linha, o caminho do diretório atual
    · em seguida, a lista de arquivos do diretório

  Dois comandos, nenhum editor. Pista única: um usa `>`, o outro `>>`.

@check: [ "$(head -1 relatorio.txt 2>/dev/null)" = "$PWD" ] && for f in sobre-mim resposta.txt vazio.txt; do tail -n +2 relatorio.txt | grep -qxF "$f" || exit 1; done
@dica: a 1ª linha precisa ser o caminho da pasta; hoje está [$(head -1 relatorio.txt 2>/dev/null)]
