# Yap for Homebrew

Install [Yap](https://yapapp.cc/mac), the private dictation app for Mac:

```sh
brew tap founden-bot/yap
brew trust --cask founden-bot/yap/yap
brew install --cask founden-bot/yap/yap
```

(Recent Homebrew versions load casks from taps outside Homebrew only after you trust them, which is the second line.)

Hold the Fn key, speak, let go: the text appears where your cursor is, in any app (Slack, Mail, Cursor, Claude Code, your terminal, Google Docs). Speech recognition runs on your Mac with NVIDIA's Parakeet model, so your voice never leaves the computer and it keeps working offline.

- **Apple Silicon Mac, macOS 13 or later.** The cask installs the same notarized build as the [download page](https://yapapp.cc/download) and always fetches the current release.
- **Updates itself.** Yap installs its own updates, so `brew upgrade` has nothing to do for it (`auto_updates true`).
- **25 languages**, custom words for names and jargon (Words), hands-free mode (hold Fn, press Space).

## What it costs

You can dictate for a few minutes right after installing. Then Yap asks for an email address (a code, no password) and gives you 3 free days of Yap Pro, no card.

| Plan | Price | Where |
|---|---|---|
| Yap Pro, monthly | $6.90 a month | [yapapp.cc/pricing](https://yapapp.cc/pricing) |
| Yap Pro, yearly | $69 a year (10-day trial) | [yapapp.cc/pricing](https://yapapp.cc/pricing) |
| One year, paid once | $69, no renewal | [yapapp.cc/pricing#prepaid](https://yapapp.cc/pricing#prepaid) |
| Team pack (3+ people) | from $55.20 per person a year | [yapapp.cc/teams](https://yapapp.cc/teams#order) |

One licence covers the Mac, Windows, iPhone and Android apps. Prices on the site are shown in your currency.

## Uninstall

```sh
brew uninstall --cask yap          # removes the app
brew uninstall --zap --cask yap    # also removes your settings, history and downloaded speech models
```

## Notes

- The cask downloads from `https://yapapp.cc/api/desktop/download`, which redirects to the current notarized release on yapapp.cc. The CI in this repository installs the cask on a clean Apple Silicon runner on every change and checks the app's notarization.
- Yap is made by O-mega Enterprise Inc. Questions: [yapapp.cc/support](https://yapapp.cc/support).
