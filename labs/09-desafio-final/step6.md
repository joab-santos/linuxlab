Feche a ferramenta como se fosse de verdade: acrescente ao final do
`relatorio.md` a seção

    ## Caminhos

com os 3 caminhos (campo 6) mais pedidos, no mesmo formato das
linhas de IP: `- <caminho> <quantidade>`.

Mexa no `relatorio.sh`, rode de novo, confira o `git status` e faça
um SEGUNDO commit só com essa mudança. No fim, `git log --oneline`
tem que mostrar dois commits, e o `relatorio.md` continua ignorado.
