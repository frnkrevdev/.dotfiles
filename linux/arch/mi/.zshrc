# BASIC .zshrc

# Title
precmd() {
    # Check if running inside tmux
    if [[ -n "$TMUX" ]]; then
        print -Pn "\e]0;zsh @ urxvt+mux | %~\a"
    else
        print -Pn "\e]0;zsh @ urxvt | %~\a"
    fi
}

# Prompt
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '
# Customizing Prompt
eval "$(starship init zsh)"

# Enable colors
autoload -U colors && colors
# Setup LS_COLORS to make directories bold and colored
#export LS_COLORS='di=1;34:fi=0:*.c=1;32:*.h=1;36'

# Enable command completion
autoload -Uz compinit
compinit

# History
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000

# Make tab completion smarter
setopt AUTO_MENU
setopt AUTO_CD
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# Enable color support for ls using dircolors
eval "$(dircolors -b ~/.dircolors)"

# Aliases
alias ls='ls --color=auto'
alias ll='ls -l --color=auto'
alias la='ls -a --color=auto'
alias gs='git status'
alias paclog="grep \"\\[ALPM\\] installed\" /var/log/pacman.log | awk '{gsub(/^\[/, \"\", \$1); gsub(/\\]\$/, \"\", \$1); print \$1, \"sudo pacman -S\", \$4}'"
alias paclogd="grep '\[ALPM\] installed' /var/log/pacman.log"
alias pactlvol='pactl get-sink-volume @DEFAULT_SINK@'
alias die='tmux kill-session'
alias died='tmux kill-server'

alias lsblkfull='lsblk -o VENDOR,MODEL,NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,UUID,MAJ:MIN,RM,RO,ROTA'
alias ext4info="~/.all_is_shell/ext4info.sh"

# Keybindings
bindkey -e # Use emacs-style keys (default)

# Refresh
clear
