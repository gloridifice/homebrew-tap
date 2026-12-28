# Homebrew tap for e

Install [e](https://github.com/gloridifice/e-agent) from its stable GitHub Releases.

```sh
brew tap gloridifice/tap
```

## Desktop (Apple Silicon, macOS 14 or later)

```sh
brew install --cask gloridifice/tap/e-agent
```

Open **e Desktop** in Applications. The app includes the terminal client and local service. It does not link commands onto your shell's `PATH`. Check the [release notes](https://github.com/gloridifice/e-agent/releases/latest) for signing status: Gatekeeper may block builds that are not notarized.

## Terminal (Apple Silicon macOS 14+ or Linux x86-64 with glibc)

```sh
brew install gloridifice/tap/e-agent-tui
e --help
```

The formula installs `e` and `e-server` together. Use one terminal package manager at a time to avoid conflicting commands.

## Updates

Let tasks finish, close the clients and stop `e-server`. Run `brew update`, then `brew upgrade --cask gloridifice/tap/e-agent` or `brew upgrade gloridifice/tap/e-agent-tui`. If you use both, upgrade both before restarting.

The **Refresh stable packages** workflow checks GitHub Latest every six hours and can also be run manually. It checks each digest against `SHA256SUMS` before committing. The update scripts are deployed from [e-agent](https://github.com/gloridifice/e-agent).
