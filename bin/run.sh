#!/usr/bin/env bash
set -e

# Colors
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
CYAN="\033[36m"
RESET="\033[0m"

if [ -z "$1" ]; then
    echo "Usage: $0 <path-without-extension>"
    exit 1
fi

SRC="${1}.cpp"
BIN="out/${1}"
TEST_DIR="test/${1}"

# Ensure output directories exist
mkdir -p "$(dirname "$BIN")"
mkdir -p "$TEST_DIR"

echo "Compiling $SRC -> $BIN"

if ! g++ -std=gnu++17 -O2 -Wall -Wextra "$SRC" -o "$BIN"; then
    echo -e "${RED}Compilation failed!${RESET}"
    exit 1
fi

# If no tests, run normally with stdin
if [ ! -d "$TEST_DIR" ] || [ -z "$(ls -A "$TEST_DIR" 2>/dev/null)" ]; then
    echo -e "${YELLOW}No tests found. Running normally:${RESET}"
    echo "----------------------------------"
    "$BIN"
    exit 0
fi

echo -e "${CYAN}Running tests in:${RESET} $TEST_DIR"
echo "----------------------------------"


for input in "$TEST_DIR"/*.in; do
    [ -e "$input" ] || continue

    base=$(basename "$input" .in)
    echo -e "${CYAN}Test: ${RESET}${base}"

    expected="$TEST_DIR/$base.out"

    if [ -f "$expected" ]; then
        output=$("$BIN" < "$input")
        expected_content=$(cat "$expected")

        if diff <(echo "$output") <(echo "$expected_content") >/dev/null; then
            echo -e "${GREEN}✔ PASSED${RESET}"
        else
            echo -e "${RED}✘ FAILED${RESET}"
            echo -e "${YELLOW}Input:${RESET}"
            cat "$input"
            echo

            echo -e "${YELLOW}Expected:${RESET}"
            cat "$expected"
            echo

            echo -e "${YELLOW}Got:${RESET}"
            echo "$output"
            echo
        fi
    else
        echo -e "${YELLOW}No expected output. Showing program output:${RESET}"
        echo "----------------------------------"
        "$BIN" < "$input"
        echo
    fi

    echo "----------------------------------"
done
