#!/usr/bin/env bash
# play-sound.sh — Cross-platform notification sound player
# Plays the bundled ping.mp3 when Claude is waiting for user input.

set -euo pipefail

# Resolve the plugin root directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(dirname "$SCRIPT_DIR")}"
SOUND_FILE="$PLUGIN_ROOT/sounds/ping.mp3"

if [ ! -f "$SOUND_FILE" ]; then
  echo "Error: Sound file not found at $SOUND_FILE" >&2
  exit 1
fi

case "$(uname -s)" in
  Darwin)
    # macOS — built-in audio player
    afplay "$SOUND_FILE" &
    ;;
  Linux)
    # Linux — try players in order of preference
    if command -v mpg123 &>/dev/null; then
      mpg123 -q "$SOUND_FILE" &
    elif command -v ffplay &>/dev/null; then
      ffplay -nodisp -autoexit -loglevel quiet "$SOUND_FILE" &
    elif command -v paplay &>/dev/null; then
      # PulseAudio — needs wav, but try anyway for compatibility
      paplay "$SOUND_FILE" &
    elif command -v aplay &>/dev/null; then
      # ALSA — needs wav, but try anyway for compatibility
      aplay -q "$SOUND_FILE" &
    else
      echo "Error: No supported audio player found. Install mpg123 or ffplay." >&2
      exit 1
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*)
    # Windows (Git Bash / MSYS2 / Cygwin)
    powershell.exe -NoProfile -Command "
      Add-Type -AssemblyName PresentationCore
      \$player = New-Object System.Windows.Media.MediaPlayer
      \$player.Open([Uri]::new('$SOUND_FILE'))
      \$player.Play()
      Start-Sleep -Seconds 3
    " &
    ;;
  *)
    echo "Error: Unsupported OS — $(uname -s)" >&2
    exit 1
    ;;
esac
