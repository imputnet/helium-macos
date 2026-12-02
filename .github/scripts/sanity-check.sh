#!/bin/bash
set -exo pipefail

brew install quilt

source dev.sh

export QUILT_PATCHES="$PWD/patches"
export QUILT_SERIES="series.merged"

he reset
he setup | tee setup.log

if [ "$1" = "sub" ]; then
    he sub

    cd "$_src_dir"
    grep -q Hydrogen components/omnibox_strings.grdp
    exit 0
fi

set +e
if grep -q 'offset .* lines' setup.log; then
    grep -A20 -B20 'offset .* lines' setup.log >&2
    exit 1
fi

cd "$_src_dir"
SISO_PATH="$_siso_path" timeout 30 python3 "$_depot_tools_dir/autoninja.py" -C "$_out_dir" chrome chromedriver
_status_code=$?

if [ "$_status_code" != 124 ] && [ "$_status_code" != 0 ]; then
    echo "failed with status code $_status_code" >&2
    exit 1
fi
