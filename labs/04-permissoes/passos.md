### 1 · Leia as permissões atuais

      cd ~/workspace/lab04
      ls -l
      stat -c '%a %U %G %n' *

  `rw-r-----` = dono lê/escreve, grupo lê, outros nada = **640**.
  Some: r=4, w=2, x=1. Está tudo errado de propósito.

### 2 · Arrume os três modos

      chmod 640 relatorio.txt
      chmod 750 deploy.sh
      chmod 600 privado.txt
      stat -c '%a %n' relatorio.txt deploy.sh privado.txt

  Teste que o script roda agora: `./deploy.sh`

@check: [ "$(stat -c '%a' relatorio.txt)" = 640 ] && [ "$(stat -c '%a' deploy.sh)" = 750 ] && [ "$(stat -c '%a' privado.txt)" = 600 ]

### 3 · Crie o grupo e dê a pasta a ele

  Criar grupo mexe no sistema, então precisa de sudo:

      sudo groupadd equipe
      getent group equipe
      sudo chgrp equipe compartilhado
      ls -ld compartilhado

@check: getent group equipe >/dev/null && [ "$(stat -c '%G' compartilhado)" = equipe ]

### 4 · setgid: o 4º dígito

  Em `2770`, o `2` é o setgid: arquivos criados dentro herdam o GRUPO
  do diretório — é assim que uma equipe compartilha pasta.
  Você não está no grupo `equipe`, então esse chmod também pede sudo:

      sudo chmod 2770 compartilhado
      ls -ld compartilhado     # repare no 's' no lugar do 'x' do grupo

@check: [ "$(stat -c '%a' compartilhado)" = 2770 ]

### 5 · ACL: exceção sem mudar o modo

  O modo só fala de dono/grupo/outros. Para liberar UM usuário
  específico sem mexer nisso, use ACL:

      setfacl -m u:nobody:r relatorio.txt
      getfacl relatorio.txt
      ls -l relatorio.txt      # o '+' no fim indica que há ACL

@check: getfacl -c relatorio.txt 2>/dev/null | grep -qE '^user:nobody:r'

### ⚑ Desafio · prove que o setgid funciona

  Até agora você só CONFIGUROU o setgid. Agora mostre o efeito dele:
  crie o arquivo `compartilhado/nota.txt` usando `sudo` (ou seja, como
  root, que não tem nada a ver com o grupo `equipe`) e verifique o
  grupo dono do arquivo com `ls -l`.

  Se o setgid estiver certo, o arquivo nasce do grupo `equipe` mesmo
  tendo sido criado pelo root. É esse o ponto de uma pasta de equipe.

@check: [ "$(stat -c '%G' compartilhado/nota.txt 2>/dev/null)" = equipe ]
