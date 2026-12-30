### 1 · Veja o que está rodando

      cd ~/workspace/lab05
      ps -ef | head
      pgrep -af travado.sh
      pgrep -af 'sleep 7777'

  `ps -ef` lista tudo; `pgrep -af PADRAO` acha pelo nome e mostra a
  linha de comando inteira (`-f`) com o PID na frente (`-a`).

### 2 · Tarefa 1 · anote o PID

  O PID é a identidade do processo. Grave só o número:

      pgrep -f travado.sh > pid-travado.txt
      cat pid-travado.txt

@check: [ -s pid-travado.txt ] && [ "$(tr -d '[:space:]' < pid-travado.txt)" -gt 1 ]

### 3 · Tarefa 2 · encerre o travado.sh

  `kill` manda um SINAL. O padrão é TERM (15), "feche com educação";
  `-9` (KILL) é o tiro na nuca, sem chance de limpar nada.

      kill "$(cat pid-travado.txt)"      # ou: pkill -f travado.sh
      pgrep -af travado.sh               # não deve sobrar nada

  Ele está dormindo em `sleep 5`, então pode demorar alguns segundos
  para sumir de verdade — isso é normal.

@check: ! pgrep -f "[t]ravado.sh" >/dev/null

### 4 · Tarefa 3 · um processo que sobrevive ao shell

  Fechou o terminal, o shell manda SIGHUP nos filhos e eles morrem.
  `nohup` ignora o HUP, `&` joga para segundo plano:

      nohup sleep 4242 >/dev/null 2>&1 &
      jobs
      disown          # tira da lista de jobs do shell

@check: pgrep -f "sleep [4]242" >/dev/null

### 5 · Tarefa 3 · grave o PID dele

  `$!` é o PID do último processo em segundo plano; se já perdeu,
  descubra de novo com pgrep:

      pgrep -f 'sleep 4242' > pid-sleep.txt

@check: [ "$(tr -d '[:space:]' 2>/dev/null < pid-sleep.txt)" = "$(pgrep -f 'sleep [4]242' | head -1)" ]

### 6 · Tarefa 4 · congele sem matar

  SIGSTOP pausa o processo (estado **T**); SIGCONT continua. Nada se
  perde, ele só para de receber CPU:

      kill -STOP "$(pgrep -f 'sleep 7777')"
      ps -o pid,stat,cmd -p "$(pgrep -f 'sleep 7777')"

@check: [[ $(ps -o stat= -p "$(pgrep -f 'sleep [7]777' | head -1)" 2>/dev/null) == T* ]]

### 7 · Tarefa 5 · quem come mais memória

  RSS é a memória realmente residente na RAM:

      ps -eo comm,rss --sort=-rss | head
      ps -eo comm= --sort=-rss | head -1 > top-mem.txt

@check: [ -s top-mem.txt ] && ps -eo comm= --sort=-rss | head -3 | tr -d '[:blank:]' | grep -qxF -- "$(tr -d '[:space:]' < top-mem.txt)"

### ⚑ Desafio · prioridade

  Processo também tem prioridade: o "nice" vai de -20 (prioridade
  máxima, só root) a 19 (a mais baixa, "eu cedo a vez a todo mundo").

  Suba um `sleep 9999` em segundo plano com o nice MÁXIMO de 19,
  grave o PID dele em `desafio.txt` e confirme com
  `ps -o pid,ni,cmd -p <PID>`. Pista única: o comando se chama `nice`.

@check: [ "$(ps -o ni= -p "$(tr -d '[:space:]' 2>/dev/null < desafio.txt)" 2>/dev/null | tr -d ' ')" = 19 ]
