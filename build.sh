#!/usr/bin/env bash

# IR-MB // TERMINAL HUB
# Release Builder

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

PACKAGE="$ROOT/package"
DIST="$ROOT/dist"

mkdir -p "$DIST"

python3 - "$PACKAGE" "$DIST" <<'PY'
import json
import re
import sys
import hashlib

from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

package = Path(sys.argv[1])
dist = Path(sys.argv[2])

metadata = json.loads(
    (package / "metadata.json").read_text(encoding="utf-8")
)

plugin = metadata["KPlugin"]

if plugin["Id"] != "org.irmb.terminalhub":
    raise SystemExit("Unexpected widget identifier.")

version = plugin["Version"]

if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    raise SystemExit("Invalid version.")

files = [
    "metadata.json",
    "contents/ui/main.qml",
    "contents/images/terminal-hub.svg",
]

for name in files:
    path = package / name

    if not path.is_file() or path.is_symlink():
        raise SystemExit(f"Missing or invalid file: {name}")

output = dist / f"IR-MB-Terminal-Hub-v{version}.plasmoid"

with ZipFile(output, "w", ZIP_DEFLATED) as archive:
    for name in files:
        archive.write(package / name, name)

with ZipFile(output) as archive:
    if archive.testzip() is not None:
        raise SystemExit("Archive validation failed.")

digest = hashlib.sha256(output.read_bytes()).hexdigest()

checksum = output.with_suffix(".plasmoid.sha256")

checksum.write_text(
    f"{digest}  {output.name}\n",
    encoding="utf-8"
)

print()
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print(" IR-MB // TERMINAL HUB")
print(" RELEASE BUILDER")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print()
print(f"✔ Version: {version}")
print(f"✔ Package: {output.name}")
print(f"✔ Size: {output.stat().st_size} bytes")
print("✔ ZIP integrity verified")
print("✔ SHA256 generated")
print()
print(f"Output: {dist}")
print()
print("Hello, friend.")
PY
