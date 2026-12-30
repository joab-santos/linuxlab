#!/usr/bin/env bash
set -e
mkdir -p "$HOME/workspace" "$HOME/.linuxlab"

if ! grep -q '# linuxlab' "$HOME/.bashrc" 2>/dev/null; then
cat >> "$HOME/.bashrc" <<'EOF'
# linuxlab
export PS1='\[\e[1;36m\]\u@linuxlab\[\e[0m\]:\[\e[33m\]\w\[\e[0m\]\$ '
alias ll='ls -lah'
alias ..='cd ..'
[ -f /etc/bash_completion ] && . /etc/bash_completion
if [ -z "${LINUXLAB_WELCOME:-}" ]; then export LINUXLAB_WELCOME=1; labctl banner; fi
EOF
fi

python3 /opt/web/labweb.py >/dev/null 2>&1 &
exec ttyd -p 7681 -W -t fontSize=15 -t 'theme={"background":"#0b0e14"}' bash -l
