Em `~/workspace/lab04` os arquivos estão com permissões erradas.

Tarefas:

1. `relatorio.txt` em 640 (dono rw, grupo r, outros nada)
2. `deploy.sh` em 750, e precisa EXECUTAR
3. `privado.txt` em 600
4. Crie o grupo `equipe` (use sudo) e faça o diretório `compartilhado/`
   pertencer a ele com permissão 2770. O 2 é o setgid: novos arquivos
   herdam o grupo. O chmod do setgid também pede sudo, pois você não
   está no grupo.
5. Dê permissão de LEITURA ao usuário `nobody` em `relatorio.txt`
   usando ACL, sem mudar o modo 640.

Comandos úteis:

    chmod · chown · chgrp · groupadd · stat -c '%a %U %G'
    setfacl -m u:nobody:r · getfacl · umask

O último passo é um DESAFIO, e ele também conta na correção.
