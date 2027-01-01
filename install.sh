#!/bin/sh
# Installs the latest tapes-deck release into ~/.local/bin, plus an app-launcher entry.
#   curl -fsSL https://raw.githubusercontent.com/LilaccFlowerr/tapes-deck/main/install.sh | sh
set -eu

REPO="LilaccFlowerr/tapes-deck"
BIN_DIR="${XDG_BIN_HOME:-$HOME/.local/bin}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"

if [ "$(uname -s)" != "Linux" ] || [ "$(uname -m)" != "x86_64" ]; then
  echo "tapes-deck only has Linux x86_64 builds." >&2
  exit 1
fi

fetch() { # url dest
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$1" -o "$2"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$2" "$1"
  else
    echo "Need curl or wget." >&2
    exit 1
  fi
}

mkdir -p "$BIN_DIR" "$DATA_DIR/applications" "$DATA_DIR/icons/hicolor/scalable/apps"

echo "Downloading tapes-deck..."
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
fetch "https://github.com/$REPO/releases/latest/download/tapes-deck-x86_64-unknown-linux-gnu" "$tmp"
install -m755 "$tmp" "$BIN_DIR/tapes-deck"

raw="https://raw.githubusercontent.com/$REPO/main"
fetch "$raw/assets/icon.svg" "$DATA_DIR/icons/hicolor/scalable/apps/tapes-deck.svg"
fetch "$raw/packaging/tapes-deck.desktop" "$DATA_DIR/applications/tapes-deck.desktop"

echo "Installed to $BIN_DIR/tapes-deck"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: $BIN_DIR is not in your \$PATH. Add this to your shell config:"
     echo "  export PATH=\"$BIN_DIR:\$PATH\"" ;;
esac

echo "Please make sure to install a polkit authentication agent like hyperpolkit or polkit-kde-agent"
echo "For more info: https://wiki.archlinux.org/title/Polkit"
