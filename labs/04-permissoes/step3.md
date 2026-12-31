Criar grupo mexe no sistema, então precisa de sudo:

    sudo groupadd equipe
    getent group equipe
    sudo chgrp equipe compartilhado
    ls -ld compartilhado
