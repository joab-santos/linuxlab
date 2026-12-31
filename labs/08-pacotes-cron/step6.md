`apt-get install` é só a porta da frente. Quem sabe de verdade o que
está instalado é o dpkg. Descubra a VERSÃO exata do cowsay nesta
máquina e grave só ela (ex.: `3.03+dfsg2-8`, sem o rótulo
"Version:") em `versao.txt`.

Pistas: `dpkg -s cowsay`, `apt-cache policy cowsay`, e o `awk` para
pegar o segundo campo da linha certa.
