# .bashrc - Simplified

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Check each directory separately, including at the end of PATH.
if [[ :$PATH: != *:"$HOME/bin":* ]]; then
    PATH="$HOME/bin${PATH:+:$PATH}"
fi
if [[ :$PATH: != *:"$HOME/.local/bin":* ]]; then
    PATH="$HOME/.local/bin${PATH:+:$PATH}"
fi
export PATH

# Remote commands need PATH, but not the prompt, completions or SSH setup.
[[ $- == *i* ]] || return 0

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Skip backups left by the installer and editors.
for rc in ~/.bashrc.d/*; do
    [[ -f $rc && $rc != *.bak && $rc != *~ ]] || continue
    . "$rc"
done
unset rc
