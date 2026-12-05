# homebrew-tap

Homebrew packages for [BotHub Code](https://github.com/bothubcode/Code), the AI coding agent on
[BotHub](https://bothub.chat) models.

## Terminal app

macOS and Linux:

```bash
brew install bothubcode/tap/bothub-code
```

Then run `bothub-code` and connect your BotHub API key. Update with `brew upgrade` or `bothub-code upgrade`.

## Desktop app

macOS 13 or later on Apple silicon:

```bash
brew install --cask bothubcode/tap/bothub-code-desktop
```

The app updates itself.

## Trusting the tap

Homebrew loads packages from third-party taps only once you trust them. Installing by the full name, as above,
trusts that package. If you added the tap with `brew tap bothubcode/tap` and want to install by the short name, trust
the tap first:

```bash
brew trust bothubcode/tap
```
