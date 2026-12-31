O Python traz um servidor pronto. `&` deixa em segundo plano:

    cd ~/workspace/lab08
    nohup python3 -m http.server 8080 --directory site >/dev/null 2>&1 &
    curl -s http://localhost:8080/
