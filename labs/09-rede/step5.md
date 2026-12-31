    ip -4 addr show
    hostname -I
    hostname -I | awk '{print $1}' > meu-ip.txt

Esse é o IP na rede do Docker — é por ele que outro container
falaria com este.
