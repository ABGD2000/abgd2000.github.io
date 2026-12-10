#!/usr/bin/env bash

if [[ $# -lt 3 ]]; then
    echo "Usage: $0 \"english\" \"arabic\" file1 [file2 ...]"
    exit 1
fi

EN="$1"
AR="$2"
shift 2

for FILE in "$@"; do
    if [[ ! -f "$FILE" ]]; then
        echo "NOT FOUND: $FILE"
        continue
    fi

    python3 - "$EN" "$AR" "$FILE" <<'PY'
import sys

en = sys.argv[1]
ar = sys.argv[2]
filename = sys.argv[3]

try:
    with open(filename, "r", encoding="utf-8", errors="replace") as f:
        text = f.read()

    new_text = text.replace(en, ar)

    if new_text != text:
        with open(filename, "w", encoding="utf-8") as f:
            f.write(new_text)
        print(f"REPLACED: {filename}")
    else:
        print(f"NO CHANGE: {filename}")

except Exception as e:
    print(f"ERROR: {filename}: {e}")
PY
done
