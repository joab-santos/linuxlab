Monte uma mini-ferramenta em `~/workspace/lab09/relatorio-tool/`
juntando tudo que você aprendeu.

Tarefas:

1. Inicialize um repositório git nesse diretório.
2. Crie `relatorio.sh` (modo 750) que lê `../acessos.log` ou um caminho
   passado como `$1` e grava `relatorio.md` no diretório atual.
3. Rode o script e gere o `relatorio.md`.
4. Crie um `.gitignore` que ignore `*.log` e `*.md`
5. Faça pelo menos um commit contendo `relatorio.sh`
   (configure user.email/user.name se precisar)

O `relatorio.md` deve conter EXATAMENTE estas três linhas de cabeçalho:

    # Relatório de acessos
    ## Top IPs
    ## Erros

- Sob "Top IPs": os 3 IPs mais frequentes, um por linha, no formato
  `- <ip> <quantidade>` (maior primeiro)
- Sob "Erros": uma linha `- 404: <N>`

Comandos úteis:

    git init/add/commit/log · git check-ignore -v
    awk · sort · uniq -c · head · chmod

O último passo é um DESAFIO, e ele também conta na correção.
