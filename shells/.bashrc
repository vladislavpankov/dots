###################################################################################################
# This is a very simple .bashrc file that I'm using on a daily basis.                             #
# It completely replaced my zsh setup, and should be relatively simple to understand and modify.  #
#                                                                                                 #
# Built by Moritz (mo-mar.de) - just do whatever you want with it, according to the Unlicense:    #
# https://choosealicense.com/licenses/unlicense/                                                  #
#                                                                                                 #
# Simple installation:                                                                            #
# wget https://go.momar.de/bashrc -O ~/.bashrc                                                    #
###################################################################################################

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac


###########
## Color ##
###########
# Функция для отображения git статуса
#export PS1="\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[01;31m\]\$(git_status)\[\033[00m\]\$ "
# Normal Bash

# Alpine Linux / ash
# export PS1='\[\e[1;38;5;244m\]$(date +%H:%M:%S) \[\e[1;36m\]\u@\H \[\e[1;33m\]\w \[\e[1;36m\]\$ \[\e[0m\]'

# Termux (without user@host)
# export PS1='\[\e[1;38;5;244m\]\t \[\e[1;33m\]\w \[\e[1;36m\]\$ \[\e[0m\]'

# Minimal without path to working directory (~ $)
export PS1='\[\e[1;33m\]\W \[\e[1;36m\]\$ \[\e[0m\]'

##################################
## ls, exa & more colored stuff ##
##################################

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'
# Use bash-completion, if available, and avoid double-sourcing
[[ $PS1 &&
  ! ${BASH_COMPLETION_VERSINFO:-} &&
  -f /usr/share/bash-completion/bash_completion ]] &&
    . /usr/share/bash-completion/bash_completion
########################################
## Cool bash features nobody knows of ##
########################################

# search through history with up/down arrows
# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
shopt -s globstar

# Setup npm global installs without sudo
# Setup git author
# Source - https://stackoverflow.com/a
# Posted by ofaurax, modified by community. See post 'Timeline' for change history
# Retrieved 2025-12-19, License - CC BY-SA 4.0


# Add ~/.local/bin to $PATH
export PATH="$HOME/.local/bin:$PATH"

#############################
## Awesome online services ##
#############################

# Send command output to qbin.io for quick & easy sharing (stored for 14 days)
# Usage: echo "Hello World" | qbin

# Upload bigger & binary files to transfer.sh (stored for 14 days)
# transfer anything.tar.gz

###########################
## Other helpful aliases ##
###########################

# If ag is not installed, alias it to "grep -rn" (and generally force color for grep)
alias grep="grep --color=always"

# Provide a yq command to use jq with YAML files
alias yq="python3 -c 'import sys, yaml, json; json.dump(yaml.load(sys.stdin), sys.stdout, indent=4)' | jq"

# A really simple password generator
alias pw='bash -c '"'"'echo `tr -dc $([ $# -gt 1 ] && echo $2 || echo "A-Za-z0-9") < /dev/urandom | head -c $([ $# -gt 0 ] && echo $1 || echo 30)`'"'"' --'

# View pressure stall information
alias pressure="grep -n '[^ ]*=' /proc/pressure/*"
alias ls="ls --color=auto"
alias vim="nvim"
###########################
## Ubuntu-specific stuff ##
###########################

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Ubuntu already had an "fd" package, so the one I'd like to use is called "fdfind".

##################
## Custom stuff ##
##################


git_branch() {
    git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

# Функция с цветами и иконками
git_status() {
    local branch
    branch=$(git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/\1/')

    if [ -n "$branch" ]; then
        # Проверяем есть ли изменения
        if [ -n "$(git status --porcelain 2> /dev/null)" ]; then
            echo " [$branch*]"  # * означает несохраненные изменения
        else
            echo " [$branch]"
        fi
    fi
}
# Простой и надежный вариант
git_prompt() {
    local branch
    branch=$(git branch 2>/dev/null | grep '^*' | sed 's/* //')

    if [ -n "$branch" ]; then
        # Проверяем статус репозитория
        if ! git diff --quiet 2>/dev/null; then
            echo " [$branch*]"
        elif ! git diff --cached --quiet 2>/dev/null; then
            echo " [$branch+]"
        else
            echo " [$branch]"
        fi
    fi
}


export PATH="$HOME/.cargo/bin:$PATH"
