machine_aliases="$HOME/.bash_aliases.$(hostname -s)"

if [[ -f "$machine_aliases" ]]; then
    source "$machine_aliases"
fi
