fastfetch

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share/"
export PATH="$XDG_DATA_HOME/bin:$PATH"
export PATH="$HOME/Personal/dev:$PATH"


# Create zsh directories if they don't exist
[ -d "$XDG_CONFIG_HOME"/zsh ] || mkdir -p "$XDG_CONFIG_HOME"/zsh
[ -d "$XDG_CACHE_HOME"/zsh ] || mkdir -p "$XDG_CACHE_HOME"/zsh

# Customization
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$XDG_CACHE_HOME"/zsh/history
HISTSIZE=100000
SAVEHIST=100000

setopt appendhistory
setopt autocd beep extendedglob notify
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS

bindkey -e
# Unified workflow keys. The same alt+e / alt+t are bound in tmux (~/.config/tmux/tmux.conf),
# so they work identically inside and outside tmux, in any terminal.
# (Moved off alt+1/alt+2 because Ghostty reserves alt+1..9 for tab switching.)
bindkey -s "^[e" "tmux-sessionizer^M"    # alt+e: fuzzy sessionizer
bindkey -s "^[t" "tmp^M"                 # alt+t: new scratch tmux session
bindkey -s "^[r" "source $HOME/.zshrc^M" # alt+r: reload zsh config

# Scripts
source $XDG_CONFIG_HOME/zsh/aliases
source $XDG_CONFIG_HOME/zsh/xdg_export
source $XDG_CONFIG_HOME/zsh/defaults

function cd () {
	builtin cd "$@" && ls
}

# Plugins
plug() {
  [ -d $XDG_CONFIG_HOME/zsh/plugins/"$1"/ ] \
  || git clone https://github.com/zsh-users/"$1".git \
  $XDG_CONFIG_HOME/zsh/plugins/"$1"
}

[ -d $XDG_CONFIG_HOME/zsh/plugins/ ] || mkdir -p $XDG_CONFIG_HOME/zsh/plugins/

plug "zsh-syntax-highlighting"
plug "zsh-completions"
plug "zsh-autosuggestions"


source $XDG_CONFIG_HOME/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $XDG_CONFIG_HOME/zsh/plugins/zsh-completions/zsh-completions.plugin.zsh
source $XDG_CONFIG_HOME/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

fpath=($XDG_CONFIG_HOME/zsh/plugins/zsh-autosuggestions/src $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"


# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/home/conch/.opam/opam-init/init.zsh' ]] || source '/home/conch/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration
