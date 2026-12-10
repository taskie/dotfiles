# Homebrew は Apple Silicon では /opt/homebrew、Intel では /usr/local に入る
if [ -z "$HOMEBREW_PREFIX" ]; then
    if [ -x /opt/homebrew/bin/brew ]; then
        HOMEBREW_PREFIX=/opt/homebrew
    else
        HOMEBREW_PREFIX=/usr/local
    fi
fi
export HOMEBREW_PREFIX

PATH="$PATH":"${HOMEBREW_PREFIX}/opt/coreutils/libexec/gnubin"
PATH="${HOMEBREW_PREFIX}/opt/ruby/bin":"$PATH"
PATH=/Library/TeX/texbin:"$PATH"
PATH="${HOMEBREW_PREFIX}/bin":"${HOMEBREW_PREFIX}/sbin":"$PATH"
export PATH

MANPATH="$MANPATH":"${HOMEBREW_PREFIX}/opt/coreutils/libexec/gnuman"
export MANPATH

export HOMEBREW_VERBOSE=1
