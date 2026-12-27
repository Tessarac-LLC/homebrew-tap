# Homebrew tap for acog

[`acog`](https://github.com/Tessarac-LLC/acog-cli) gives your tools short-lived
credentials for the ACOG gateway, so nothing on your machine holds a long-lived API
key.

```bash
brew install tessarac-llc/acog/acog
acog --version
```

The cask in `Casks/acog.rb` installs the macOS binaries. It is written by the
`acog-cli` release workflow on every `vX.Y.Z` release; do not edit it by hand.
Pre-releases are not published here. On Linux, install the `.deb` or `.rpm` from the
[acog releases](https://github.com/Tessarac-LLC/acog-cli/releases).

Every release file is signed; see "Verifying a release" in the
[acog README](https://github.com/Tessarac-LLC/acog-cli#verifying-a-release).

Licensed under the Apache License 2.0 (see `LICENSE`).
