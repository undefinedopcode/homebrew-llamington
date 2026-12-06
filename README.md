# homebrew-llamington

Homebrew tap for [Llamington](https://github.com/undefinedopcode/llamington), a
single-binary coding agent for local and cloud models.

## Install

```bash
brew tap undefinedopcode/llamington
brew trust --formula undefinedopcode/llamington/llamington
brew install llamington
```

Or install directly after tapping and trusting:

```bash
brew install undefinedopcode/llamington/llamington
```

The formula builds from source. Homebrew installs the Go and Node build
dependencies automatically; no prebuilt bottle is required.

### Trust

Recent Homebrew versions require third-party taps/formulae to be trusted. The
commands above trust only this formula, which is the narrowest option. If you
prefer to trust every formula in the tap, use:

```bash
brew trust undefinedopcode/llamington
```

Only trust the tap/formula if you trust this repository.

## Upgrade

```bash
brew update
brew upgrade llamington
```

## Development

The formula lives in `Formula/llamington.rb`. It downloads Go modules and npm
packages in the `fetch` phase (network-enabled), then builds the web UI and the
Go binary in the offline `install` phase.

To test locally:

```bash
brew install --build-from-source --formula ./Formula/llamington.rb
brew test llamington
brew audit --new --formula llamington
```