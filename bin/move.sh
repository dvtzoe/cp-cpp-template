#!/usr/bin/env bash
set -e

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 <old-path> <new-path>"
    exit 1
fi

OLD="$1"
NEW="$2"

SRC_OLD="${OLD}.cpp"
SRC_NEW="${NEW}.cpp"

TEST_OLD="test/${OLD}"
TEST_NEW="test/${NEW}"

OUT_OLD="out/${OLD}"
OUT_NEW="out/${NEW}"

# --- Move source --------------------------------------------------------
if [ ! -f "$SRC_OLD" ]; then
    echo "Source file '$SRC_OLD' does not exist."
    exit 1
fi

mkdir -p "$(dirname "$SRC_NEW")"

if [ -f "$SRC_NEW" ]; then
    echo "Target source '$SRC_NEW' already exists."
    exit 1
fi

mv "$SRC_OLD" "$SRC_NEW"

# --- Move tests ---------------------------------------------------------
if [ -d "$TEST_OLD" ]; then
    mkdir -p "$(dirname "$TEST_NEW")"
    mv "$TEST_OLD" "$TEST_NEW"
fi

# --- Move output --------------------------------------------------------
if [ -e "$OUT_OLD" ]; then
    mkdir -p "$(dirname "$OUT_NEW")"
    mv "$OUT_OLD" "$OUT_NEW"
fi
