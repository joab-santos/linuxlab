Nem toda resposta é 200. Peça ao servidor uma página que NÃO existe
e grave em `status-404.txt` apenas o código HTTP (três dígitos, nada
mais) que ele devolveu.

Pista única: o curl sabe imprimir só isso —
`curl -s -o /dev/null -w '%{http_code}' <url>`
