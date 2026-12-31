Até agora você só CONFIGUROU o setgid. Agora mostre o efeito dele:
crie o arquivo `compartilhado/nota.txt` usando `sudo` (ou seja, como
root, que não tem nada a ver com o grupo `equipe`) e verifique o
grupo dono do arquivo com `ls -l`.

Se o setgid estiver certo, o arquivo nasce do grupo `equipe` mesmo
tendo sido criado pelo root. É esse o ponto de uma pasta de equipe.
