### 1 · Conheça o arquivo

      cd ~/workspace/lab03
      wc -l acessos.log
      head -3 acessos.log

  Cada linha tem campos separados por espaço. O `awk` numera a partir
  de 1 — confira quem é quem:

      head -1 acessos.log | awk '{print "1="$1, "6="$6, "8="$8, "9="$9}'

  $1 = IP · $6 = caminho · $8 = status · $9 = bytes.

### 2 · Tarefa 1 · os 3 IPs que mais pedem

  O combo clássico: extrair → ordenar → contar repetidos → ordenar pela
  contagem → cortar. Monte por partes, olhando cada etapa:

      awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3

  `uniq -c` só junta linhas IGUAIS e VIZINHAS — por isso o `sort` antes.
  Sobrou a contagem na frente; tire-a com outro `awk '{print $2}'` e
  mande para `top-ips.txt`.

@check: [ -s top-ips.txt ] && [ "$(sed -e 's/[[:space:]]*$//' -e '/^$/d' top-ips.txt)" = "$(awk '{print $1}' acessos.log | sort | uniq -c | sort -rn | head -3 | awk '{print $2}')" ]
@dica: top-ips.txt tem $(wc -l < top-ips.txt 2>/dev/null || echo 0) linha(s) e precisa de 3, só o IP em cada uma

### 3 · Tarefa 2 · quantos 404

  Duas formas de filtrar:

      grep -c ' 404 ' acessos.log        # frágil: casa em qualquer campo
      awk '$8==404' acessos.log | wc -l  # preciso: só o campo 8

  Prefira a segunda e grave em `erros.txt`.

@check: [ "$(tr -d '[:space:]' 2>/dev/null < erros.txt)" = "$(awk '$8==404' acessos.log | wc -l)" ]
@dica: erros.txt está com [$(cat erros.txt 2>/dev/null)] — tem que ser só o número

### 4 · Tarefa 3 · caminhos distintos

  `sort -u` ordena e remove duplicatas de uma vez:

      awk '{print $6}' acessos.log | sort -u > paths-unicos.txt

@check: [ "$(sed -e 's/[[:space:]]*$//' -e '/^$/d' paths-unicos.txt 2>/dev/null)" = "$(awk '{print $6}' acessos.log | sort -u)" ]

### 5 · Tarefa 4 · quem baixou mais bytes

  `awk` tem vetores associativos: some o campo 9 na chave do IP e
  imprima o maior no fim:

      awk '{b[$1]+=$9} END{for(i in b) print b[i], i}' acessos.log | sort -rn | head -1

  Grave só o IP em `maior-consumidor.txt`.

@check: [ "$(tr -d '[:space:]' 2>/dev/null < maior-consumidor.txt)" = "$(awk '{b[$1]+=$9} END{m=0; for(i in b) if(b[i]>m){m=b[i];k=i} print k}' acessos.log)" ]

### ⚑ Desafio · tabela de status

  Gere `resumo.csv` com a contagem de CADA status que aparece no log,
  em CSV, ordenado por status, com cabeçalho:

      status,quantidade
      200,247
      301,...

  Tudo num pipeline só, sem editor. Você já tem todas as peças:
  `awk` para o campo, `sort | uniq -c` para contar, `awk` de novo para
  trocar " 247 200" por "200,247".

@check: [ "$(cat resumo.csv 2>/dev/null)" = "$({ echo status,quantidade; awk '{print $8}' acessos.log | sort | uniq -c | awk '{print $2","$1}'; })" ]
