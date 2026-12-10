bind '"\C-p": history-search-backward'

if ((BASH_VERSINFO[0] >= 4)); then
    shopt -s autocd
    shopt -s globstar
fi

HISTSIZE=1000000
HISTFILESIZE=1000000
HISTCONTROL=ignoreboth
