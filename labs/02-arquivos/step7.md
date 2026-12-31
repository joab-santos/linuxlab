Você fez um link SIMBÓLICO: um atalho que guarda um caminho e morre
se o destino sumir. Existe o HARD LINK: outro nome para o MESMO
arquivo no disco, mesmo inode, e o conteúdo só some quando o último
nome é apagado.

Crie `dados-link.csv` (em lab02) como hard link de
`organizado/dados/dados-1.csv` e prove com `ls -li` que o inode é o
mesmo. Pista única: é o `ln` sem o `-s`.
