# Cloud build environment (GitHub Codespaces)

This repository includes a Codespaces development container for the WebCraft 26.3 build tools.

## Create the environment

1. Open https://github.com/adihoreg/lunarpride-client
2. Select **Code → Codespaces → Create codespace on main**.
3. If offered, choose a machine with **at least 16 GB RAM**. The WebCraft linker requests 12 GB of free memory; smaller machines may fail. Larger machine types may require paid quota or billing.
4. Wait for the container setup to finish. It installs Python 3.12, Node.js 22, Rust, and Temurin JDK 17 and JDK 25.

## Required game input

The build script does not download Minecraft. A complete build needs the Minecraft 26.3 client JAR and assets from a launcher installation you are authorized to use. Do not commit these files to this repository or publish them as GitHub artifacts. Never share your Microsoft password or session tokens.

After placing your own game data in the Codespace, open a terminal and run:

```bash
source "$HOME/.bashrc"
python3 build.py all --jdk17 "$JDK17_HOME" --jdk25 "$JDK25_HOME" --minecraft-dir "$HOME/.minecraft"
```

Change `--minecraft-dir` if your authorized launcher data is stored elsewhere. A successful build produces `site/`; that folder, not the repository root, is the playable static website output.

## Current limitations

- Codespaces availability, machine sizes, and included hours depend on your GitHub plan and quota.
- The full WebAssembly link step is memory-intensive and can take a long time.
- This setup only prepares the build environment. It does not contain Minecraft files and does not claim that the game has been built.
- Do not change Cloudflare Pages to publish `site/` until a complete build has produced and validated that directory.
