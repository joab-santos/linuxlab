#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D/site"
pkill -f 'http.server 8080' 2>/dev/null || true
cat > "$D/site/index.html" <<'EOF'
<!doctype html><title>LinuxLab</title><h1>servidor no ar</h1>
EOF
