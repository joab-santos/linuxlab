  LAB 04 · Permissões

  Em ~/workspace/lab04 os arquivos estão com permissões erradas.

  Tarefas
    1. relatorio.txt  -> 640  (dono rw, grupo r, outros nada)
    2. deploy.sh      -> 750  e precisa EXECUTAR
    3. privado.txt    -> 600
    4. Crie o grupo  equipe  (use sudo) e faça o diretório
       compartilhado/ pertencer a ele com permissão 2770
       (o 2 = setgid: novos arquivos herdam o grupo; o chmod do
        setgid também pede sudo, pois você não está no grupo)
    5. Dê permissão de LEITURA ao usuário  nobody  em relatorio.txt
       usando ACL, sem mudar o modo 640.

  Comandos úteis   chmod · chown · chgrp · groupadd · stat -c '%a %U %G' ·
                   setfacl -m u:nobody:r · getfacl · umask

  No fim do guia (labctl passo) tem um DESAFIO — ele também conta na
  correção do labctl verificar.
