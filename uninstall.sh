#!/usr/bin/env bash

# IR-MB // TERMINAL HUB
# KDE Plasma 6 Widget Uninstaller

set -euo pipefail

ID="org.irmb.terminalhub"

if ((EUID == 0)); then
  echo "Do not run this script as root."
  exit 1
fi

if ! command -v kpackagetool6 >/dev/null 2>&1; then
  echo "kpackagetool6 is required."
  exit 1
fi

echo
echo "IR-MB // TERMINAL HUB"
echo "Widget Uninstaller"
echo

echo "Remove the widget from your panel before uninstalling."
echo

read -rp "Remove IR-MB Terminal Hub? [y/N]: " answer

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
  echo "Uninstallation cancelled."
  exit 0
fi

kpackagetool6 \
  --type Plasma/Applet \
  --remove "$ID"

echo
echo "✔ IR-MB Terminal Hub removed."
echo "Your terminal applications were not removed."
