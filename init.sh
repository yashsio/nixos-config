#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "Available hosts:"
select HOST in tuf-laptop-amd vm-x64-kvm; do
  [[ -n $HOST ]] && break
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

sudo -H nixos-enter --root /mnt -c 'passwd yashs'
sudo -H nixos-enter --root /mnt -c 'passwd root'

echo "Install complete. Reboot when ready."
