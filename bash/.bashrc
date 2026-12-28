export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share/"
export PATH="$XDG_DATA_HOME/bin:$PATH"

source $XDG_CONFIG_HOME/zsh/xdg_export
source $XDG_CONFIG_HOME/zsh/lscolors

HISTFILE="$XDG_CACHE_HOME"/bash/history
HISTSIZE=10000
SAVEHIST=10000

shopt -s autocd 
shopt -s extglob
shopt -s dirspell

function cd () {
	builtin cd "$@" && ls
}

command -v nvim &>/dev/null && alias vim='nvim'
command -v zoxide &>/dev/null && eval "$(zoxide init bash)"
command -v fastfetch &>/dev/null && alias ff='fastfetch'

command -v eza &>/dev/null && alias ls='eza -GAstype -F --icons=always'
command -v eza &>/dev/null && alias ll='eza -hAlstype -F --icons=always'
command -v eza &>/dev/null && alias lt='eza --tree -Astype -F --icons=never'

IS_STARSHIP_AVAILABLE=$(command -v starship &> /dev/null; echo $?)
if [[ $IS_STARSHIP_AVAILABLE == 0 ]]; then
	eval "$(starship init bash)"
else
	PROMPT_COMMAND='PS1_CMD1=$(git branch --show-current 2>/dev/null)'; PS1='\w \[\e[2m\]${PS1_CMD1}\n\[\e[0;38;5;51m\]\u\[\e[0m\]@\[\e[38;5;133;1m\]\h\[\e[0m\] \[\e[38;5;40m\]󰘧\[\e[0m\] '
fi

# NO NERD FONTS
# command -v starship &>/dev/null && PROMPT_COMMAND='PS1_CMD1=$(git branch --show-current 2>/dev/null)'; PS1='\w \[\e[2m\]${PS1_CMD1}\n\[\e[0;38;5;51m\]\u\[\e[0m\]@\[\e[38;5;133;1m\]\h\[\e[0m\] \[\e[38;5;40m\]\\$\[\e[0m\] '

alias tss='tmux-sessionizer'

bind '"\er":"source $HOME/.bashrc\C-m"'
