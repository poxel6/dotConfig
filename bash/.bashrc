export NERD_FONT=1		# used for prompt character symbol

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

command -v nvim &>/dev/null && alias vim='nvim'
command -v zoxide &>/dev/null && eval "$(zoxide init bash)"
command -v fastfetch &>/dev/null && alias ff='fastfetch'

command -v eza &>/dev/null && alias ls='eza -GAstype -F --icons=always'
command -v eza &>/dev/null && alias ll='eza -hAlstype -F --icons=always'
command -v eza &>/dev/null && alias lt='eza --tree -Astype -F --icons=never'

alias tss='tmux-sessionizer'

# Git aliases
alias gl='git log --all --graph --decorate --pretty=one'
alias gs='git status'
alias gd='git diff'
alias gc='git add -A && git commit'
alias gp='git pull && git push'

bind '"\er":"source $HOME/.bashrc\C-m"'

function cd() {
	builtin cd "$@" && ls
}

prompt_command_builder() {
	local LAST_COMMAND_EXIT_CODE="$?"
	IS_STARSHIP_AVAILABLE=$(command -v starship &>/dev/null; echo $?)
	if [[ ! $IS_STARSHIP_AVAILABLE == 0 ]]; then
		eval "$(starship init bash)"
	else
		local MY_PROMPT_GIT_BRANCH_CMD=$(git branch --show-current 2>/dev/null)
		local MY_PROMPT_GIT_REMOTE_CMD="$(git remote show 2>/dev/null)"
		local GIT_EXIT_CODE="$?"

		local MY_PROMPT_RESET='\[\e[0m\]'
		local MY_PROMPT_CWD='\w'
		local MY_PROMPT_NEWLINE='\n'
		local MY_PROMPT_GIT_BRANCH="\[\e[2m\]$MY_PROMPT_GIT_BRANCH_CMD"

		# GIT REMOTE
		if [[ $MY_PROMPT_GIT_REMOTE_CMD == '' || $MY_PROMPT_GIT_REMOTE_CMD == 'origin' ]];then
			local MY_PROMPT_GIT_REMOTE=''
		else
			local MY_PROMPT_GIT_REMOTE="\[\e[2m\]:$MY_PROMPT_GIT_REMOTE_CMD"
		fi

		# SHOW HOSTNAME ONLY IN SSH
		if [ -n "$SSH_CLIENT" ]; then
			local MY_PROMPT_HOSTNAME='\[\e[38;5;133;1m\]\h '  # We are in SSH
		else
			local MY_PROMPT_HOSTNAME=''
		fi

		if [[ $NERD_FONT == 1 ]];then
			local MY_PROMPT_CHARACTER='󰘧'
		else 
			local MY_PROMPT_CHARACTER='$'
		fi

		# EXIT CODE CHARACTER COLOR		130 is CTRL-c
		if [[ $LAST_COMMAND_EXIT_CODE == 0 || $LAST_COMMAND_EXIT_CODE == 130 ]]; then
			MY_PROMPT_CHARACTER_NERDFONT="\[\e[38;5;40m\]$MY_PROMPT_CHARACTER"
		else
			MY_PROMPT_CHARACTER_NERDFONT="\[\e[38;5;160m\]$MY_PROMPT_CHARACTER"
		fi

		PS1="$MY_PROMPT_NEWLINE\
$MY_PROMPT_CWD \
$MY_PROMPT_GIT_BRANCH$MY_PROMPT_GIT_REMOTE \
$MY_PROMPT_NEWLINE\
$MY_PROMPT_RESET\
$MY_PROMPT_HOSTNAME\
$MY_PROMPT_RESET\
$MY_PROMPT_CHARACTER_NERDFONT\
$MY_PROMPT_RESET "
	fi
}

PROMPT_COMMAND=prompt_command_builder
