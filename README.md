# teamspeak-sleep-quit

Automatically quit TeamSpeak when your Mac goes to sleep, and reopen it on wake.

Supports TeamSpeak 3, 5, and 6.

Uses [sleepwatcher](https://formulae.brew.sh/formula/sleepwatcher) — a lightweight daemon that runs scripts on sleep/wake events.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/1grzyb1/teamspeak-sleep-quit/master/install.sh | bash
```

## Uninstall

```bash
brew services stop sleepwatcher
brew uninstall sleepwatcher
rm ~/.sleep ~/.wakeup ~/.teamspeak-was-running
```

## How it works

1. `sleepwatcher` runs as a background service (auto-starts at login)
2. Before sleep, `~/.sleep` kills any running TeamSpeak and records which version was open
3. On wake, `~/.wakeup` reopens only the version that was previously running
