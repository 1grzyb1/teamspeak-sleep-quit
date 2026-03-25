# teamspeak-sleep-quit

Automatically quit TeamSpeak when your Mac goes to sleep.

Uses [sleepwatcher](https://formulae.brew.sh/formula/sleepwatcher) — a lightweight daemon that runs scripts on sleep/wake events.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/1grzyb1/teamspeak-sleep-quit/master/install.sh | bash
```

## Uninstall

```bash
brew services stop sleepwatcher
brew uninstall sleepwatcher
rm ~/.sleep
```

## How it works

1. `sleepwatcher` runs as a background service (auto-starts at login)
2. Before sleep, it executes `~/.sleep` which kills the TeamSpeak process
3. That's it — no GUI apps, no accessibility permissions needed
