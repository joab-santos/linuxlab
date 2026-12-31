#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
cat > "$LAB_WORK/backup.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -lt 1 ]; then
  echo "uso: backup.sh <diretorio>" >&2
  exit 2
fi
dir="$1"
if [ ! -d "$dir" ]; then
  echo "erro: diretorio nao encontrado: $dir" >&2
  exit 3
fi
destino="$(dirname "$(readlink -f "$0")")/backups"
mkdir -p "$destino"
arquivo="$destino/$(basename "$dir")-$(date +%F).tar.gz"
tar -czf "$arquivo" -C "$(dirname "$dir")" "$(basename "$dir")"
echo "$arquivo"
EOF
chmod 750 "$LAB_WORK/backup.sh"
# o aluno roda o script no passo 4; o gabarito também
( cd "$LAB_WORK" && ./backup.sh dados-teste >/dev/null )
cat > "$LAB_WORK/restaura.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -lt 1 ]; then
  echo "uso: restaura.sh <arquivo.tar.gz>" >&2
  exit 2
fi
if [ ! -f "$1" ]; then
  echo "erro: arquivo nao encontrado: $1" >&2
  exit 3
fi
destino="$(dirname "$(readlink -f "$0")")/restaurado"
mkdir -p "$destino"
tar -xzf "$1" -C "$destino"
tar -tzf "$1"
EOF
chmod 750 "$LAB_WORK/restaura.sh"
( cd "$LAB_WORK" && ./restaura.sh "backups/dados-teste-$(date +%F).tar.gz" >/dev/null )
