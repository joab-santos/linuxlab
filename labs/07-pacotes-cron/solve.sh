#!/usr/bin/env bash
# gabarito — usado por selftest.sh
set -e
sudo apt-get update -qq
sudo apt-get install -y -qq cowsay
cat > "$LAB_WORK/coleta.sh" <<EOF
#!/usr/bin/env bash
echo "\$(date -Is) carga=\$(cut -d' ' -f1 /proc/loadavg)" >> "$LAB_WORK/metricas.log"
EOF
chmod +x "$LAB_WORK/coleta.sh"
"$LAB_WORK/coleta.sh"
{ crontab -l 2>/dev/null | grep -v coleta.sh || true
  echo "* * * * * $LAB_WORK/coleta.sh"; } | crontab -
sudo service cron start
# o cron escreve dentro de ~1 min; o gabarito não espera e roda uma vez
"$LAB_WORK/coleta.sh"
"$LAB_WORK/coleta.sh"
dpkg -s cowsay | awk '/^Version:/{print $2}' > "$LAB_WORK/versao.txt"
