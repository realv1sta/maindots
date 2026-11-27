#!/usr/bin/env bash

# Start PipeWire, PipeWire-Pulse, and WirePlumber only if not already running
pgrep -x pipewire >/dev/null || pipewire &
sleep 0.2
pgrep -x pipewire-pulse >/dev/null || pipewire-pulse &
pgrep -x wireplumber >/dev/null || wireplumber &
