---
name: claude-ping-me
description: Plays a notification sound when Claude Code is waiting for your input
---

# claude-ping-me

You give Claude a task. You switch tabs. Claude pings you when it needs you. Never miss a prompt again.

## Install

```bash
npx skills add nerdynikhil/claude-ping-me -g -y
```

That's it. Works with Claude Code, Cursor, Copilot, Windsurf, and 30+ other agents.

## What it does

Plays a short chime when:
- Claude **finishes responding** and is waiting for your next prompt
- Claude has been **idle** and needs your input (approve a plan, pick an approach, etc.)

## Platform support

- **macOS** — uses built-in `afplay` (no dependencies)
- **Linux** — uses `mpg123`, `ffplay`, or `paplay`
- **Windows** — uses PowerShell `MediaPlayer`

## Customization

Replace `sounds/ping.mp3` with any MP3 file to use your own sound.
