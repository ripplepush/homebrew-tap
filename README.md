# Ripple's Homebrew tap

The Homebrew formula for the `ripple` CLI of [Ripple](https://ripple.do), the notification service at ripple.do. Send notifications from scripts, servers, and CI, and read and manage your messages from the terminal.

## Install

```bash
brew install ripplepush/tap/ripple
```

Then connect it to your Ripple account and send yourself a first message:

```bash
ripple login
ripple send --title "Hello from Ripple" "The first of many."
```

Update with `brew upgrade ripple`.

## Learn more

- The [CLI guide](https://ripple.do/docs/cli) covers every command, and the other ways to install it: the install script and npm (`ripplepush`).
- Report a problem with the CLI in [`ripplepush/cli`](https://github.com/ripplepush/cli/issues).

Ripple's release workflow writes this README and `Formula/ripple.rb` for each release, so changes made to them here are replaced.
