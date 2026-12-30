# completação do labctl (TAB) — instalada em /etc/bash_completion.d/
_labctl(){
  local cur="${COMP_WORDS[COMP_CWORD]}"
  if [ "$COMP_CWORD" -eq 1 ]; then
    COMPREPLY=($(compgen -W "lista iniciar passo passos brief verificar proximo resetar progresso dir ajuda" -- "$cur"))
  elif [ "${COMP_WORDS[1]}" = iniciar ] || [ "${COMP_WORDS[1]}" = passo ]; then
    COMPREPLY=($(compgen -W "$(find /opt/labs -mindepth 1 -maxdepth 1 -type d ! -name '_*' -printf '%f\n' 2>/dev/null | cut -d- -f1 | sort)" -- "$cur"))
  fi
}
complete -F _labctl labctl
