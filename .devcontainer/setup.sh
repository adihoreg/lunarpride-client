#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  curl unzip zip git build-essential python3-venv python3-pip ca-certificates

if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi

# SDKMAN installs separate JDKs because WebCraft needs both Java 17 and Java 25.
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk install java 17-tem
sdk install java 25-tem

cat >> "$HOME/.bashrc" <<'EOF'

# Lunarpride / WebCraft build JDKs
export JDK17_HOME="$HOME/.sdkman/candidates/java/17-tem"
export JDK25_HOME="$HOME/.sdkman/candidates/java/25-tem"
EOF

echo
echo "Lunarpride build environment prepared."
echo "JDK17_HOME=$HOME/.sdkman/candidates/java/17-tem"
echo "JDK25_HOME=$HOME/.sdkman/candidates/java/25-tem"
echo "Next: add your own legally obtained Minecraft 26.3 client jar and assets to the Codespace."
echo "The full WASM link step needs about 12 GB free RAM; choose a Codespace with at least 16 GB RAM."
