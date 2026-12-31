`sort -u` ordena e remove duplicatas de uma vez:

    awk '{print $6}' acessos.log | sort -u > paths-unicos.txt
