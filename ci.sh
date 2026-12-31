#!/usr/bin/env bash
# seristack 0.4.13 exits 0 even when a stack fails, so inspect the output.
out=$(seristack trigger -c "${1:-pipeline.yaml}" 2>&1) || { echo "$out"; exit 1; }
echo "$out"
! grep -q '^success: false' <<<"$out"
