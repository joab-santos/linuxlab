#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D/compartilhado"
echo 'relatorio confidencial' > "$D/relatorio.txt"
printf '#!/usr/bin/env bash\necho deploy ok\n' > "$D/deploy.sh"
echo 'senha123' > "$D/privado.txt"
chmod 666 "$D/relatorio.txt" "$D/privado.txt"
chmod 644 "$D/deploy.sh"
chmod 777 "$D/compartilhado"
sudo groupdel equipe 2>/dev/null || true
