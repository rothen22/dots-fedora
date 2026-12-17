# Dotfiles for Fedora

Minimal shell configuration with modular setup.

## Quick Start

```bash
git clone https://github.com/rothen22/dots-fedora.git
cd dots-fedora
./install.sh
source ~/.bashrc
```

## Updates

Run these commands from the dotfiles checkout as your normal user:

```bash
./update.sh --dry-run   # Show commands without changing packages
./update.sh             # Update Fedora and system/user Flatpaks now
./update.sh --enable    # Install and enable daily updates
./update.sh --disable   # Stop the daily timer
```

The timer runs between 04:00 and 04:15 local time and catches up after a
missed run. It uses an installed copy of the script, so rerun `--enable`
after editing it. Snap uses its own refresh schedule. Updates never reboot
the machine automatically.

```bash
systemctl list-timers "fedora-update@$USER.timer"
journalctl -u "fedora-update@$USER.service" -n 50
```
