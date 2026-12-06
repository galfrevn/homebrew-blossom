# Homebrew tap of Blossom

The [Homebrew](https://brew.sh) tap of [Blossom](https://github.com/galfrevn/blossom), the Mac app that puts your coding agents in the notch.

## Install

Blossom runs on a Mac with Apple silicon and macOS 14 or later.

```sh
brew install galfrevn/blossom/blossom
```

That adds this tap and installs Blossom in Applications. It is signed with a Developer ID and notarized by Apple.

## Updates

Blossom updates itself, so `brew upgrade` skips it. The version of this cask is the one a new install starts from.

## Uninstall

`brew uninstall` removes only the app. To take out the hooks Blossom wrote into the configuration of your agents, its data and its tokens, quit Blossom and run this first:

```sh
/Applications/Blossom.app/Contents/MacOS/Blossom --uninstall
brew uninstall --zap galfrevn/blossom/blossom
```

The rest is in the [installation guide](https://blossm.sh/docs/installation).
