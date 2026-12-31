RSS é a memória realmente residente na RAM:

    ps -eo comm,rss --sort=-rss | head
    ps -eo comm= --sort=-rss | head -1 > top-mem.txt
