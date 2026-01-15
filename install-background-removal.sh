#!/bin/bash
# Install OBS Background Removal Plugin

set -e

PLUGIN_VERSION="1.3.4"
DOWNLOAD_URL="https://github.com/royshil/obs-backgroundremoval/releases/download/${PLUGIN_VERSION}/obs-backgroundremoval-${PLUGIN_VERSION}-x86_64-linux-gnu.deb"
TEMP_DIR="/tmp/obs-background-removal"

echo "Installing OBS Background Removal Plugin v${PLUGIN_VERSION}"
echo "=============================================="
echo ""

# Create temp directory
mkdir -p "$TEMP_DIR"
cd "$TEMP_DIR"

# Download .deb package
echo "Downloading plugin..."
wget -O obs-backgroundremoval.deb "$DOWNLOAD_URL"

# Install
echo "Installing plugin..."
sudo -A dpkg -i obs-backgroundremoval.deb

# Install dependencies if needed
echo "Installing dependencies..."
sudo -A apt-get install -f -y

echo ""
echo "✅ Installation complete!"
echo ""
echo "The plugin will appear in OBS under:"
echo "  Filters → Background Removal"
echo ""
echo "To use:"
echo "  1. Open OBS (not via Super+O)"
echo "  2. Right-click your camera source → Filters"
echo "  3. Add → Background Removal"
echo "  4. Configure:"
echo "     - Remove: Complete background removal"
echo "     - Blur: Blur background only"
echo "     - Replace: Add image/video behind you"
echo ""
echo "For CUDA acceleration (RTX 4090):"
echo "  The plugin should auto-detect CUDA"
echo "  Check 'Use GPU' in filter settings"
echo ""

# Cleanup
cd ~
rm -rf "$TEMP_DIR"
