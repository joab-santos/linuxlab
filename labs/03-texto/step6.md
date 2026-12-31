Gere `resumo.csv` com a contagem de CADA status que aparece no log,
em CSV, ordenado por status, com cabeçalho:

    status,quantidade
    200,247
    301,...

Tudo num pipeline só, sem editor. Você já tem todas as peças:
`awk` para o campo, `sort | uniq -c` para contar, `awk` de novo para
trocar " 247 200" por "200,247".
