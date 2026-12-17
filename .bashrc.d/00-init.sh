#!/bin/bash
# GPG needs the current terminal, which can change between tabs.
if [[ -t 0 && ! /dev/stdin -ef ${GPG_TTY:-} ]]; then
    GPG_TTY=$(tty)
    export GPG_TTY
fi
