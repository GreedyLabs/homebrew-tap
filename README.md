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

## Formulae

| Name | Description |
| --- | --- |
| [claudev](https://github.com/GreedyLabs/claudev) | Vertex AI wrapper for Claude Code |
| [execs](https://github.com/daeho-ro/execs) | Execute shell command on the ECS Fargate |
| [granter-cli](https://github.com/granter-biz) | Granter command-line tool |
| [ncloud-cli](https://cli.ncloud-docs.com/docs/guide) | Command-line interface for Naver Cloud Platform |
| [tinyxml](https://sourceforge.net/projects/tinyxml/) | XML parser |
| [whale-reaper](https://github.com/daeho-ro/whale-reaper) | Monitor and cut the CPU usage of Whale Helper |

## Casks

| Name | Description |
| --- | --- |
| [boring-notch](https://theboring.name/) | Transform Space: Not so boring Notch |
| [claude-usage-tracker](https://github.com/hamed-elfayome/Claude-Usage-Tracker) | Native menu bar app for tracking Claude AI usage limits in real-time |
| [co-molib](https://www.co-molib.com/) | Developer productivity timer and app usage tracker |
| [matchumbeop](https://github.com/ssut/Matchumbeop) | Korean Spell Checker |
| [qstudio](https://www.timestored.com/qstudio/) | Free SQL Analysis Tool |
| [relagit](https://rela.dev/) | Elegant solution to graphical version control |
| [seoul-library-viewer](https://elib.seoul.go.kr/) | Viewer for Seoul Library resources |
| [skitch](https://evernote.com/products/skitch) | Screen capture tool with mark up and sharing features |
| [space-cadet-pinball](https://github.com/k4zmu2a/SpaceCadetPinball) | 3D Pinball for Windows - Space Cadet |
| [surfer-app](https://surfsup.ai/) | Digital footprint exporter |
| [usage4claude](https://github.com/f-is-h/Usage4Claude) | Monitor your Claude AI 5-hour/7-day usage quota in real-time on the menubar |
| [wireguard-statusbar](https://github.com/aequitas/macos-menubar-wireguard) | Menubar icon for WireGuard/wg-quick |

Some casks need an extra step after installation, such as allowing an unsigned app. Run `brew info --cask greedylabs/tap/<cask>` to see it.

## Documentation

See `brew help`, `man brew`, or the [Homebrew documentation](https://docs.brew.sh), including [Tap Trust](https://docs.brew.sh/Tap-Trust).
