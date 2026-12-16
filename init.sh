#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

export NIX_CONFIG="experimental-features = nix-command flakes"

echo "Available hosts:"
select HOST in tuf-laptop-amd vm-x64-kvm; do
  [[ -n $HOST ]] && break
done
[[ -n $HOST ]] || {
  echo "No host selected"; exit 1
}

# DEVICE=$(sed -n 's/.*device *= *"\([^"]*\)".*/\1/p' machines/disko-config.nix | head -n1)
# echo
# echo "Host:    ${HOST}"
# echo "Disk:    ${DEVICE:-unknown — check machines/disko-config.nix!}"
# echo
# echo ">>> WARNING: this WIPES ALL DATA on ${DEVICE:-the target disk}."
# read -rp "Type the disk device to continue: " answer
# [ "$answer" = "$DEVICE" ] || {
#   echo "Aborted."; exit 1
# }

sudo -E nix run github:nix-community/disko/latest -- \
  --mode destroy,format,mount --yes-wipe-all-disks --flake ".#${HOST}"

sudo -E nixos-install --no-root-password --flake ".#${HOST}"

sudo nixos-enter --root /mnt -c 'passwd yashs'
sudo nixos-enter --root /mnt -c 'passwd root'

echo "Install complete. Reboot when ready."
