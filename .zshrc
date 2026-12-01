# ~/.zshrc file for zsh interactive shells.
# see /usr/share/doc/zsh/examples/zshrc for examples

export PATH="$HOME/.local/bin:$PATH"

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

setopt autocd

# zsh plugins with zinit
zinit load zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# zinit snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# load completions
autoload -Uz compinit && compinit
zinit cdreplay -q

# activate omp
eval "$(oh-my-posh init zsh --config ~/.config/ohmyposh/catppuccin_Zee.omp.json)"

# configure key keybindings
bindkey -e                                        # emacs key bindings
bindkey ' ' magic-space                           # do history expansion on space
bindkey '^U' backward-kill-line                   # ctrl + U
bindkey '^[[3;5~' kill-word                       # ctrl + Supr
bindkey '^[[3~' delete-char                       # delete
bindkey '^[[1;5C' forward-word                    # ctrl + ->
bindkey '^[[1;5D' backward-word                   # ctrl + <-
bindkey '^[[5~' beginning-of-buffer-or-history    # page up
bindkey '^[[6~' end-of-buffer-or-history          # page down
bindkey '^[[H' beginning-of-line                  # home
bindkey '^[[F' end-of-line                        # end
bindkey '^[[Z' undo                               # shift + tab undo last action

# history
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# hide EOL sign ('%')
PROMPT_EOL_MARK=""

# zsh highlight styling
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[alias]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan, bold'


# completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

# aliases
alias l='eza --color=always --git --no-filesize --icons=always --no-time --no-user --no-permissions' # better ls
alias ll='eza -l --icons=auto'
alias la='eza -A --icons=auto'
alias lla='eza -lA --icons=always --git'
alias lt='eza -T --icons=auto'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto'
alias ip='ip --color=auto'

alias ff='fastfetch'
alias speedtest='speedtest --secure'

alias c='clear'
alias q='exit'

alias wa='whatscli'
alias rtodo='cat ~/Todo.txt'
alias wtodo='nano ~/Todo.txt'

alias set-ssh='eval `ssh-agent -s`; ssh-add ~/.ssh/github'

alias gay='agy --dangerously-skip-permissions'

# yazi wrapper
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
ssh-github() {
	eval "$(ssh-agent -s)"
	ssh-add ~/.ssh/github
}

open() {
    local target="${1:-.}"
    xdg-open "$target" >/dev/null 2>&1 &
    disown %+$  # Tells the shell to forget about the j*b
}

# fzf color scheme
export FZF_DEFAULT_OPTS="
	--color=fg:#908caa,bg:#232136,hl:#ea9a97
	--color=fg+:#e0def4,bg+:#393552,hl+:#ea9a97
	--color=border:#44415a,header:#3e8fb0,gutter:#232136
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"
zstyle ':fzf-tab:completion:*' list-colors "${(s.:.)LS_COLORS}"

eval "$(zoxide init zsh)"
if [ -z "$SSH_AUTH_SOCK" ]; then
    eval "$(ssh-agent -s)"
fi

# Error sound setup

autoload -Uz add-zsh-hook

error_sound() {
    [[ $? -ne 0 ]] && setsid ffplay -nodisp -autoexit -loglevel quiet ~/Audio/error.mp3 >/dev/null 2>&1 < /dev/null
}
add-zsh-hook precmd error_sound

# On startup runs
clear
ff


# Added by Antigravity CLI installer
export PATH="/home/zee/.local/bin:$PATH"

# opencode
export PATH=/home/zee/.opencode/bin:$PATH

# bun completions
[ -s "/home/zee/.bun/_bun" ] && source "/home/zee/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH=~/.npm-global/bin:$PATH

. "$HOME/.local/share/../bin/env"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/zee/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/zee/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/home/zee/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/home/zee/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
export MAMBA_EXE='/home/zee/miniforge3/bin/mamba';
export MAMBA_ROOT_PREFIX='/home/zee/miniforge3';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias mamba="$MAMBA_EXE"  # Fallback on help from mamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<
