#!/bin/sh
set -x
sudo nix-env --delete-generations +3 --profile /nix/var/nix/profiles/system
