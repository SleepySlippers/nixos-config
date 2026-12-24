#!/bin/sh
set -x
set -o pipefail
echo "request sudo rigth for switch"
nix shell nixpkgs#nix-output-monitor nixpkgs#expect -c \
  bash -o pipefail -c \
  'sudo echo "got sudo" && sudo unbuffer nixos-rebuild switch --flake .#nixos --print-build-logs |& nom'
