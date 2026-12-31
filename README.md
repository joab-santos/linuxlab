# LinuxLab

Laboratório prático de Linux no estilo LabEx/Killercoda, rodando local em
Docker: terminal no navegador, instruções lado a lado e correção automática
de cada tarefa.

## Requisitos

Docker + plugin Compose. (Com Podman: `podman-compose`, ou troque os
comandos `docker compose` por `podman compose`.)

## Subir

```bash
docker compose up -d --build --force-recreate
```

- Terminal + instruções lado a lado: http://localhost:8088
- Só o terminal:                     http://localhost:7681
- Shell direto:  docker compose exec -u learner linuxlab bash -l

Usuário `learner`, senha `learner`, sudo sem senha. Por isso as portas são
publicadas só em `127.0.0.1`: o terminal do navegador não tem autenticação,
quem abrir a porta tem um shell com sudo. Para expor na rede, edite o
`docker-compose.yml` (e coloque algo na frente que peça senha).

O `--force-recreate` importa: sem ele o compose até reconstrói a imagem,
mas deixa o container velho rodando e você não vê as mudanças. Seu
progresso fica no volume e sobrevive a isso.

## Fluxo de uso

```bash
labctl lista          # lista os 10 laboratórios
labctl iniciar 0      # começa o lab 00 e abre o 1º passo do guia
labctl passo          # guia: confere o passo atual e abre o próximo
labctl passos         # lista os passos do lab, com o seu lugar neles
labctl verificar      # a prova: ✔/✘ por tarefa, com dicas
labctl proximo        # vai para o próximo lab pendente
labctl brief          # relê o enunciado atual
labctl resetar        # recria o lab atual do zero
labctl progresso      # barra de progresso
labctl dir            # caminho do lab atual:  cd $(labctl dir)
```

`labctl` sozinho mostra a ajuda, e **TAB completa** os comandos e os números
dos labs. `iniciar` num lab já começado apenas RETOMA (seus arquivos ficam);
quem apaga e recria é o `resetar`, que pede confirmação no terminal.

Cada lab tem três partes: o **guia** (`labctl passo`), que ensina comando
por comando e só avança quando a etapa está feita de verdade; o **desafio**,
último passo do guia, sem passo a passo e com uma pista só; e a **prova**
(`labctl verificar`), que corrige o lab inteiro de uma vez — desafio
incluído.

Dá para fazer tudo pelo terminal ou pelo painel (porta 8088), que tem o
terminal embutido mais: barra de progresso, os labs clicáveis, a lista de
passos clicável, botões `conferir passo` / `verificar lab` / `próximo lab` /
`resetar`, os comandos de cada passo com botão de copiar, e a saída do
labctl colorida ali mesmo. O painel só dispara esses comandos do `labctl`,
com argumento numérico — nada digitado no navegador chega a um shell.

## Laboratórios

| # | Tema | Nível |
|---|------|-------|
| 00 | Primeiros passos no terminal            | nunca usei terminal |
| 01 | Navegação e busca (ls, cd, find)        | iniciante |
| 02 | Arquivos, cópia, links simbólicos      | iniciante |
| 03 | Texto: grep, awk, sort, pipes          | intermediário |
| 04 | Permissões, grupos, setgid, ACL        | intermediário |
| 05 | Processos, jobs e sinais               | intermediário |
| 06 | Shell scripting (códigos de saída)     | intermediário |
| 07 | apt, cron e logs                       | intermediário |
| 08 | Rede: portas, sockets, HTTP            | intermediário |
| 09 | Desafio final: git + script + relatório| avançado |

## Persistência

`/home/learner` é um volume nomeado, então seu progresso sobrevive a
`docker compose restart`. Para zerar tudo: `docker compose down -v`.

## Criar seus próprios labs

A estrutura segue a ideia do LabEx (não é compatível com o validador
deles). Copie a pasta de um lab parecido para `labs/NN-nome/` — o `labctl`
descobre sozinho pela ordem numérica:

- `index.json` — título, descrição, tipo, dificuldade, tempo e a lista de passos
- `intro.md`   — o enunciado
- `stepN.md`   — as instruções do passo N; o último é o desafio
- `verifyN.sh` — corrige o passo N; sem ele o passo é só leitura
- `finish.md`  — o resumo, mostrado quando o lab é concluído
- `setup.sh`   — prepara os arquivos em `$LAB_WORK` (= `~/workspace/labNN`)
- `solve.sh`   — gabarito: resolve o lab inteiro, usado pelo selftest

Não renomeie a pasta de um lab já usado: o progresso fica ligado ao nome.

No `index.json`, `type` é `lab` ou `challenge`, `difficulty` é `Beginner`,
`Intermediate` ou `Advanced`, e `time` é em minutos. Cada passo é assim:

```json
{ "title": "Troque o dono", "text": "step1.md", "verify": "verify1.sh" }
```

`type`, `description`, `time` e `backend` ainda não têm efeito: ficam
registrados para a interface nova.

Um `verifyN.sh`:

```bash
#!/usr/bin/env bash
. /opt/labs/_lib/check.sh
cd "$LAB_WORK" || exit 1

check_eq "relatorio.txt em 640" "$(stat -c '%a' relatorio.txt 2>/dev/null)" "640"
hint     "chmod 640 relatorio.txt"
check    "erros.txt com o total" test "$(resposta erros.txt)" = 42
hint     "erros.txt está com [$(resposta erros.txt)]"
finish
```

- `check "desc" comando...` — passa se o comando sair 0
- `check_eq "desc" "$obtido" "$esperado"` — igual, mas MOSTRA o valor
  esperado; quando ele é a resposta do exercício, use `check`
- `hint "texto"` — só aparece se a checagem anterior falhou
- `resposta`, `limpo` e `linhas` — leem um arquivo do aluno sem dar erro
  se ele não existir
- `finish` — obrigatório no fim

`labctl verificar` roda os verifys de todos os passos, então o passo 2 tem
que continuar aprovado depois que o aluno fizer o passo 5. Com
`CHECK_JSON=1` um verify devolve o resultado em JSON.

## Testando os labs

`selftest.sh` prova que cada lab é resolvível: roda o `setup`, confere que
todo verify reprova, roda o `solve.sh` e confere que todo verify aprova.

```bash
docker compose exec -u learner linuxlab bash /opt/labs/selftest.sh
docker compose exec -u learner linuxlab bash /opt/labs/selftest.sh 03 07   # só estes
```

Ele resolve todos os labs numa pasta temporária (`/tmp`), então não
encosta no seu `~/workspace` nem no seu progresso.

E os testes do próprio `labctl` (resolução de nomes, estados do guia,
retomar × resetar, e as regressões já corrigidas):

```bash
docker compose exec -u learner linuxlab bash /opt/labs/test-labctl.sh
```

Rode o `selftest.sh` depois de mexer em qualquer `verifyN.sh` — foi ele que achou o
`pgrep` casando com o próprio `bash -c` no lab 05 e o `grep -qx "- 404: N"`
sendo lido como opção no lab 09.

## Notas

- Os labs 07 e 08 precisam de rede: o 07 instala `cowsay` via apt; o 08 roda
  tudo em localhost.
- Se o pacote `ttyd` não existir no seu mirror, veja a linha comentada no
  Dockerfile para baixar o binário do GitHub.
