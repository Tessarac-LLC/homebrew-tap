# Homebrew tap for acog

`acog` gets short-lived ACOG gateway tokens without a stored API key. Source and
documentation: the `acog-cli` repository.

```bash
brew install --cask tessarac-llc/acog/acog
acog --version
```

The cask in `Casks/acog.rb` is written by the `acog-cli` release workflow on every
`vX.Y.Z` release; do not edit it by hand. Pre-releases (`vX.Y.Z-rc.N`) are not
published here.

Every release file is signed; see "Verifying a release" in the `acog-cli` README.
