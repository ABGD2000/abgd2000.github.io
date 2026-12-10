#!/usr/bin/env bash
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
cd "$ROOT"
echo "Running RingDot v1.4.1-motion movement tests"
ring tests/unit/test_movement.ring
