#!/bin/bash
set -e

echo "Installing sleepwatcher + TeamSpeak auto-quit on sleep..."

if ! command -v brew &>/dev/null; then
  echo "Error: Homebrew is required. Install it from https://brew.sh" >&2
  exit 1
fi

brew install sleepwatcher

MARKER_FILE="$HOME/.teamspeak-was-running"

cat > ~/.sleep << EOF
#!/bin/bash
# Kill any running TeamSpeak and remember which one was open
rm -f "$MARKER_FILE"

# TeamSpeak 3
if killall ts3client_mac 2>/dev/null; then
  echo "TeamSpeak 3 Client" >> "$MARKER_FILE"
fi
# TeamSpeak 5
if killall TeamSpeak 2>/dev/null; then
  echo "TeamSpeak" >> "$MARKER_FILE"
fi
# TeamSpeak 6
if killall "TeamSpeak 6" 2>/dev/null; then
  echo "TeamSpeak 6" >> "$MARKER_FILE"
fi
exit 0
EOF
chmod +x ~/.sleep

cat > ~/.wakeup << EOF
#!/bin/bash
# Reopen only the TeamSpeak version(s) that were running before sleep
if [ -f "$MARKER_FILE" ]; then
  while IFS= read -r app; do
    open -a "\$app" 2>/dev/null
  done < "$MARKER_FILE"
  rm -f "$MARKER_FILE"
fi
exit 0
EOF
chmod +x ~/.wakeup

brew services start sleepwatcher

echo "Done! TeamSpeak will quit on sleep and reopen on wake."
