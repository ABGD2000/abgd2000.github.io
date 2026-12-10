#!/usr/bin/env bash

set -u

CSV_FILE="${1:-file.csv}"
EX_DIR="exFiles"
REPORT="$EX_DIR/report.txt"
REPLACE="$EX_DIR/replace.sh"

mkdir -p "$EX_DIR"

if [[ ! -f "$CSV_FILE" ]]; then
    echo "ERROR: CSV file not found: $CSV_FILE"
    exit 1
fi

# Create the report and replace.sh
: > "$REPORT"

cat > "$REPLACE" <<'EOF'
#!/usr/bin/env bash
#
# Usage:
#   ./replace.sh "english" "arabic" file1 file2 ...
#
# استبدل an English word with its Arabic translation
# in the specified files.
#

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

    # Python handles UTF-8 safely.
    python3 - "$EN" "$AR" "$FILE" <<'PY'
import sys

en = sys.argv[1]
ar = sys.argv[2]
filename = sys.argv[3]

with open(filename, "r", encoding="utf-8", errors="replace") as f:
    text = f.read()

new_text = text.replace(en, ar)

if new_text != text:
    with open(filename, "w", encoding="utf-8") as f:
        f.write(new_text)
    print(f"REPLACED: {filename}")
else:
    print(f"NO CHANGE: {filename}")
PY
done
EOF

chmod +x "$REPLACE"

echo "========================================" | tee -a "$REPORT"
echo "Translation Search Report" | tee -a "$REPORT"
echo "CSV: $CSV_FILE" | tee -a "$REPORT"
echo "========================================" | tee -a "$REPORT"
echo "" | tee -a "$REPORT"

python3 - "$CSV_FILE" "$EX_DIR" "$REPORT" "$REPLACE" <<'PY'
import csv
import os
import sys

csv_file = sys.argv[1]
ex_dir = sys.argv[2]
report_file = sys.argv[3]
replace_file = sys.argv[4]

# Files/directories that should not be searched
skip_files = {
    os.path.abspath(csv_file),
    os.path.abspath(report_file),
    os.path.abspath(replace_file),
    os.path.abspath(__file__) if "__file__" in globals() else "",
}

skip_dirs = {
    os.path.abspath(ex_dir),
    os.path.abspath(".git"),
}

def should_skip(path):
    ap = os.path.abspath(path)

    if ap in skip_files:
        return True

    for d in skip_dirs:
        if d and (ap == d or ap.startswith(d + os.sep)):
            return True

    return False


# Read CSV
rows = []

with open(csv_file, "r", encoding="utf-8-sig", newline="") as f:
    reader = csv.reader(f)

    for line_no, row in enumerate(reader, 1):
        if not row:
            continue

        # Skip header
        if line_no == 1 and row[0].strip().lower() in (
            "كلمة_انجليزية",
            "english",
            "english_word",
        ):
            continue

        if len(row) < 4:
            print(
                f"WARNING: CSV line {line_no}: expected 4 columns, got {len(row)}"
            )
            continue

        english = row[0].strip()
        arabic = row[1].strip()
        kind = row[2].strip()
        base_file = row[3].strip()

        if not english:
            continue

        rows.append((english, arabic, kind, base_file, line_no))


# Get all files recursively
all_files = []

for root, dirs, files in os.walk("."):
    # Remove excluded directories from traversal
    dirs[:] = [
        d for d in dirs
        if os.path.abspath(os.path.join(root, d)) not in skip_dirs
        and d not in (".git", "exFiles")
    ]

    for name in files:
        path = os.path.normpath(os.path.join(root, name))

        if should_skip(path):
            continue

        all_files.append(path)


def shell_quote(s):
    """Quote a string for shell."""
    return "'" + s.replace("'", "'\\''") + "'"


with open(report_file, "a", encoding="utf-8") as report:
    found_count = 0

    for english, arabic, kind, base_file, csv_line in rows:
        matches = []

        for filename in all_files:
            try:
                with open(filename, "r", encoding="utf-8", errors="replace") as f:
                    text = f.read()
            except (OSError, UnicodeError):
                continue

            if english in text:
                # عد occurrences
                count = text.count(english)
                matches.append((filename, count))

        if not matches:
            continue

        found_count += 1

        print()
        print("========================================")
        print(f"English : {english}")
        print(f"Arabic  : {arabic}")
        print(f"Type    : {kind}")
        print(f"Base    : {base_file}")
        print(f"CSV line: {csv_line}")
        print("Files:")

        report.write("========================================\n")
        report.write(f"English : {english}\n")
        report.write(f"Arabic  : {arabic}\n")
        report.write(f"Type    : {kind}\n")
        report.write(f"Base    : {base_file}\n")
        report.write(f"CSV line: {csv_line}\n")
        report.write("Files:\n")

        for filename, count in matches:
            print(f"  {filename} ({count} occurrence(s))")
            report.write(f"  {filename} ({count} occurrence(s))\n")

        # Generate replace command
        command = (
            f"{shell_quote(os.path.join('.', replace_file))} "
            f"{shell_quote(english)} "
            f"{shell_quote(arabic)} "
            + " ".join(shell_quote(f) for f, _ in matches)
        )

        print()
        print("REPLACE COMMAND:")
        print(command)

        report.write("\nREPLACE COMMAND:\n")
        report.write(command + "\n\n")

    print()
    print("========================================")
    print(f"Terms found: {found_count}")
    print(f"Report:      {report_file}")
    print(f"استبدل:     {replace_file}")
    print("========================================")

    report.write("\n========================================\n")
    report.write(f"Terms found: {found_count}\n")
    report.write(f"Report:      {report_file}\n")
    report.write(f"استبدل:     {replace_file}\n")
    report.write("========================================\n")
PY

echo
echo "Done."
echo "  Report:       $REPORT"
echo "  استبدل tool: $REPLACE"
echo
echo "To apply replacements, review the report first:"
echo "  cat \"$REPORT\""

