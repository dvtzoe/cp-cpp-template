#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <path>"
    exit 1
fi

TEST_DIR="test/${1}"
mkdir -p "$TEST_DIR"

# Find next test number
i=1
while [ -e "${TEST_DIR}/${i}.in" ]; do
    i=$((i+1))
done

IN_FILE="${TEST_DIR}/${i}.in"
OUT_FILE="${TEST_DIR}/${i}.out"

echo "Enter test input (Ctrl+D to finish):"
cat > "$IN_FILE"

echo "Enter expected output (Ctrl+D to finish):"
cat > "$OUT_FILE"

echo "Created test ${i} for ${1}:"
