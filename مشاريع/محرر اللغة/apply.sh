#!/usr/bin/env bash

set -u

CSV_FILE="${1:-file.csv}"
EX_DIR="exFiles"
REPORT="$EX_DIR/report.txt"
REPLACE="$EX_DIR/replace.sh"
COMMANDS="$EX_DIR/commands.txt"
TYPES="$EX_DIR/types.txt"

mkdir -p "$EX_DIR"

if [[ ! -f "$CSV_FILE" ]]; then
    echo "ERROR: CSV file not found: $CSV_FILE"
    exit 1
fi

# ---------------------------------------------------------
# Replacement script
# ---------------------------------------------------------

cat > "$REPLACE" <<'EOF'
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
EOF

chmod +x "$REPLACE"

# ---------------------------------------------------------
# Scan files
# ---------------------------------------------------------

echo "========================================"
echo "Scanning files..."
echo "========================================"

python3 - "$CSV_FILE" "$EX_DIR" "$REPORT" "$COMMANDS" "$TYPES" "$REPLACE" <<'PY'
import csv
import os
import sys
import shlex

csv_file = os.path.abspath(sys.argv[1])
ex_dir = os.path.abspath(sys.argv[2])
report_file = os.path.abspath(sys.argv[3])
commands_file = os.path.abspath(sys.argv[4])
types_file = os.path.abspath(sys.argv[5])
replace_file = os.path.abspath(sys.argv[6])

# ---------------------------------------------------------
# Read CSV
# ---------------------------------------------------------

rows = []

with open(csv_file, "r", encoding="utf-8-sig", newline="") as f:
    reader = csv.reader(f)

    for line_no, row in enumerate(reader, 1):

        if not row:
            continue

        # Skip header
        if line_no == 1:
            continue

        if len(row) < 4:
            print(
                f"WARNING: CSV line {line_no}: "
                f"expected 4 columns, got {len(row)}"
            )
            continue

        english = row[0].strip()
        arabic = row[1].strip()
        kind = row[2].strip()
        base_file = row[3].strip()

        if english:
            rows.append(
                (english, arabic, kind, base_file)
            )

# ---------------------------------------------------------
# Find files
# ---------------------------------------------------------

all_files = []

for root, dirs, files in os.walk("."):

    dirs[:] = [
        d for d in dirs
        if os.path.abspath(os.path.join(root, d)) != ex_dir
        and d != ".git"
    ]

    for name in files:

        filename = os.path.abspath(
            os.path.join(root, name)
        )

        if filename in (
            csv_file,
            report_file,
            commands_file,
            types_file,
            replace_file,
        ):
            continue

        all_files.append(filename)

# ---------------------------------------------------------
# Search
# ---------------------------------------------------------

found = []

for english, arabic, kind, base_file in rows:

    matches = []

    for filename in all_files:

        try:
            with open(
                filename,
                "r",
                encoding="utf-8",
                errors="replace"
            ) as f:
                text = f.read()

        except Exception:
            continue

        if english in text:
            matches.append(
                (
                    filename,
                    text.count(english)
                )
            )

    if matches:
        found.append(
            {
                "english": english,
                "arabic": arabic,
                "kind": kind,
                "base": base_file,
                "matches": matches
            }
        )

# ---------------------------------------------------------
# Types
# ---------------------------------------------------------

types = sorted(
    set(item["kind"] for item in found)
)

with open(types_file, "w", encoding="utf-8") as f:
    for kind in types:
        f.write(kind + "\n")

# ---------------------------------------------------------
# Generate commands
# ---------------------------------------------------------

commands = []

with open(report_file, "w", encoding="utf-8") as report:

    report.write("========================================\n")
    report.write("Translation Search Report\n")
    report.write("========================================\n\n")

    for item in found:

        english = item["english"]
        arabic = item["arabic"]
        kind = item["kind"]
        base = item["base"]

        files = [
            os.path.relpath(filename)
            for filename, count in item["matches"]
        ]

        report.write("----------------------------------------\n")
        report.write(f"English : {english}\n")
        report.write(f"Arabic  : {arabic}\n")
        report.write(f"Type    : {kind}\n")
        report.write(f"Base    : {base}\n")
        report.write("Files:\n")

        for filename, count in item["matches"]:
            report.write(
                f"  {os.path.relpath(filename)} "
                f"({count} occurrence(s))\n"
            )

        command = (
            "./"
            + os.path.relpath(replace_file)
            + " "
            + shlex.quote(english)
            + " "
            + shlex.quote(arabic)
            + " "
            + " ".join(shlex.quote(f) for f in files)
        )

        commands.append(
            (kind, command)
        )

        report.write("\nCMD:\n")
        report.write(command + "\n\n")

# Save commands with type
with open(commands_file, "w", encoding="utf-8") as f:
    for kind, command in commands:
        f.write(kind + "\t" + command + "\n")

print()
print(f"Found terms : {len(found)}")
print(f"Types       : {len(types)}")
print(f"Report      : {report_file}")
print()
PY

# ---------------------------------------------------------
# Check results
# ---------------------------------------------------------

if [[ ! -s "$TYPES" ]]; then
    echo "No matching terms found."
    exit 0
fi

# ---------------------------------------------------------
# Type selection
# ---------------------------------------------------------

echo
echo "========================================"
echo "Available types"
echo "========================================"

mapfile -t TYPE_LIST < "$TYPES"

i=1
for TYPE in "${TYPE_LIST[@]}"; do
    COUNT=$(awk -F '\t' -v t="$TYPE" '$1 == t {c++} END {print c+0}' "$COMMANDS")
    echo "  [$i] $TYPE ($COUNT terms)"
    ((i++))
done

echo "  [A] All types"
echo

read -r -p "Select type: " TYPE_CHOICE

# ---------------------------------------------------------
# Determine selected type
# ---------------------------------------------------------

if [[ "${TYPE_CHOICE,,}" == "a" || "${TYPE_CHOICE,,}" == "all" ]]; then
    SELECTED_TYPE="__ALL__"

elif [[ "$TYPE_CHOICE" =~ ^[0-9]+$ ]] &&
     (( TYPE_CHOICE >= 1 && TYPE_CHOICE <= ${#TYPE_LIST[@]} )); then

    SELECTED_TYPE="${TYPE_LIST[$((TYPE_CHOICE-1))]}"

else

    # Allow typing the actual type
    SELECTED_TYPE="$TYPE_CHOICE"

    FOUND_TYPE=0

    for TYPE in "${TYPE_LIST[@]}"; do
        if [[ "$TYPE" == "$SELECTED_TYPE" ]]; then
            FOUND_TYPE=1
            break
        fi
    done

    if [[ "$FOUND_TYPE" -eq 0 ]]; then
        echo "ERROR: Unknown type: $SELECTED_TYPE"
        exit 1
    fi
fi

# ---------------------------------------------------------
# Build selected commands
# ---------------------------------------------------------

SELECTED_COMMANDS="$EX_DIR/selected_commands.txt"
: > "$SELECTED_COMMANDS"

if [[ "$SELECTED_TYPE" == "__ALL__" ]]; then
    cut -f2- "$COMMANDS" > "$SELECTED_COMMANDS"
    DISPLAY_TYPE="ALL TYPES"
else
    awk -F '\t' -v t="$SELECTED_TYPE" '$1 == t {$1=""; sub(/^\t/, ""); print}' \
        "$COMMANDS" > "$SELECTED_COMMANDS"

    DISPLAY_TYPE="$SELECTED_TYPE"
fi

COMMAND_COUNT=$(grep -c . "$SELECTED_COMMANDS" 2>/dev/null || true)

echo
echo "========================================"
echo "Selected: $DISPLAY_TYPE"
echo "Commands: $COMMAND_COUNT"
echo "========================================"

if [[ "$COMMAND_COUNT" -eq 0 ]]; then
    echo "No commands for this type."
    exit 0
fi

# ---------------------------------------------------------
# Action
# ---------------------------------------------------------

echo
echo "What do you want to do?"
echo
echo "  [1] Show commands"
echo "  [2] Apply replacements"
echo "  [3] Show and apply"
echo "  [4] Exit"
echo

read -r -p "Select action: " ACTION

case "$ACTION" in

    1)
        echo
        echo "========================================"
        echo "Commands"
        echo "========================================"
        cat "$SELECTED_COMMANDS"
        ;;

    2)
        echo
        echo "About to apply:"
        echo
        cat "$SELECTED_COMMANDS"
        echo

        read -r -p "Are you sure? [y/N]: " CONFIRM

        if [[ "${CONFIRM,,}" == "y" || "${CONFIRM,,}" == "yes" ]]; then
            echo
            while IFS= read -r CMD; do
                [[ -z "$CMD" ]] && continue
                echo "\$ $CMD"
                eval "$CMD"
            done < "$SELECTED_COMMANDS"

            echo
            echo "Replacement complete."
        else
            echo "Cancelled."
        fi
        ;;

    3)
        echo
        echo "========================================"
        echo "Commands"
        echo "========================================"
        cat "$SELECTED_COMMANDS"

        echo
        read -r -p "Apply these commands? [y/N]: " CONFIRM

        if [[ "${CONFIRM,,}" == "y" || "${CONFIRM,,}" == "yes" ]]; then

            echo
            while IFS= read -r CMD; do
                [[ -z "$CMD" ]] && continue
                echo "\$ $CMD"
                eval "$CMD"
            done < "$SELECTED_COMMANDS"

            echo
            echo "Replacement complete."
        else
            echo "Cancelled."
        fi
        ;;

    4)
        echo "Exit."
        ;;

    *)
        echo "Invalid action."
        exit 1
        ;;

esac

echo
echo "Report: $REPORT"
echo "Commands: $SELECTED_COMMANDS"
echo "Replacement script: $REPLACE"

