#!/bin/bash -eux

PLATFORM_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
UNGOOGLED_REPO=$PLATFORM_ROOT/helium-chromium

_command=$1

"$UNGOOGLED_REPO/devutils/update_platform_patches.py" "$_command" "$PLATFORM_ROOT/patches"
