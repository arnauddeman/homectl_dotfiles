[[ $- != *i* ]] && return

if [[ -f /etc/bash_completion ]] && ! declare -F _init_completion >/dev/null; then
    source /etc/bash_completion
fi

export LANG="fr_FR.UTF-8"

export PS1="\[\e[32m\]\u@\h \[\e[30m\]\W\[\e[0m\] $ "

export PATH="$HOME/.local/bin:$PATH"

[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"

machine_config="$HOME/.bashrc.$(hostname -s)"
[[ -f "$machine_config" ]] && source "$machine_config"

[[ -f "$HOME/.bashrc.secrets" ]] && source "$HOME/.bashrc.secrets"

for completion_file in "$HOME/.dotfiles/bash_completion.d/"*; do
    if [[ -f "$completion_file" && -r "$completion_file" ]]; then
        source "$completion_file"
    fi
done
unset completion_file

[[ -f ${XDG_STATE_HOME:-$HOME/.local/state}/homectl/env.sh ]] && . ${XDG_STATE_HOME:-$HOME/.local/state}/homectl/env.sh
