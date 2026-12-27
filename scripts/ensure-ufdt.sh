#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026 Nascosto
# Obtain and build the AOSP ufdt_apply_overlay host helper on demand.
# The normal kernel build does not call this script.  It is used only by
# scripts/drvgen/drvgen.mk when the optional dtbo_check target is requested.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="${A12_WORK:-/work}"
CACHE="${UFDT_CACHE:-$WORK/toolchains/libufdt}"
SRC="$CACHE/src"
OUT="$CACHE/ufdt_apply_overlay"
LIBUFDT_URL="https://android.googlesource.com/platform/system/libufdt"
DTC_URL="https://android.googlesource.com/platform/external/dtc"
TAG="android-12.0.0_r1"
LIBUFDT_COMMIT="65a82e5f4aac16b2384008be09a6e79cc43e8a91"
DTC_COMMIT="ff9e1fa39a3307aa2a1b8039c5377e17a4535b2c"

mkdir -p "$SRC" "$CACHE"

clone_fixed() {
    local url="$1" name="$2" commit="$3" dir="$SRC/$2"
    if [[ ! -d "$dir/.git" ]]; then
        git clone --depth 1 --branch "$TAG" "$url" "$dir" >&2
    fi
    local actual
    actual="$(git -C "$dir" rev-parse HEAD)"
    if [[ "$actual" != "$commit" ]]; then
        echo "ufdt: $name has unexpected revision $actual (expected $commit)" >&2
        echo "ufdt: remove the incomplete cache and retry: $dir" >&2
        exit 1
    fi
}

clone_fixed "$LIBUFDT_URL" libufdt "$LIBUFDT_COMMIT"
clone_fixed "$DTC_URL" dtc "$DTC_COMMIT"

if [[ -x "$OUT" ]]; then
    printf '%s\n' "$OUT"
    exit 0
fi

cc_bin="${CC:-cc}"
mkdir -p "$CACHE/build"
"$cc_bin" -O2 -Wall -Werror -Wno-error=format \
    -I"$SRC/libufdt/include" \
    -I"$SRC/libufdt/sysdeps/include" \
    -I"$SRC/dtc/libfdt" \
    -I"$SRC/dtc" \
    "$SRC/libufdt/tests/src/ufdt_overlay_test_app.c" \
    "$SRC/libufdt/tests/src/util.c" \
    "$SRC/libufdt/ufdt_overlay.c" \
    "$SRC/libufdt/ufdt_convert.c" \
    "$SRC/libufdt/ufdt_node.c" \
    "$SRC/libufdt/ufdt_node_pool.c" \
    "$SRC/libufdt/ufdt_prop_dict.c" \
    "$SRC/libufdt/sysdeps/libufdt_sysdeps_posix.c" \
    "$SRC/dtc/libfdt/"*.c \
    -o "$CACHE/build/ufdt_apply_overlay"

mv "$CACHE/build/ufdt_apply_overlay" "$OUT"
chmod 0755 "$OUT"
printf '%s\n' "$OUT"
