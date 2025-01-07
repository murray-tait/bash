# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias python=python3

alias sshforget="ssh-keygen -f "/home/murray/.ssh/known_hosts" -R" 

alias tfp="terraform workspace list && terraform plan -lock=false"
alias tfa="terraform workspace list && terraform apply"
alias tfaa="terraform workspace list && terraform apply --auto-approve"
alias tfi="terraform init"
alias tfw="terraform workspace"
alias tf="terraform"
alias tfws="terraform workspace select"
alias tff="terraform fmt"

alias remote="ssh -i ~/.ssh/workspace.pem ec2-user@murray.workspaces.urbanfortress.uk"
alias ..="cd .."
alias ...='cd ../../../'
alias ....='cd ../../../../'
alias .....='cd ../../../../'
alias .4='cd ../../../../'
alias .5='cd ../../../../..'

alias mnt="mount | awk -F' ' '{ printf \"%s\t%s\n\",\$1,\$3; }' | column -t | egrep ^/dev/ | sort"

alias gt="git log --pretty=oneline --graph --decorate --all"
alias gittree="git log --pretty=oneline --graph --decorate --all"

function moobang() {
   docker-compose stop 
   docker-compose rm -f 
   docker-compose build
   docker-compose up -d 
   docker-compose logs -t -f
}  

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

alias gitlog='git --no-pager log --graph --oneline --remotes -n20'
alias gitpush='git push -u origin HEAD'
alias sourceawsume='source awsume nhsd-ddc-spine-core-dev'

alias ssh-self="ssh-add -D 2> /dev/null && ssh-add ~/.ssh/self  2> /dev/null"
alias ssh-nge="ssh-add -D 2> /dev/null && ssh-add ~/.ssh/nge 2> /dev/null"
alias ssh-az="ssh-add -D 2> /dev/null && ssh-add ~/.ssh/az 2> /dev/null"
alias activate=". .venv/bin/activate"
