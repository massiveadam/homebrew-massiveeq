# MassiveEQ Homebrew tap

Install the Apple Silicon build of [MassiveEQ](https://massiveeq.org/#macos).
The app needs macOS 14.2 or later.

```sh
brew tap massiveadam/massiveeq
brew trust --cask massiveadam/massiveeq/massiveeq
brew install --cask massiveadam/massiveeq/massiveeq
```

This tap checks the SHA-256 of the official release ZIP. The app is ad hoc
signed and is not notarized. The cask removes the quarantine flag from the
installed app so macOS opens it without the first-launch prompt.

To update, quit MassiveEQ and run `brew upgrade --cask massiveadam/massiveeq/massiveeq`.
Add `--zap` when uninstalling only if you want to delete your local profiles
and settings too.

The [release ZIP and Finder install instructions](https://massiveeq.org/#macos)
are available for installing directly.
