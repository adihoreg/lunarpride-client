#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  curl unzip zip git build-essential python3-venv python3-pip ca-certificates

if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi

# Load SDKMAN in this non-interactive setup shell.
set +u
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Use Amazon Corretto releases confirmed in the user's SDKMAN catalogue.
# Keep the lookup tolerant so a missing match prints a useful error below.
AVAILABLE_JDKS="$(sdk list java 2>/dev/null)"
JDK17_VERSION="$(printf '%s\n' "$AVAILABLE_JDKS" | grep -oE '17\.[0-9]+\.[0-9]+\.[0-9]+-amzn' | sort -Vu | tail -n 1 || true)"
JDK25_VERSION="$(printf '%s\n' "$AVAILABLE_JDKS" | grep -oE '25\.[0-9]+\.[0-9]+\.[0-9]+-amzn' | sort -Vu | tail -n 1 || true)"

if [ -z "$JDK17_VERSION" ] || [ -z "$JDK25_VERSION" ]; then
  echo "SDKMAN could not find Amazon Corretto JDK 17 and JDK 25." >&2
  echo "Matching catalogue entries:" >&2
  printf '%s\n' "$AVAILABLE_JDKS" | grep -E '17\.|25\.' | head -n 30 >&2 || true
  exit 1
fi

echo "Installing JDK 17: $JDK17_VERSION"
sdk install java "$JDK17_VERSION"
echo "Installing JDK 25: $JDK25_VERSION"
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
