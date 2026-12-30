### 1 · Veja a bagunça

      cd ~/workspace/lab02
      ls -la inbox | head
      ls inbox | wc -l

  São três extensões misturadas: `.log`, `.txt` e `.csv`.

### 2 · Crie a estrutura

  `mkdir -p` cria a árvore inteira e não reclama se já existir:

      mkdir -p organizado/logs organizado/textos organizado/dados

  Atalho do bash (expansão de chaves):

      mkdir -p organizado/{logs,textos,dados}

@check: test -d organizado/logs && test -d organizado/textos && test -d organizado/dados

### 3 · Mova pela extensão

  O `*` é expandido pelo shell ANTES do `mv` rodar:

      mv inbox/*.log organizado/logs/

  Faça o mesmo para `.txt` e `.csv`. Confira com `ls inbox` — tem que
  ficar vazia.

@check: [ "$(find inbox -type f | wc -l)" = 0 ]
@dica: ainda sobraram $(find inbox -type f 2>/dev/null | wc -l) arquivo(s) na inbox

### 4 · Apague os arquivos vazios

  Arquivos de 0 byte vieram junto. O `find` acha e apaga de uma vez:

      find organizado -type f -size 0          # primeiro OLHE
      find organizado -type f -size 0 -delete  # depois apague

  Regra de ouro: rode o `find` sem `-delete` antes.

@check: [ "$(find organizado -type f -size 0 | wc -l)" = 0 ]

### 5 · Link simbólico

  Um atalho que aponta para outro caminho:

      ln -s organizado/logs logs-atalho
      ls -l logs-atalho      # mostra  logs-atalho -> organizado/logs
      ls logs-atalho/        # lista o conteúdo do destino

@check: test -L logs-atalho && [ "$(readlink -f logs-atalho)" = "$(readlink -f organizado/logs)" ]
@dica: logs-atalho: $(test -L logs-atalho && echo aponta para [$(readlink logs-atalho)] || echo ainda nao existe)

### 6 · Cópia recursiva

  `-r` copia o diretório inteiro (link simbólico NÃO é cópia):

      cp -r organizado/dados backup-dados
      ls backup-dados

@check: [ "$(find backup-dados -maxdepth 1 -name '*.csv' | wc -l)" = 3 ]

### ⚑ Desafio · link simbólico não é a única opção

  Você fez um link SIMBÓLICO: um atalho que guarda um caminho e morre
  se o destino sumir. Existe o HARD LINK: outro nome para o MESMO
  arquivo no disco, mesmo inode, e o conteúdo só some quando o último
  nome é apagado.

  Crie `dados-link.csv` (em lab02) como hard link de
  `organizado/dados/dados-1.csv` e prove com `ls -li` que o inode é o
  mesmo. Pista única: é o `ln` sem o `-s`.

@check: [ "$(stat -c %i dados-link.csv 2>/dev/null)" = "$(stat -c %i organizado/dados/dados-1.csv)" ]
@dica: inodes: dados-link.csv [$(stat -c %i dados-link.csv 2>/dev/null || echo sem-arquivo)] × dados-1.csv [$(stat -c %i organizado/dados/dados-1.csv)] — num hard link eles são iguais
