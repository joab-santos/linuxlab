#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D"
pkill -f travado.sh 2>/dev/null || true
pkill -f 'sleep 7777' 2>/dev/null || true
pkill -f 'sleep 4242' 2>/dev/null || true
cat > "$D/travado.sh" <<'EOF'
#!/usr/bin/env bash
echo $$ > "$(dirname "$0")/.pid-real"
while :; do sleep 5; done
EOF
chmod +x "$D/travado.sh"
setsid nohup "$D/travado.sh" >/dev/null 2>&1 < /dev/null &
setsid nohup sleep 7777      >/dev/null 2>&1 < /dev/null &
sleep 0.4
