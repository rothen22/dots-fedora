#!/bin/bash
# Fedora updates, either from a terminal or the daily systemd timer.
set -eu

case "${1:-}" in
    --enable)
        cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
        user=${SUDO_USER:-$(id -un)}
        # A root service must run an installed copy, not a writable checkout.
        sudo install -Dm755 update.sh /usr/local/sbin/fedora-update
        sudo install -m644 systemd/fedora-update@.{service,timer} /etc/systemd/system/
        sudo systemctl daemon-reload
        sudo systemctl enable --now "fedora-update@$user.timer"
        exit 0
        ;;
    --disable)
        sudo systemctl disable --now "fedora-update@${SUDO_USER:-$(id -un)}.timer"
        exit 0
        ;;
    --dry-run|'') ;;
    *) echo "Usage: $0 [--dry-run|--enable|--disable]" >&2; exit 2 ;;
esac

dry_run=${1:-}
failed=0
run() {
    printf '\n> %s\n' "$*"
    if [[ $dry_run != --dry-run ]] && ! "$@"; then
        echo "Failed: $*" >&2
        failed=1
    fi
}

admin=()
as_user=()
if (( EUID != 0 )); then
    admin=(sudo)
elif [[ -n ${UPDATE_USER:-${SUDO_USER:-}} ]]; then
    as_user=(runuser -u "${UPDATE_USER:-$SUDO_USER}" --)
fi

run "${admin[@]}" dnf upgrade --refresh -y

if command -v flatpak >/dev/null; then
    run "${admin[@]}" flatpak update --system --noninteractive -y
    if (( EUID != 0 || ${#as_user[@]} )); then
        run "${as_user[@]}" flatpak update --user --noninteractive -y
    fi
fi

# snapd handles its own refresh schedule. Never reboot automatically.
if [[ $dry_run == --dry-run ]]; then
    echo "Dry run complete."
else
    # DNF returns 1 when a reboot is recommended.
    "${admin[@]}" dnf --cacheonly needs-restarting -r || {
        status=$?
        if (( status != 1 )); then
            echo "Could not check whether a reboot is needed." >&2
        fi
    }
fi
exit "$failed"
