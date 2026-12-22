#!/usr/bin/env bash
set -euo pipefail

export PIBOLT_HOME="/etc/skel/"
export HOME="/etc/skel/"

EXTENSIONS=(
    "billion-context"
    "bumpyclock/pi-statusbar"
    "pi-notify-agent"
    "pi-cache-optimizer"
    "pi-markdown-preview"
    "pi-web-access"
    "opensec-pi-subagents"
    "ponytail"
    "pi-maestro"
    "pi-time-heist"
    "pi-fork-off"
    "pi-pluck"
    "pi-fresh"
)

for ext in "${EXTENSIONS[@]}"; do
    echo "Installing extension: ${ext}..."
    "/usr/bin/pi" install "npm:${ext}" || {
        echo "Warning: Extension ${ext} failed to install during build, skipping..."
    }
done
