export ZSH="$HOME/.oh-my-zsh"

plugins=(
	git
	dotenv
    tmux

    zsh-history-substring-search
    zsh-autosuggestions

    # Import this last
	zsh-syntax-highlighting
)

zstyle ':omz:update' mode reminder

# zsh-completions only adds completion functions; loading it as a plugin
# makes oh-my-zsh rebuild .zcompdump. See its README.
fpath+=(${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-completions/src)

# macOS runs its own ssh-agent through launchd, and GUI apps (Docker Desktop
# included) use that one; starting a second agent would split the keys.
if [[ "$OSTYPE" != darwin* ]]; then
	plugins=(ssh-agent $plugins)
fi

source $ZSH/oh-my-zsh.sh

