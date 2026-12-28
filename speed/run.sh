#!/bin/bash
# One small program in four languages, five times each: a million cars moved twenty times.
# Needs rustc, swiftc, Node 22 or later, python3 and GNU time. All four must print the same line.
set -euo pipefail
cd "$(dirname "$0")"
built=$(mktemp -d) && trap 'rm -rf "$built"' EXIT
rustc -O -o "$built/rust" bench.rs
swiftc -O -o "$built/swift" bench.swift
timed() { /usr/bin/time -f "$1: %e s, %M KB" "${@:2}"; }
for _ in 1 2 3 4 5; do
  timed rust "$built/rust"
  timed swift "$built/swift"
  timed typescript node --experimental-strip-types --no-warnings bench.ts
  timed python python3 bench.py
done
