### 1 · Repositório

  Aqui o guia dá menos a mão: é o desafio final. Comece versionando:

      cd ~/workspace/lab09/relatorio-tool
      git init
      git config user.email voce@exemplo.com
      git config user.name "Seu Nome"
      git status

@check: test -d relatorio-tool/.git

### 2 · O script

  `relatorio.sh`, modo 750, lê `../acessos.log` por padrão ou o
  caminho que vier em `$1`:

      log="${1:-../acessos.log}"

  Tudo que ele imprimir deve ir para `relatorio.md`. O jeito limpo é
  agrupar a saída inteira com chaves e redirecionar uma vez só:

      { echo "# Relatório de acessos"; ... ; } > relatorio.md

@check: [ -x relatorio-tool/relatorio.sh ] && [ "$(stat -c '%a' relatorio-tool/relatorio.sh)" = 750 ]

### 3 · O conteúdo do relatório

  Reaproveite os pipelines do lab 03. Os títulos têm que bater
  exatamente: `# Relatório de acessos`, `## Top IPs`, `## Erros`.
  As linhas de IP no formato `- <ip> <quantidade>`:

      awk '{print $1}' "$log" | sort | uniq -c | sort -rn | head -3 | awk '{print "- "$2" "$1}'

  E uma linha `- 404: <N>` sob "## Erros". Rode o script e confira
  com `cat relatorio.md`.

@check: grep -qx '## Erros' relatorio-tool/relatorio.md 2>/dev/null

### 4 · .gitignore

  Dado de entrada e saída gerada não entram no repositório — só o
  código entra:

      printf '*.log\n*.md\n' > .gitignore
      git status                       # relatorio.md sumiu da lista
      git check-ignore -v relatorio.md # mostra QUAL regra ignorou

@check: git -C relatorio-tool check-ignore -q teste.log && git -C relatorio-tool check-ignore -q relatorio.md

### 5 · Commit

      git add relatorio.sh .gitignore
      git commit -m "ferramenta de relatorio"
      git log --oneline
      git ls-files

@check: [ "$(git -C relatorio-tool rev-list --count HEAD 2>/dev/null)" -ge 1 ] && git -C relatorio-tool ls-files | grep -q relatorio.sh

### ⚑ Desafio · mais uma seção e mais um commit

  Feche a ferramenta como se fosse de verdade: acrescente ao final do
  `relatorio.md` a seção

      ## Caminhos

  com os 3 caminhos (campo 6) mais pedidos, no mesmo formato das
  linhas de IP: `- <caminho> <quantidade>`.

  Mexa no `relatorio.sh`, rode de novo, confira o `git status` e faça
  um SEGUNDO commit só com essa mudança. No fim, `git log --oneline`
  tem que mostrar dois commits, e o `relatorio.md` continua ignorado.

@check: grep -qx '## Caminhos' relatorio-tool/relatorio.md 2>/dev/null && [ "$(git -C relatorio-tool rev-list --count HEAD 2>/dev/null)" -ge 2 ]
