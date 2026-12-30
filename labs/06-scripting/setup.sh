#!/usr/bin/env bash
set -e
D="$LAB_WORK"; rm -rf "$D"; mkdir -p "$D/dados-teste/sub"
echo a > "$D/dados-teste/a.txt"
echo b > "$D/dados-teste/sub/b.txt"
