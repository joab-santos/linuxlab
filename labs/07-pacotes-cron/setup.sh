#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D"
crontab -r 2>/dev/null || true
sudo apt-get remove -y cowsay >/dev/null 2>&1 || true
