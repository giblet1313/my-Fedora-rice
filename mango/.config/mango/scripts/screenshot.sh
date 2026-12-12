#!/bin/bash

# Target directory
TARGET_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$TARGET_DIR"

# Timestamp filename
FILENAME="$TARGET_DIR/Screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"

# Handle subcommands
case "$1" in
    full)
        # Capture the entire screen
        grim "$FILENAME"
        ;;
    region)
        # Interactively select a region or window using slurp
        slurp | grim -g - "$FILENAME"
        ;;
    *)
        echo "Usage: $0 {full|region}"
        exit 1
        ;;
esac

# If the file was successfully created, copy it to the clipboard
if [ -f "$FILENAME" ]; then
    wl-copy < "$FILENAME"
fi
