Um atalho que aponta para outro caminho:

    ln -s organizado/logs logs-atalho
    ls -l logs-atalho      # mostra  logs-atalho -> organizado/logs
    ls logs-atalho/        # lista o conteúdo do destino
