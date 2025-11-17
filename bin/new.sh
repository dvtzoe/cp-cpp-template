#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <path-without-extension>"
    exit 1
fi

TARGET="${1}.cpp"

# Ensure directories exist
mkdir -p "$(dirname "$TARGET")"

# If file exists, don't overwrite
if [ -f "$TARGET" ]; then
    echo "File $TARGET already exists."
    exit 1
fi

# Copy template.cpp into new file
cp template.cpp "$TARGET"

echo "Created $TARGET"
