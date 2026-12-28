#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  curl unzip zip git build-essential python3-venv python3-pip ca-certificates

if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi

# Load SDKMAN in this non-interactive setup shell.
# SDKMAN initialization expects some optional shell variables to be unset.
# Temporarily disable Bash nounset while loading and using SDKMAN.
set +u
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Resolve real SDKMAN identifiers (for example 17.0.x-tem), not major aliases.
AVAILABLE_JDKS="$(sdk list java 2>/dev/null)"
JDK17_VERSION="$(printf '%s\n' "$AVAILABLE_JDKS" | grep -oE '17\.[0-9]+\.[0-9]+-tem' | sort -Vu | tail -n 1)"
JDK25_VERSION="$(printf '%s\n' "$AVAILABLE_JDKS" | grep -oE '25\.[0-9]+\.[0-9]+-tem' | sort -Vu | tail -n 1)"

if [ -z "$JDK17_VERSION" ] || [ -z "$JDK25_VERSION" ]; then
  echo "SDKMAN could not find both Temurin JDK 17 and JDK 25 releases." >&2
  echo "Available SDKMAN output:" >&2
  printf '%s\n' "$AVAILABLE_JDKS" | grep -E '17\.|25\.' | head -n 30 >&2 || true
  exit 1
fi

sdk install java "$JDK17_VERSION"
sdk install java "$JDK25_VERSION"
set -u

JDK17_HOME="$HOME/.sdkman/candidates/java/$JDK17_VERSION"
JDK25_HOME="$HOME/.sdkman/candidates/java/$JDK25_VERSION"

{
  echo
  echo '# Lunarpride / WebCraft build JDKs'
  printf 'export JDK17_HOME=%q\n' "$JDK17_HOME"
  printf 'export JDK25_HOME=%q\n' "$JDK25_HOME"
  printf 'export PATH="$JDK25_HOME/bin:$PATH"\n'
} >> "$HOME/.bashrc"

echo
echo "Lunarpride build environment prepared."
echo "JDK17_HOME=$JDK17_HOME"
echo "JDK25_HOME=$JDK25_HOME"
echo "Java 17: $("$JDK17_HOME/bin/java" -version 2>&1 | head -n 1)"
echo "Java 25: $("$JDK25_HOME/bin/java" -version 2>&1 | head -n 1)"
echo "Next: provide your own legally obtained Minecraft 26.3 client JAR and assets."
echo "The full WASM link step needs about 12 GB free RAM; use a Codespace with at least 16 GB RAM."
