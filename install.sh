#!/usr/bin/env bash

# IR-MB // TERMINAL HUB
# KDE Plasma 6 Widget Installer
# https://github.com/Irmb7108/IR-MB-Terminal-Hub

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

ID="org.irmb.terminalhub"
PACKAGE="$ROOT/package"

DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
TARGET="$DATA_HOME/plasma/plasmoids/$ID"

RED='\033[1;31m'
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

echo -e "${CYAN}"
cat <<'EOF'

    ██╗██████╗       ███╗   ███╗██████╗
    ██║██╔══██╗      ████╗ ████║██╔══██╗
    ██║██████╔╝█████╗██╔████╔██║██████╔╝
    ██║██╔══██╗╚════╝██║╚██╔╝██║██╔══██╗
    ██║██║  ██║      ██║ ╚═╝ ██║██████╔╝
    ╚═╝╚═╝  ╚═╝      ╚═╝     ╚═╝╚═════╝

         T E R M I N A L   H U B
          R E D   P R O T O C O L

EOF
echo -e "${RESET}"

if ((EUID == 0)); then
  echo -e "${RED}Do not run this installer as root.${RESET}"
  exit 1
fi

for cmd in kpackagetool6 systemd-run; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo -e "${RED}Missing dependency: $cmd${RESET}"
    exit 1
  fi
done

for file in \
  metadata.json \
  contents/ui/main.qml \
  contents/images/terminal-hub.svg; do
  if [[ ! -f "$PACKAGE/$file" ]]; then
    echo -e "${RED}Missing file: $file${RESET}"
    exit 1
  fi
done

echo -e "${CYAN}Checking supported terminals...${RESET}"

terminals=(
  alacritty
  ghostty
  kitty
  wezterm
  konsole
  foot
)

for terminal in "${terminals[@]}"; do
  if [[ -x "/usr/bin/$terminal" ]]; then
    echo -e "${GREEN}  ✔ $terminal${RESET}"
  else
    echo -e "${YELLOW}  - $terminal not installed${RESET}"
  fi
done

echo

if [[ -d "$TARGET" ]]; then

  echo -e "${YELLOW}Existing installation detected.${RESET}"

  read -rp "Upgrade Terminal Hub? [Y/n]: " answer
  answer="${answer:-Y}"

  if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 0
  fi
  BACKUP_ROOT="$HOME/.local/state/irmb-terminalhub/backups"

  mkdir -p "$BACKUP_ROOT"

  BACKUP="$(mktemp -d "$BACKUP_ROOT/backup-XXXXXXXX")"

  cp -a "$TARGET" "$BACKUP/"

  echo -e "${GREEN}Backup: $BACKUP${RESET}"

  kpackagetool6 \
    --type Plasma/Applet \
    --upgrade "$PACKAGE"

else

  kpackagetool6 \
    --type Plasma/Applet \
    --install "$PACKAGE"

fi

echo
echo -e "${GREEN}✔ Terminal Hub installed successfully.${RESET}"
echo
echo "Right-click your panel and select Add Widgets."
echo "Search for: IR-MB Terminal Hub"
echo
echo -e "${CYAN}Hello, friend.${RESET}"
