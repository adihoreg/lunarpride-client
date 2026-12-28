# Cloud build environment (GitHub Codespaces)

This repository includes a Codespaces development container for the WebCraft 26.3 build tools.

## Create the environment

1. Open the repository on GitHub: https://github.com/adihoreg/lunarpride-client
2. Select **Code → Codespaces → Create codespace on main**.
3. In the machine-type selector, choose **at least 16 GB RAM** if your account offers it. The WebCraft linker requests 12 GB of free memory; smaller machines may fail.
4. Wait for the container setup to finish. It installs Python 3.12, Node.js 22, Rust, and separate Temurin JDK 17 and JDK 25 installations.

## Required game input

The build script explicitly does not download Minecraft. You must supply the Minecraft 26.3 client JAR, its version metadata/libraries, and the launcher's assets from an installation you are authorized to use. Do not commit these files to this repository or upload them as public GitHub artifacts.

After placing the files in the Codespace, run:

```bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
export JDK17_HOME="$HOME/.sdkman/candidates/java/17-tem"
export JDK25_HOME="$HOME/.sdkman/candidates/java/25-tem"
python3 build.py all --jdk17 "$JDK17_HOME" --jdk25 "$JDK25_HOME" --minecraft-dir "$HOME/.minecraft"
```

Adjust `--minecraft-dir` to the location where your own launcher data is stored. The build produces `site/`; that folder, not the repository root, is the playable static website output.

## Important limitations

- Codespaces availability and 16 GB machine types depend on your GitHub plan and quota.
- The full engine link is memory-intensive and can take a long time.
- This setup only prepares the build environment. It does not contain Minecraft files and does not claim that the game has been built.
- Do not configure Cloudflare Pages to publish `site/` until a complete build has produced and validated that directory.
