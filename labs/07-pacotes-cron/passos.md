### 1 · Instale um pacote

  O apt precisa primeiro baixar a lista de pacotes do repositório:

      sudo apt-get update
      sudo apt-get install -y cowsay
      cowsay oi

  Deu "command not found"? No Ubuntu o cowsay é instalado em
  `/usr/games`, que não está no seu PATH:

      /usr/games/cowsay oi
      export PATH="$PATH:/usr/games"

@check: command -v cowsay >/dev/null || [ -x /usr/games/cowsay ]

### 2 · O script de coleta

  `/proc/loadavg` é um arquivo virtual com a carga do sistema; o
  primeiro número é a média de 1 minuto:

      cat /proc/loadavg
      cut -d' ' -f1 /proc/loadavg
      date -Is

  Crie `~/workspace/lab07/coleta.sh` que ANEXA (`>>`, nunca `>`) uma
  linha `<data ISO> carga=<numero>` em `metricas.log`, e dê
  `chmod +x` nele. Use caminho ABSOLUTO do log: o cron roda o script
  de outro diretório.

@check: test -x coleta.sh

### 3 · Rode na mão primeiro

  Antes de agendar, prove que funciona:

      ./coleta.sh
      cat metricas.log

  Depurar cron é chato; depurar script é fácil. Sempre nessa ordem.

@check: tail -1 metricas.log 2>/dev/null | grep -qE '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9:+-]+ carga=[0-9.]+$'

### 4 · Agende no crontab

      crontab -e        # abre o editor
      crontab -l        # lista o que está agendado

  Uma linha, cinco campos: minuto hora dia mês dia-da-semana.
  `*` = todos. De minuto em minuto fica:

      * * * * * /home/learner/workspace/lab07/coleta.sh

@check: crontab -l 2>/dev/null | grep -v '^#' | grep coleta.sh | grep -qE '^\*(/1)? '

### 5 · Ligue o cron e espere

  Em container o cron não sobe sozinho:

      sudo service cron start
      service cron status
      sleep 70; cat metricas.log

  Chegou linha nova sem você rodar nada? Está agendado de verdade.

@check: pgrep -x cron >/dev/null && [ "$(wc -l < metricas.log 2>/dev/null)" -ge 2 ]

### ⚑ Desafio · o que exatamente foi instalado

  `apt-get install` é só a porta da frente. Quem sabe de verdade o que
  está instalado é o dpkg. Descubra a VERSÃO exata do cowsay nesta
  máquina e grave só ela (ex.: `3.03+dfsg2-8`, sem o rótulo
  "Version:") em `versao.txt`.

  Pistas: `dpkg -s cowsay`, `apt-cache policy cowsay`, e o `awk` para
  pegar o segundo campo da linha certa.

@check: [ -s versao.txt ] && dpkg -s cowsay 2>/dev/null | grep -qx "Version: $(tr -d '[:space:]' < versao.txt)"
