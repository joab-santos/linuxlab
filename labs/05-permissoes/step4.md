Em `2770`, o `2` é o setgid: arquivos criados dentro herdam o GRUPO
do diretório — é assim que uma equipe compartilha pasta.
Você não está no grupo `equipe`, então esse chmod também pede sudo:

    sudo chmod 2770 compartilhado
    ls -ld compartilhado     # repare no 's' no lugar do 'x' do grupo
