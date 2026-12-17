#!/bin/bash
# Desktop keyrings and forwarded agents provide a socket without a PID.
if [[ -S ${SSH_AUTH_SOCK:-} ]]; then
    return 0
fi

if [[ -n ${XDG_RUNTIME_DIR:-} && -S $XDG_RUNTIME_DIR/ssh-agent.socket ]]; then
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
elif command -v ssh-agent &>/dev/null; then
    eval "$(ssh-agent -s)" >/dev/null
    if [[ -S ${SSH_AUTH_SOCK:-} && -r ~/.ssh/id_ed25519 ]]; then
        ssh-add ~/.ssh/id_ed25519
    fi
fi
