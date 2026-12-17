#!/bin/sh
set +x
sudo env NIXOS_LABEL="$(date +"%Y-%m-%d %H:%M:%S")" nixos-rebuild switch --flake .#nixos --print-build-logs $@
