`~/workspace/lab03/inbox` está cheia de arquivos bagunçados.

Tarefas:

1. Crie `organizado/logs`, `organizado/textos` e `organizado/dados`
2. Mova cada arquivo da inbox pela extensão: `.log` para logs, `.txt`
   para textos e `.csv` para dados. Ao final a inbox deve ficar SEM
   nenhum arquivo.
3. Apague os arquivos de tamanho ZERO que foram movidos.
4. Crie um link simbólico `logs-atalho` (em lab03) apontando para
   `organizado/logs`
5. Faça uma cópia recursiva de `organizado/dados` em `backup-dados`

Comandos úteis:

    mkdir -p · mv · cp -r · ln -s · rm · find -size 0 · ls -l

O último passo é um DESAFIO, e ele também conta na correção.
