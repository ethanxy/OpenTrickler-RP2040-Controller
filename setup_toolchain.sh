#!/usr/bin/env bash
# Install the ARM GNU embedded toolchain via Homebrew (macOS).
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is required: https://brew.sh"
    exit 1
fi

if [[ -d /Applications/ArmGNUToolchain ]] && \
   find /Applications/ArmGNUToolchain -name arm-none-eabi-gcc -path '*/bin/*' -perm +111 2>/dev/null | grep -q .; then
    echo "gcc-arm-embedded appears to be installed already."
    echo "Run: source ./configure_env.sh"
    exit 0
fi

echo "Installing gcc-arm-embedded via Homebrew..."
brew install --cask gcc-arm-embedded

echo "Done. Run: source ./configure_env.sh"
