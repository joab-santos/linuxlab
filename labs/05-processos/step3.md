`kill` manda um SINAL. O padrão é TERM (15), "feche com educação";
`-9` (KILL) é o tiro na nuca, sem chance de limpar nada.

    kill "$(cat pid-travado.txt)"      # ou: pkill -f travado.sh
    pgrep -af travado.sh               # não deve sobrar nada

Ele está dormindo em `sleep 5`, então pode demorar alguns segundos
para sumir de verdade — isso é normal.
