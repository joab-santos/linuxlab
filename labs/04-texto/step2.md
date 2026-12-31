O combo clássico: extrair → ordenar → contar repetidos → ordenar pela
contagem → cortar. Monte por partes, olhando cada etapa:

    awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3

`uniq -c` só junta linhas IGUAIS e VIZINHAS — por isso o `sort` antes.
Sobrou a contagem na frente; tire-a com outro `awk '{print $2}'` e
mande para `top-ips.txt`.
