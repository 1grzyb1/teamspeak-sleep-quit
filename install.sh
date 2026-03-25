#!/bin/bash
set -e

echo "Installing sleepwatcher + TeamSpeak auto-quit on sleep..."

if ! command -v brew &>/dev/null; then
  echo "Error: Homebrew is required. Install it from https://brew.sh" >&2
  exit 1
fi

brew install sleepwatcher

cat > ~/.sleep << 'EOF'
#!/bin/bash
killall ts3client_mac 2>/dev/null
exit 0
EOF
chmod +x ~/.sleep

brew services start sleepwatcher

echo "Done! TeamSpeak will now quit automatically when your Mac goes to sleep."
