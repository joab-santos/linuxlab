    cd ~/workspace/lab04
    wc -l acessos.log
    head -3 acessos.log

Cada linha tem campos separados por espaço. O `awk` numera a partir
de 1 — confira quem é quem:

    head -1 acessos.log | awk '{print "1="$1, "6="$6, "8="$8, "9="$9}'

$1 = IP · $6 = caminho · $8 = status · $9 = bytes.
