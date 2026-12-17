#!/bin/bash
# .bashrc.d/10-tools.sh - Initialize external tools

# Request the full script directly to avoid launching Starship twice.
if ! declare -F starship_precmd >/dev/null && command -v starship &>/dev/null; then
    eval "$(starship init bash --print-full-init)"
fi

if ! declare -F __zoxide_hook >/dev/null && command -v zoxide &>/dev/null; then
    eval "$(zoxide init bash --cmd cd)"
fi
