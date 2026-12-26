# GreedyLabs Tap

[Homebrew](https://brew.sh) formulae and casks maintained by GreedyLabs.

## Install

Use the full name. Homebrew taps the repository and trusts only the item you install.

```sh
brew install greedylabs/tap/<formula>
brew install --cask greedylabs/tap/<cask>
```

## Trust

Homebrew does not load items from third-party taps until you trust them. To use short names such as `brew install <formula>`, trust the whole tap or only the items you need.

Trust the whole tap, including anything added to it later:

```sh
brew tap greedylabs/tap
brew trust greedylabs/tap
```

Trust a single item:

```sh
brew tap greedylabs/tap
brew trust --formula greedylabs/tap/<formula>
brew trust --cask greedylabs/tap/<cask>
```

Run `brew trust` to list what you trust, and `brew untrust greedylabs/tap` to stop trusting the tap.

## Brewfile

```ruby
tap "greedylabs/tap"
brew "greedylabs/tap/<formula>", trusted: true
cask "greedylabs/tap/<cask>", trusted: true
```

## Documentation

See `brew help`, `man brew`, or the [Homebrew documentation](https://docs.brew.sh), including [Tap Trust](https://docs.brew.sh/Tap-Trust).
