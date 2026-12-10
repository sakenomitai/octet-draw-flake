#!/usr/bin/env bash
# Bump package.nix to the latest Octet Draw GitHub release.
set -euo pipefail
cd "$(dirname "$0")"

tag=$(curl -fsSL https://api.github.com/repos/SamChemMan/Octet-Draw/releases/latest |
	sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p')
version=${tag#v}
current=$(sed -n 's/^  version = "\([^"]*\)".*/\1/p' package.nix)

if [[ "$version" == "$current" ]]; then
	echo "Already at latest version $current"
	exit 0
fi

url="https://github.com/SamChemMan/Octet-Draw/releases/download/v${version}/Octet.Draw_${version}_amd64.deb"
hash=$(nix store prefetch-file --json "$url" | sed -n 's/.*"hash":"\([^"]*\)".*/\1/p')

sed -i -E \
	-e "s|^(  version = )\"[^\"]*\"|\1\"${version}\"|" \
	-e "s|^(    hash = )\"[^\"]*\"|\1\"${hash}\"|" \
	package.nix

echo "Updated $current -> $version ($hash)"
