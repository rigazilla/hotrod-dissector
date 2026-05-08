#!/bin/bash
# HotRod Wireshark Dissector Installation Script
# For Linux and macOS

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DISSECTOR_FILE="$PROJECT_DIR/src/hotrod.lua"

# Determine OS
OS="$(uname -s)"

# Set plugin directory based on OS
case "$OS" in
    Linux*)
        PLUGIN_DIR="$HOME/.local/lib/wireshark/plugins"
        ;;
    Darwin*)
        PLUGIN_DIR="$HOME/.local/lib/wireshark/plugins"
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

echo "HotRod Wireshark Dissector Installer"
echo "====================================="
echo ""

# Check if dissector file exists
if [ ! -f "$DISSECTOR_FILE" ]; then
    echo "Error: Dissector file not found at $DISSECTOR_FILE"
    exit 1
fi

# Create plugin directory if it doesn't exist
echo "Creating plugin directory: $PLUGIN_DIR"
mkdir -p "$PLUGIN_DIR"

# Copy dissector
echo "Copying hotrod.lua to $PLUGIN_DIR"
cp "$DISSECTOR_FILE" "$PLUGIN_DIR/"

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Open Wireshark"
echo "2. Reload Lua plugins: Ctrl+Shift+L (or restart Wireshark)"
echo "3. Verify installation: Help → About Wireshark → Plugins tab"
echo ""
echo "To use the dissector:"
echo "- Capture traffic on port 11222 (default HotRod port)"
echo "- Or use the heuristic dissector to auto-detect HotRod on any port"
echo ""
echo "For more information, see: https://github.com/rigazilla/hotrod-dissector"
