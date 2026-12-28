#!/usr/bin/env bash
set -euo pipefail

REPO="$HOME/projects/LichtFeld-Studio"
CONTAINER=lichtfeld
IMAGE=lichtfeld-studio:latest

xhost +si:localuser:"$(id -un)" 2>/dev/null || true

state=$(podman inspect -f '{{.State.Status}}' "$CONTAINER" 2>/dev/null || echo absent)

case "$state" in
  absent)
    podman run -d --name "$CONTAINER" \
      --userns=keep-id \
      --device nvidia.com/gpu=all \
      -e NVIDIA_VISIBLE_DEVICES=all \
      -e NVIDIA_DRIVER_CAPABILITIES=all \
      --network host --ipc host \
      -v "$REPO:$HOME/projects/LichtFeld-Studio" \
      -v "$HOME/.cache/vcpkg:$HOME/.cache/vcpkg" \
      -v "$HOME/.cache/ccache:$HOME/.cache/ccache" \
      -v "$HOME/.lichtfeld:$HOME/.lichtfeld" \
      -v /tmp/.X11-unix:/tmp/.X11-unix \
      "$IMAGE" sleep infinity
    ;;
  running) ;;
  *) podman start "$CONTAINER" >/dev/null ;;
esac

podman exec -it \
  -e DISPLAY="$DISPLAY" \
  -e VCPKG_DEFAULT_BINARY_CACHE="$HOME/.cache/vcpkg" \
  -e CCACHE_DIR="$HOME/.cache/ccache" \
  -w "$HOME/projects/LichtFeld-Studio" \
  "$CONTAINER" bash
