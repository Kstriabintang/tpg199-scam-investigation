#!/usr/bin/env bash
# Verify that the files in evidence/ match the SHA-256 hashes recorded at capture time.
# Usage: bash tools/verify-evidence.sh   (macOS, Linux, Windows via WSL or Git Bash)
set -eu
cd "$(dirname "$0")/../evidence"
if command -v sha256sum >/dev/null; then sha256sum -c SHA256SUMS.txt; else shasum -a 256 -c SHA256SUMS.txt; fi
