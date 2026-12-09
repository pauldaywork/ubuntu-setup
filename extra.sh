#!/usr/bin/env bash
set -euo pipefail

# Optional extras — not every machine has an NVIDIA GPU, so its drivers live
# here instead of install.sh. Run this separately after install.sh if you want
# them:
#
#   bash extra.sh

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ─── shared helpers ───────────────────────────────────────────────────────────
if [ ! -f "$DOTFILES/lib/common.sh" ]; then
    echo "Missing $DOTFILES/lib/common.sh — run this from a full clone of the repo" >&2
    exit 1
fi
# shellcheck source=/dev/null
source "$DOTFILES/lib/common.sh"

# ─── NVIDIA — only installed if an NVIDIA GPU is present ──────────────────────
section "NVIDIA drivers"

if ! has_nvidia_gpu; then
    info "No NVIDIA GPU detected — skipping the driver"
elif pkg_installed nvidia-driver-620-open; then
    info "nvidia-driver-620-open already installed"
else
    info "NVIDIA GPU detected — installing the driver"
    sudo apt install -y nvidia-driver-620-open linux-modules-nvidia-620-open-generic-hwe-26.04
    warn "Reboot to load the NVIDIA driver"
fi

# ─── Done ─────────────────────────────────────────────────────────────────────
section "Extras complete"
echo ""
