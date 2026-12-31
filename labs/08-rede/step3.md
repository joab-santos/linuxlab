`curl -s` silencioso, `-o` grava em arquivo:

    curl -s http://localhost:8080/index.html -o baixado.html
    diff site/index.html baixado.html && echo "idêntico"
