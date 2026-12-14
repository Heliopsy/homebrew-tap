# Heliopsy Homebrew tap

Homebrew formulas for [scrim](https://github.com/Heliopsy/scrim) and
[tix](https://github.com/Heliopsy/tix), for macOS and Linux on x86-64 and arm64.

| Formula | What it installs | Licence |
| --- | --- | --- |
| `scrim` | Keeps secret values away from LLM providers while AI agents keep working. [heliopsy.cc/scrim](https://heliopsy.cc/scrim/) | AGPL-3.0-only |
| `tix` | Task management for humans and LLM agents. [tix.red](https://tix.red) | AGPL-3.0-or-later |

## Install

```sh
brew install heliopsy/tap/scrim
brew install heliopsy/tap/tix
```

or `brew tap heliopsy/tap` once, then `brew install scrim tix`. Shell completions for bash, zsh and
fish are installed with each formula.

Upgrade with `brew upgrade`. `scrim update` and `tix update` see a binary in Homebrew's Cellar and
refuse to replace it, so updates always come through `brew upgrade`.

## How the formulas are updated

Each formula installs the release archive published on GitHub by the project's own release
workflow, pinned by the sha256 that release lists in its signed `checksums.txt`. When scrim or tix
publishes a release, its release workflow updates the formula here. `brew livecheck heliopsy/tap/scrim`
shows whether a formula is behind the latest release.

CI runs `brew style`, `brew audit --strict --online`, and installs and tests every formula on Linux
and macOS, x86-64 and arm64, for every change.

To check a release archive yourself (signature, checksum and build provenance), follow the
project's install guide: [scrim](https://github.com/Heliopsy/scrim/blob/main/docs/install.md),
[tix](https://github.com/Heliopsy/tix#install).

## Issues

Bugs in scrim or tix belong in their repositories:
[scrim issues](https://github.com/Heliopsy/scrim/issues),
[tix issues](https://github.com/Heliopsy/tix/issues). Open an issue here only for a problem with a
formula: it fails to install, points at the wrong release, or lags behind one.
Vulnerabilities: see [SECURITY.md](SECURITY.md).

## Licence

The files in this repository are under the [BSD 2-Clause licence](LICENSE), as Homebrew's own
formulas are. That covers the formulas only. The programs they install keep their own licences:
scrim is AGPL-3.0-only and tix is AGPL-3.0-or-later.
