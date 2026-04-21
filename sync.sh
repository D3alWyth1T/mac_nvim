#!/bin/bash

# Quick sync: push bundled nvim/ config into ~/.config/nvim on this Mac.
# Use after editing files in this repo instead of re-running install.sh.
#   bash sync.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVIM_SRC="$SCRIPT_DIR/nvim"
NVIM_DEST="$HOME/.config/nvim"

if [[ ! -d "$NVIM_SRC" ]]; then
    echo "ERROR: expected config at $NVIM_SRC"
    exit 1
fi

mkdir -p "$NVIM_DEST"
rsync -av --exclude 'plugin/packer_compiled.lua' "$NVIM_SRC"/ "$NVIM_DEST"/
echo "Synced $NVIM_SRC → $NVIM_DEST"
