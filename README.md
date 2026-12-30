# LinuxLab

Laboratório prático de Linux no estilo LabEx/Killercoda, rodando local em
Docker: terminal no navegador, instruções lado a lado e correção automática
de cada tarefa.

## Requisitos

Docker + plugin Compose. (Com Podman: `podman-compose`, ou troque os
comandos `docker compose` por `podman compose`.)

## Subir

    docker compose up -d --build

- Terminal + instruções lado a lado: http://localhost:8088
- Só o terminal:                     http://localhost:7681
- Shell direto:  docker compose exec -u learner linuxlab bash -l

Usuário `learner`, senha `learner`, sudo sem senha.

## Fluxo de uso

    labctl lista          # lista os 9 laboratórios
    labctl iniciar 1      # prepara os arquivos e mostra o enunciado
    labctl verificar      # corrige: ✔/✘ por tarefa, com dicas
    labctl proximo        # vai para o próximo lab pendente
    labctl brief          # relê o enunciado atual
    labctl resetar        # recria o lab atual do zero
    labctl progresso      # barra de progresso

## Laboratórios

| # | Tema | Nível |
|---|------|-------|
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

Crie `labs/NN-nome/` com quatro arquivos — o `labctl` descobre sozinho pela
ordem numérica:

- `meta`      — `TITULO=` e `NIVEL=`
- `brief.md`  — o enunciado
- `setup.sh`  — prepara os arquivos em `$LAB_WORK`
- `verify.sh` — corrige; usa a lib `/opt/labs/_lib/check.sh`

A lib oferece: `check "desc" comando...`, `check_eq "desc" "$obtido" "$esperado"`,
`hint "texto"` (só aparece se a checagem anterior falhou) e `finish`.

## Notas

- Os labs 07 e 08 precisam de rede: o 07 instala `cowsay` via apt; o 08 roda
  tudo em localhost.
- Se o pacote `ttyd` não existir no seu mirror, veja a linha comentada no
  Dockerfile para baixar o binário do GitHub.
