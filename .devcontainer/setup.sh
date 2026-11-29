#!/usr/bin/env bash
set -e

# Install elan, the Lean toolchain manager.
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
  -sSf | sh -s -- -y --default-toolchain none

export PATH="$HOME/.elan/bin:$PATH"

# Install the Lean version specified by lean-toolchain.
elan toolchain install "$(cat lean-toolchain)"

# Resolve dependencies.
lake update

# Download Mathlib's precompiled cache.
lake exe cache get

echo
echo "Lean environment ready."
lean --version
lake --version