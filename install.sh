#!/bin/bash

# SimTouch installer script

set -e

INSTALL_DIR="/usr/local/bin"
BINARY_NAME="simtouch"

echo "SimTouch Installer"
echo "=================="
echo ""

# Check if Zig is installed
if ! command -v zig &> /dev/null; then
    echo "Error: Zig is not installed."
    echo "Please install Zig from: https://ziglang.org/download/"
    exit 1
fi

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Error: SimTouch only works on macOS."
    exit 1
fi

echo "Building SimTouch..."
zig build -Doptimize=ReleaseSafe

if [ ! -f "zig-out/bin/$BINARY_NAME" ]; then
    echo "Error: Build failed. Binary not found at zig-out/bin/$BINARY_NAME"
    exit 1
fi

echo ""
echo "Installing to $INSTALL_DIR/$BINARY_NAME..."
echo "This requires sudo privileges."

# Install the binary
sudo cp "zig-out/bin/$BINARY_NAME" "$INSTALL_DIR/$BINARY_NAME"
sudo chmod +x "$INSTALL_DIR/$BINARY_NAME"

echo ""
echo "✅ SimTouch installed successfully!"
echo ""
echo "You can now use 'simtouch' from anywhere:"
echo "  simtouch tap 200 300"
echo "  simtouch swipe 100 500 100 100"
echo "  simtouch longpress 200 200 2000"
echo ""
echo "To uninstall, run: sudo rm $INSTALL_DIR/$BINARY_NAME"