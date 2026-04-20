#!/bin/bash

# Neovim setup for macOS
# Run from inside ~/mac_nvim (or wherever this folder lives):
#   bash install.sh
# Installs neovim, build deps, LSP servers, tree-sitter CLI, packer.nvim,
# and copies the bundled nvim config into ~/.config/nvim.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "===================================="
echo "Neovim Setup — macOS"
echo "===================================="

if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "This script is macOS-only."
    exit 1
fi

# Homebrew
if ! command -v brew &> /dev/null; then
    echo -e "\n[1/6] Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -x /usr/local/bin/brew ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    echo -e "\n[1/6] Homebrew already installed."
fi

# Xcode CLT
echo -e "\n[2/6] Ensuring Xcode command line tools..."
xcode-select --install 2> /dev/null || echo "Xcode CLT already present."

# Core packages
echo -e "\n[3/6] Installing core packages..."
brew install \
    neovim \
    git \
    cmake \
    ripgrep \
    fd \
    node \
    python \
    tree-sitter-cli \
    lua-language-server

# Python LSP server (pylsp)
echo -e "\n[4/6] Installing python-lsp-server..."
python3 -m pip install --user --break-system-packages python-lsp-server 2>/dev/null \
    || python3 -m pip install --user python-lsp-server

# Packer.nvim
echo -e "\n[5/6] Installing packer.nvim..."
PACKER_PATH="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/packer/start/packer.nvim"
if [[ ! -d "$PACKER_PATH" ]]; then
    git clone --depth 1 https://github.com/wbthomason/packer.nvim "$PACKER_PATH"
else
    echo "packer.nvim already installed."
fi

# Copy bundled nvim config
echo -e "\n[6/6] Installing nvim config..."
NVIM_SRC="$SCRIPT_DIR/nvim"
NVIM_DEST="$HOME/.config/nvim"

if [[ ! -d "$NVIM_SRC" ]]; then
    echo "ERROR: expected config at $NVIM_SRC — is the nvim/ folder next to this script?"
    exit 1
fi

if [[ -d "$NVIM_DEST" ]]; then
    BACKUP="$NVIM_DEST.bak.$(date +%Y%m%d_%H%M%S)"
    echo "Existing $NVIM_DEST found — backing up to $BACKUP"
    mv "$NVIM_DEST" "$BACKUP"
fi

mkdir -p "$NVIM_DEST"
cp -r "$NVIM_SRC"/. "$NVIM_DEST"/
echo "Config installed to $NVIM_DEST"

# PATH hint for pylsp
USER_BIN="$(python3 -m site --user-base)/bin"
if ! echo "$PATH" | grep -q "$USER_BIN"; then
    echo -e "\nAdd this to your shell rc so pylsp is on PATH:"
    echo "  export PATH=\"$USER_BIN:\$PATH\""
fi

cat <<'EOF'

====================================
Installation complete.
====================================

Next steps:
  1. Open nvim
  2. :PackerInstall   (first run — TSUpdate hook may warn; expected)
  3. :qa and reopen
  4. :PackerSync      (now TSUpdate resolves)
  5. :TSInstall <lang>  for any extra parsers

EOF
