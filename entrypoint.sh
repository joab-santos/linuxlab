#!/usr/bin/env bash
set -e
# Se o volume não tinha ~/workspace, o runtime cria o WORKDIR como root e o
# learner fica sem poder escrever. Devolve o dono antes de qualquer coisa.
[ -w "$HOME/workspace" ] || sudo chown "$(id -u):$(id -g)" "$HOME" "$HOME/workspace" 2>/dev/null || true
mkdir -p "$HOME/workspace" "$HOME/.linuxlab"

labctl migrar || true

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

# painel: reergue se cair; erros vão para /tmp/labweb.log
( while :; do python3 /opt/web/labweb.py >>/tmp/labweb.log 2>&1; sleep 2; done ) &
exec ttyd -p 7681 -W -t fontSize=15 -t 'theme={"background":"#15212c"}' bash -l
