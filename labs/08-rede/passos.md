### 1 · Suba um servidor HTTP

  O Python traz um servidor pronto. `&` deixa em segundo plano:

      cd ~/workspace/lab08
      nohup python3 -m http.server 8080 --directory site >/dev/null 2>&1 &
      curl -s http://localhost:8080/

@check: ss -ltn 2>/dev/null | grep -q ':8080'

### 2 · Quem está escutando?

  `ss` lista sockets: `-l` escutando, `-t` TCP, `-n` sem resolver
  nomes, `-p` o processo dono:

      ss -ltnp
      ss -ltnp > portas.txt

  Repare no `0.0.0.0:8080` — significa "em todas as interfaces".

@check: grep -q ':8080' portas.txt

### 3 · Baixe a página

  `curl -s` silencioso, `-o` grava em arquivo:

      curl -s http://localhost:8080/index.html -o baixado.html
      diff site/index.html baixado.html && echo "idêntico"

@check: cmp -s site/index.html baixado.html

### 4 · Só os cabeçalhos

  `-I` faz um HEAD: a resposta vem sem corpo, só os metadados
  (status, tipo, tamanho):

      curl -sI http://localhost:8080/
      curl -sI http://localhost:8080/ > cabecalhos.txt

@check: grep -qE '200( OK)?' cabecalhos.txt

### 5 · O IP do container

      ip -4 addr show
      hostname -I
      hostname -I | awk '{print $1}' > meu-ip.txt

  Esse é o IP na rede do Docker — é por ele que outro container
  falaria com este.

@check: [ "$(tr -d '[:space:]' 2>/dev/null < meu-ip.txt)" = "$(hostname -I | awk '{print $1}')" ]

### ⚑ Desafio · leia o código de status

  Nem toda resposta é 200. Peça ao servidor uma página que NÃO existe
  e grave em `status-404.txt` apenas o código HTTP (três dígitos, nada
  mais) que ele devolveu.

  Pista única: o curl sabe imprimir só isso —
  `curl -s -o /dev/null -w '%{http_code}' <url>`

@check: [ "$(tr -d '[:space:]' 2>/dev/null < status-404.txt)" = 404 ]
