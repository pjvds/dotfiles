#!/usr/bin/env bash
set -euo pipefail

ssh="/etc/profiles/per-user/$USER/bin/ssh"
if [[ ! -x "$ssh" ]]; then
  echo "SSH: Nix-managed client missing (rebuild and activate)"
  exit 1
fi

selected="$(command -v ssh || true)"
if [[ -z "$selected" || ! "$selected" -ef "$ssh" ]]; then
  echo "SSH: PATH does not select the Nix-managed client (activate and open a new shell)"
  exit 1
fi

"$ssh" -V
