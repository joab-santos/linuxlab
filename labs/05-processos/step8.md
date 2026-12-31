Processo também tem prioridade: o "nice" vai de -20 (prioridade
máxima, só root) a 19 (a mais baixa, "eu cedo a vez a todo mundo").

Suba um `sleep 9999` em segundo plano com o nice MÁXIMO de 19,
grave o PID dele em `desafio.txt` e confirme com
`ps -o pid,ni,cmd -p <PID>`. Pista única: o comando se chama `nice`.
