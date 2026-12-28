# flygraph-ai/homebrew-tap

This repository is the Homebrew tap for `flygraph`, the command-line interface for `flygraph-core`.

## Install

Install the tap and `flygraph` with one command:

```sh
brew install flygraph-ai/tap/flygraph
```

You can also add the tap first:

```sh
brew tap flygraph-ai/tap
brew install flygraph
```

## Verify

Run this command:

```sh
flygraph --version
```

The command prints JSON with the installed version, for example `{"ok":true,"name":"flygraph","version":"2.2.1"}`.

## Upgrade

Get the latest formula, then upgrade:

```sh
brew update
brew upgrade flygraph
```

## Uninstall

Remove `flygraph`:

```sh
brew uninstall flygraph
```

Remove the tap:

```sh
brew untap flygraph-ai/tap
```

## Source

The release archives are on the [flygraph releases page](https://github.com/flygraph-ai/flygraph/releases).
Each release has a `SHA256SUMS.txt` file with the SHA-256 checksum of each archive.

License: MIT
