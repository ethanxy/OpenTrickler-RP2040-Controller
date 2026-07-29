#!/usr/bin/env bash
# Configure build environment for macOS.
# Source this script before running cmake:
#   source ./configure_env.sh

set -euo pipefail

if [[ -n "${BASH_SOURCE:-}" ]]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

find_brew_arm_toolchain() {
    if [[ ! -d /Applications/ArmGNUToolchain ]]; then
        return 1
    fi

    local version_dir toolchain_dir
    version_dir="$(find /Applications/ArmGNUToolchain -mindepth 1 -maxdepth 1 -type d | sort -V | tail -1)"
    toolchain_dir="${version_dir}/arm-none-eabi"

    if [[ -x "${toolchain_dir}/bin/arm-none-eabi-gcc" ]]; then
        echo "${toolchain_dir}"
        return 0
    fi

    return 1
}

# Homebrew cask gcc-arm-embedded installs a complete toolchain (with newlib).
# Do not use `brew install arm-none-eabi-gcc` alone — it is incomplete for Pico SDK.
if toolchain_dir="$(find_brew_arm_toolchain)"; then
    export PICO_TOOLCHAIN_PATH="${toolchain_dir}"
    export PATH="${toolchain_dir}/bin:${PATH}"
else
    echo "Warning: ARM GNU toolchain not found."
    echo "Install with: brew install --cask gcc-arm-embedded"
    echo "Or run: ./setup_toolchain.sh"
fi

export PICO_SDK_PATH="${SCRIPT_DIR}/library/pico-sdk"

echo "PICO_SDK_PATH=${PICO_SDK_PATH}"
echo "PICO_TOOLCHAIN_PATH=${PICO_TOOLCHAIN_PATH:-not set}"
echo "arm-none-eabi-gcc: $(command -v arm-none-eabi-gcc 2>/dev/null || echo 'not found')"
