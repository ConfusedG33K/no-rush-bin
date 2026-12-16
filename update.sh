#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")"

echo "Checking latest GitHub release for amone-labs/no-rush..."
release_json="$(curl -fsSL https://api.github.com/repos/amone-labs/no-rush/releases/latest)"

read -r new_ver new_sha < <(python3 -c '
import json, sys
j = json.loads(sys.stdin.read())
ver = j["tag_name"].lstrip("v")
sha = ""
for a in j.get("assets", []):
    if a.get("name") == "no-rush_amd64.AppImage":
        digest = a.get("digest", "")
        if digest.startswith("sha256:"):
            sha = digest.split(":", 1)[1]
print(ver, sha)
' <<< "$release_json")

cur_ver="$(grep -E '^pkgver=' PKGBUILD | cut -d= -f2)"

if [[ "$new_ver" == "$cur_ver" ]]; then
    echo "Already at latest version ($cur_ver)."
    exit 0
fi

echo "Updating $cur_ver -> $new_ver"
sed -i -E "s/^pkgver=.*/pkgver=${new_ver}/" PKGBUILD
sed -i -E "s/^pkgrel=.*/pkgrel=1/" PKGBUILD

if [[ -n "${new_sha:-}" ]]; then
    python3 -c '
import re, sys
ver_sha = sys.argv[1]
txt = open("PKGBUILD").read()
txt = re.sub(
    r"(sha256sums=\(\s*\n\s*\x27)[0-9a-fA-F]+(\x27)",
    r"\g<1>" + ver_sha + r"\2",
    txt,
    count=1,
)
open("PKGBUILD", "w").write(txt)
' "$new_sha"
else
    updpkgsums
fi

makepkg --printsrcinfo > .SRCINFO
echo "Updated PKGBUILD and .SRCINFO to ${new_ver}."
echo "Run 'makepkg -si' to build and install, or pass --install to this script."

if [[ "${1:-}" == "--install" ]]; then
    makepkg -si
fi
