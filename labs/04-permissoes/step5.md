O modo só fala de dono/grupo/outros. Para liberar UM usuário
específico sem mexer nisso, use ACL:

    setfacl -m u:nobody:r relatorio.txt
    getfacl relatorio.txt
    ls -l relatorio.txt      # o '+' no fim indica que há ACL
