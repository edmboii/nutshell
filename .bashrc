# .bashrc

[[ $- != *i* ]] && return

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
HISTIGNORE='ls:ll:la:pwd:exit:clear:history'

shopt -s checkwinsize

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# Aliases
alias c="clear"
alias h="history"
alias ls="ls --color=auto"
alias search="dnf search"
alias update="sudo dnf update -y"
alias upgrade="sudo dnf upgrade -y"
alias autoremove="sudo dnf autoremove -y"
alias ..="cd .."
alias ...="cd ../.."
