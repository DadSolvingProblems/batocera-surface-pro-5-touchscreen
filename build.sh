#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
set -euo pipefail
export LC_ALL=C
base=$(cd "$(dirname "$0")" && pwd)
: "${1:?Supply the full path of the verified Linux 7.2.8 source archive}"
[[ "$1" = /* && -f "$1" ]] || exit 1
work=$(mktemp -d)
printf 'Build directory: %s\n' "$work"
cp -R "$base/driver" "$work/driver"
patch -d "$work/driver" -p1 < "$base/eds1-report-size.patch"
grep -qx '#define IPTS_HID_REPORT_DATA_SIZE 7488' "$work/driver/src/spec-hid.h"
tar -xf "$1" -C "$work"
cd "$work/linux-7.2.8"
for f in "$base"/inputs/patches/*.patch; do patch -p1 < "$f"; done
scripts/kconfig/merge_config.sh -m "$base/inputs/kernel.config" "$base/inputs/fragment.config"
make CC=gcc-14 HOSTCC=gcc-14 olddefconfig
make -j8 CC=gcc-14 HOSTCC=gcc-14 modules_prepare
[[ "$(make -s CC=gcc-14 HOSTCC=gcc-14 kernelrelease)" == 7.2.8 ]] || exit 1
cp "$base/inputs/Module.symvers" Module.symvers
make -j8 CC=gcc-14 HOSTCC=gcc-14 M="$work/driver/src" CONFIG_HID_IPTS=m modules
modinfo "$work/driver/src/ipts.ko"
sha256sum "$work/driver/src/ipts.ko"
