export LANG="fr_FR.UTF-8"

export PATH="$HOME/.local/bin:$PATH"

PROFILE_FILE="$HOME/.profile.$(hostname -s)"

if [ -f "$PROFILE_FILE" ]; then
    . "$PROFILE_FILE"
fi

if [ -n "${BASH_VERSION:-}" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
