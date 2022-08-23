# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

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
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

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

# The next line updates PATH for the Google Cloud SDK.
# source '/home/murray/r10k/sts_workspaces/neoalert/google-cloud-sdk/google-cloud-sdk/path.bash.inc'

# The next line enables shell command completion for gcloud.
# source '/home/murray/r10k/sts_workspaces/neoalert/google-cloud-sdk/google-cloud-sdk/completion.bash.inc'


if [ -d /usr/local/go/bin ]; then
    export GOPATH=$HOME/go
    export PATH=/usr/local/go/bin:$PATH
fi
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
#__conda_setup="$('/home/murray/anaconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
#if [ $? -eq 0 ]; then
#    eval "$__conda_setup"
#else
#    if [ -f "/home/murray/anaconda3/etc/profile.d/conda.sh" ]; then
#        . "/home/murray/anaconda3/etc/profile.d/conda.sh"
#    else
#        export PATH="/home/murray/anaconda3/bin:$PATH"
#    fi
#fi
#unset __conda_setup
# <<< conda initialize <<<

complete -W "\`grep -oE '^[a-zA-Z0-9_.-]+:([^=]|$)' ?akefile | sed 's/[^a-zA-Z0-9_.-]*$//'\`" make

export BROWSER=/usr/bin/google-chrome

if [ -f ~/.bash_ssh ]; then
    . ~/.bash_ssh
fi

if [ -d "$HOME/.local/bin/shared/credentials" ] ; then
    export PATH="$HOME/.local/bin/shared/credentials:$PATH"
fi

if [ -d "${HOME}/SmartBear/" ]; then
    export SOAPUI_BIN_EXT=${HOME}/SmartBear/SoapUI-5.4.0/bin/ext
    export SOAPUI_LIB=${HOME}/SmartBear/SoapUI-5.4.0/lib
fi

eval "$(starship init bash)"

export SDKMAN_DIR="/home/murray/.sdkman"
[[ -s "/home/murray/.sdkman/bin/sdkman-init.sh" ]] && source "/home/murray/.sdkman/bin/sdkman-init.sh"

eval "$(thefuck --alias)"

if [ -d ~/.local/bin ]; then
    export PATH=$HOME/.local/bin:$PATH
fi

if [ -d $HOME/.poetry/bin ]; then
    export PATH="$HOME/.poetry/bin:$PATH"
fi

if [ -d "$HOME/.local/share/apache-jmeter" ]; then
    export PATH=$HOME/.local/share/apache-jmeter/bin:$PATH
fi

if [ -d "$HOME/.local/share/hub-linux" ]; then
    export PATH=$HOME/.local/share/hub-linux/bin:$PATH
    eval "$(hub alias -s)"
fi

if [ -d "$HOME/.local/share/liquibase" ]; then
    export PATH=$HOME/.local/share/liquibase:$PATH
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH=/usr/bin:$PATH

nvm use default >> /dev/null
