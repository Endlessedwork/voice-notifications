# Voice Notifications Plugin for Claude Code

Play voice notifications when Claude finishes a task or waits for your input. Perfect for multitasking!

## Features

- **Task Complete Notification**: Hear "เสร็จแล้วค่ะ" when Claude finishes
- **Waiting for Input**: Hear "รอคำตอบค่ะ" when Claude needs your response
- **Customizable**: Change voice and messages to your preference
- **Cross-platform**: Supports macOS (native) and Linux (via espeak)

## Installation

### Option 1: Clone from GitHub
```bash
cd ~/.claude/plugins
git clone https://github.com/Endlessedwork/voice-notifications.git
```

### Option 2: Manual Installation
1. Create the plugin directory:
   ```bash
   mkdir -p ~/.claude/plugins/voice-notifications/hooks
   ```

2. Copy all files from this repository to `~/.claude/plugins/voice-notifications/`

3. Make hooks executable:
   ```bash
   chmod +x ~/.claude/plugins/voice-notifications/hooks/*.sh
   ```

### Enable the Plugin
Add to your `~/.claude/settings.json`:
```json
{
  "enabledPlugins": {
    "voice-notifications": true
  }
}
```

## Configuration

Edit `~/.claude/plugins/voice-notifications/voice-notifications.local.md` to customize:

```yaml
---
voice: Kanya              # macOS voice name
done_message: เสร็จแล้วค่ะ   # Message when task completes
waiting_message: รอคำตอบค่ะ  # Message when waiting for input
enabled: true
---
```

### Available Voices (macOS)

**Thai voices:**
- Kanya (female)
- Narisa (female)

**English voices:**
- Samantha (female)
- Alex (male)
- Victoria (female)

Run `say -v ?` to see all available voices on your system.

## Environment Variables

You can also configure via environment variables:
- `VOICE_NOTIFICATIONS_VOICE` - Voice name
- `VOICE_NOTIFICATIONS_DONE_MESSAGE` - Done message
- `VOICE_NOTIFICATIONS_WAITING_MESSAGE` - Waiting message

## Requirements

### macOS
- Built-in `say` command (pre-installed)

### Linux
- `espeak` or `spd-say` package
  ```bash
  # Ubuntu/Debian
  sudo apt install espeak

  # Fedora
  sudo dnf install espeak
  ```

## License

MIT License - Feel free to modify and share!

## Author

Created by Endlessedwork
