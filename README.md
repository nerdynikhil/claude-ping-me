# claude-ping-me

Plays a notification sound when Claude Code is waiting for your input.

When using Claude Code CLI, Claude sometimes needs user input — choosing an approach, approving a plan, answering a question. If you step away from the screen, you miss it and Claude sits idle. This plugin plays a short chime so you know to come back.

## How it works

Claude Code has a **hooks system**. The `Notification` event fires when Claude needs attention. This plugin hooks into the `idle_prompt` notification and plays a sound.

## Installation

1. Clone or download this repo:
   ```bash
   git clone https://github.com/nerdynikhil/claude-ping-me.git ~/claude-ping-me
   ```

2. Add the plugin path to your Claude Code settings (`~/.claude/settings.json`):
   ```json
   {
     "plugins": ["~/claude-ping-me"]
   }
   ```

3. Restart Claude Code. The next time Claude goes idle waiting for input, you'll hear a ping.

## Requirements

**macOS**: No extra dependencies — uses built-in `afplay`.

**Linux**: Needs one of these audio players installed:
- `mpg123` (recommended) — `sudo apt install mpg123`
- `ffplay` (from ffmpeg) — `sudo apt install ffmpeg`
- `aplay` / `paplay` — usually pre-installed

**Windows** (Git Bash / MSYS2): Uses PowerShell's `MediaPlayer` — no extra dependencies.

## Customization

Want a different sound? Replace `sounds/ping.mp3` with your own MP3 file (keep the filename the same, or update `play-sound.sh`).

## File structure

```
claude-ping-me/
├── .claude-plugin/
│   └── plugin.json       # Plugin manifest
├── hooks/
│   ├── hooks.json         # Hook definitions
│   └── play-sound.sh      # Cross-platform sound player
├── sounds/
│   └── ping.mp3           # Notification chime
├── README.md
└── LICENSE
```

## License

MIT
