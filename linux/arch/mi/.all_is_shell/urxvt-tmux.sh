#!/bin/zsh
# Title
#print -Pn "\e]0;zsh @ urxvt+tmux | %~\a"
# Create tmux
tmux attach || tmux new -s GG || exec $SHELL
