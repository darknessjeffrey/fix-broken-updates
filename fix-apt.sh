#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# fix-broken-updates
# Problem: system updates fail with apt/dpkg errors
# ("dpkg was interrupted", "unmet dependencies", "could not get lock", ...).
# This script runs the standard repair sequence in the right order:
# reconfigure interrupted packages, fix missing lists, fix broken
# dependencies, remove unneeded packages, and clear the cache.
#
# Usage:
#   ./fix-apt.sh
#
# Requires: Debian/Ubuntu (apt) and sudo.

set -euo pipefail

echo "== 1. Reconfiguring interrupted packages =="
sudo dpkg --configure -a

echo
echo "== 2. Updating package lists (fixing missing files) =="
sudo apt-get update --fix-missing

echo
echo "== 3. Fixing broken dependencies =="
sudo apt-get install -f -y

echo
echo "== 4. Removing unneeded packages =="
sudo apt-get autoremove -y

echo
echo "== 5. Clearing the package cache =="
sudo apt-get clean

echo
echo "Done. Try updating again: sudo apt-get update && sudo apt-get upgrade"
