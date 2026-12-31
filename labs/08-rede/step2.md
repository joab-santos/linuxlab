`ss` lista sockets: `-l` escutando, `-t` TCP, `-n` sem resolver
nomes, `-p` o processo dono:

    ss -ltnp
    ss -ltnp > portas.txt

Repare no `0.0.0.0:8080` — significa "em todas as interfaces".
