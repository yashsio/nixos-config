#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "Available hosts:"
select HOST in tuf-laptop-amd vm-x64-kvm; do
  if [[ -n $HOST ]]; then
    break
  fi
  echo "Invalid choice, try again." >&2
done
[[ -n $HOST ]] || {
  echo "No host selected"; exit 1
}

if [[ "$HOST" == "vm-x64-kvm" ]]; then
  export NIX_CONFIG=$'experimental-features = nix-command flakes\nmax-jobs = 1\ncores = 3'
else
  export NIX_CONFIG='experimental-features = nix-command flakes'
fi

echo "Host:    ${HOST}"
echo ">>> WARNING: this WIPES ALL DATA on the target disk."

sudo -H env NIX_CONFIG="$NIX_CONFIG" nix run github:nix-community/disko/latest -- \
  --mode destroy,format,mount --yes-wipe-all-disks --flake ".#${HOST}"

sudo -H env NIX_CONFIG="$NIX_CONFIG" \
  nixos-install --no-root-password --flake ".#${HOST}"

sudo -H nixos-enter --root /mnt -c 'id yashs' >/dev/null 2>&1 || {
  echo "User 'yashs' not present in target config" >&2
  exit 1
}

set_passwd() {
  local user=$1
  while true; do
    if sudo -H nixos-enter --root /mnt -c "passwd $user"; then
      echo "Password set for '$user'."
      return 0
    fi
    echo ">>> Password attempt for '$user' failed (mismatch or rejected)." >&2
    echo "    Press Ctrl-C to abort, or try again." >&2
  done
}

set_passwd yashs
set_passwd root

echo "Install complete. Reboot when ready."
