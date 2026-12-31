`$!` é o PID do último processo em segundo plano; se já perdeu,
descubra de novo com pgrep:

    pgrep -f 'sleep 4242' > pid-sleep.txt
