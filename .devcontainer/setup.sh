#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  curl unzip zip git build-essential python3-venv python3-pip ca-certificates

if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi

source "$HOME/.sdkman/bin/sdkman-init.sh"

# Install the latest Temurin release in each required major version.
sdk install java 17-tem
sdk install java 25-tem

JDK17_HOME="$(find "$HOME/.sdkman/candidates/java" -maxdepth 1 -type d -name '17.*-tem' | sort -V | tail -n 1)"
JDK25_HOME="$(find "$HOME/.sdkman/candidates/java" -maxdepth 1 -type d -name '25.*-tem' | sort -V | tail -n 1)"
if [ -z "$JDK17_HOME" ] || [ -z "$JDK25_HOME" ]; then
  echo "Could not locate both installed Temurin JDKs." >&2
  exit 1
fi

{
  echo
  echo '# Lunarpride / WebCraft build JDKs'
  printf 'export JDK17_HOME=%q\n' "$JDK17_HOME"
  printf 'export JDK25_HOME=%q\n' "$JDK25_HOME"
} >> "$HOME/.bashrc"

echo
echo "Lunarpride build environment prepared."
echo "JDK17_HOME=$JDK17_HOME"
echo "JDK25_HOME=$JDK25_HOME"
echo "Java 17: $("$JDK17_HOME/bin/java" -version 2>&1 | head -n 1)"
echo "Java 25: $("$JDK25_HOME/bin/java" -version 2>&1 | head -n 1)"
echo "Next: provide your own legally obtained Minecraft 26.3 client JAR and assets."
echo "The full WASM link step needs about 12 GB free RAM; use a Codespace with at least 16 GB RAM."
