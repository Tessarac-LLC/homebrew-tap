# Tessarac Homebrew tap

Homebrew formulae for Tessarac command-line tools.

| Tool | Install |
|---|---|
| [`acog`](https://github.com/Tessarac-LLC/acog-cli): short-lived credentials for the ACOG gateway | `brew install tessarac-llc/tap/acog` |

Each formula in `Formula/` builds its tool on your Mac from the release's signed source
archive, pinned by its SHA-256. Homebrew installs Go for the build if needed. Homebrew 7
asks you to trust a formula from a tap the first time you install it.

Each formula is written by its tool's release workflow on every full release; do not edit
it by hand. Pre-releases are not published here. `Casks/` is for prebuilt, notarized macOS
binaries and is empty for now. On Linux, install a tool's `.deb` or `.rpm` from its
releases page.

Every release file is signed; see each tool's README ("Verifying a release").

Licensed under the Apache License 2.0 (see `LICENSE`).
