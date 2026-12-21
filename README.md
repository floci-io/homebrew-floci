<p align="center">
  <img src="https://raw.githubusercontent.com/floci-io/.github/main/floci.svg#gh-light-mode-only" alt="Floci" width="500" />
  <img src="https://github.com/user-attachments/assets/edfff8b3-926c-471e-9549-77fb90a21b49#gh-dark-mode-only" alt="Floci" width="500" />
</p>

<p align="center">
  <strong>Any Cloud. Locally.</strong><br />
  Light, fluffy, and always free: the official Floci Homebrew tap<br />
  No account. No auth token. No feature gates.
</p>

<p align="center">
  <a href="https://github.com/floci-io/floci-cli/releases/latest"><img src="https://img.shields.io/github/v/release/floci-io/floci-cli?label=CLI%20release&color=blue" alt="Latest CLI release"></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/license-MIT-green" alt="License: MIT"></a>
  <a href="https://github.com/floci-io/homebrew-floci/stargazers"><img src="https://img.shields.io/github/stars/floci-io/homebrew-floci?style=flat" alt="GitHub Stars"></a>
</p>

<p align="center">
  <a href="#installation">Install</a> ·
  <a href="#quick-start">Quick Start</a> ·
  <a href="#supported-platforms">Platforms</a> ·
  <a href="https://github.com/floci-io/floci-cli#readme">CLI Docs</a>
</p>

---

## What is this?

The official Homebrew tap for [Floci CLI](https://github.com/floci-io/floci-cli).
Install one native binary to start, stop and manage your local **AWS, Azure, GCP and OCI**
emulators on macOS or Linux. Keep using your existing cloud CLIs and SDKs.

## Installation

```sh
brew install floci-io/floci/floci
```

One command adds the tap and installs the CLI. No Java runtime required.

## Quick Start

Have Docker running and the AWS CLI installed, then:

```sh
floci start                  # Start the local AWS emulator (the default cloud)
floci doctor                 # Check your environment
eval "$(floci env)"           # Connect your AWS CLI and SDKs (bash / zsh)

aws s3 mb s3://my-bucket      # Create a local bucket
floci stop                   # Stop the emulator
```

Working with another cloud? Start it with `floci az start`, `floci gcp start` or
`floci oci start`. See the [CLI quick starts](https://github.com/floci-io/floci-cli#quick-start)
for each cloud's setup and environment commands.

## Supported platforms

The formula installs a prebuilt native binary for your platform:

| OS | Architecture | Binary |
|---|---|---|
| macOS | Apple Silicon (arm64) | `floci-darwin-arm64` |
| macOS | Intel (x86_64) | `floci-darwin-amd64` |
| Linux | arm64 | `floci-linux-arm64` |
| Linux | x86_64 | `floci-linux-amd64` |

## Upgrade

```sh
brew update
brew upgrade floci
```

Homebrew manages this installation. Use `brew upgrade floci` to update the CLI.

## Uninstall

```sh
brew uninstall floci
brew untap floci-io/floci
```

## Other install methods

For Windows, install scripts and the Java fallback, see
[CLI installation](https://github.com/floci-io/floci-cli#installation).

## Community

- [Slack](https://floci.io/slack): questions and community chat
- [GitHub Discussions](https://github.com/orgs/floci-io/discussions): ideas and proposals
- [Tap issues](https://github.com/floci-io/homebrew-floci/issues): Homebrew installation problems
- [CLI issues](https://github.com/floci-io/floci-cli/issues): CLI bugs and feature requests

## License

MIT. See [LICENSE](LICENSE).

---

<div align="center">

Floci™ is a trademark of Hector Ventura. Code is MIT-licensed; see
[TRADEMARK.md](https://github.com/floci-io/.github/blob/main/TRADEMARK.md) for name and logo use.

</div>
