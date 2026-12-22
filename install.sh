#!/bin/bash
# Install: symlink retomar into ~/.local/bin and enable the snapshot timer.
# Undo with: ./install.sh --uninstall
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
units=(retomar-save.service retomar-save.timer retomar-restore.service)

if [[ ${1:-} == --uninstall ]]; then
  systemctl --user disable --now retomar-save.timer retomar-restore.service 2>/dev/null || true
  for u in "${units[@]}"; do rm -f ~/.config/systemd/user/"$u"; done
  rm -f ~/.local/bin/retomar
  systemctl --user daemon-reload
  echo "retomar uninstalled (snapshots kept in ~/.local/state/retomar)"
  exit 0
fi

mkdir -p ~/.local/bin ~/.config/systemd/user
ln -sf "$here/retomar" ~/.local/bin/retomar
for u in "${units[@]}"; do ln -sf "$here/systemd/$u" ~/.config/systemd/user/"$u"; done
systemctl --user daemon-reload
systemctl --user enable --now retomar-save.timer
systemctl --user enable retomar-restore.service
echo "retomar installed: snapshots every 2 min, restore at login"
