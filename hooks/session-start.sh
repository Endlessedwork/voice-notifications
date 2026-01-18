#!/bin/bash
# Voice Notifications Plugin - Session Start Hook
# Plays a greeting when a new Claude session starts

# Configuration (can be customized)
VOICE="${VOICE_NOTIFICATIONS_VOICE:-Kanya}"
MESSAGE="${VOICE_NOTIFICATIONS_START_MESSAGE:-สวัสดีค่ะ พร้อมทำงานแล้ว}"
FALLBACK_SOUND="/System/Library/Sounds/Blow.aiff"

# Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS - use say command
    say -v "$VOICE" "$MESSAGE" 2>/dev/null || afplay "$FALLBACK_SOUND" 2>/dev/null
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux - use espeak or spd-say
    if command -v espeak &> /dev/null; then
        espeak "$MESSAGE" 2>/dev/null
    elif command -v spd-say &> /dev/null; then
        spd-say "$MESSAGE" 2>/dev/null
    fi
fi
