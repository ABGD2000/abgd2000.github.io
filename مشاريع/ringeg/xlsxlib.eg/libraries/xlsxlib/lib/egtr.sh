#!/usr/bin/env bash
set -euo pipefail

DICT="dictionary.txt"

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 input_file [output_file]"
    exit 1
fi

INPUT="$1"
OUTPUT="${2:-${INPUT}.translated}"

[[ -f "$INPUT" ]] || {
    echo "Error: Input file not found."
    exit 1
}

touch "$DICT"

declare -A TRANSLATIONS
declare -A SELECTED
declare -A MANUAL

extract_words() {
    gawk '
    {
        line=$0
        gsub(/[+=,.*&^%|()\/\\-]+/, " ", line)
        n=split(line, parts, /[[:space:]]+/)

        for (i=1; i<=n; i++) {
            if (parts[i] != "")
                print parts[i]
        }
    }' "$INPUT" | sort -u
}

load_dictionary() {
    while IFS='=' read -r word translation; do
        [[ -n "$word" && -n "$translation" ]] || continue
        TRANSLATIONS["$word"]="$translation"
    done < "$DICT"
}

save_translation() {
    local word="$1"
    local translation="$2"

    printf '%s=%s\n' "$word" "$translation" >> "$DICT"
    TRANSLATIONS["$word"]="$translation"
}

google_translate() {
    local word="$1"

    if ! command -v trans >/dev/null 2>&1; then
        echo "Google Translate requires translate-shell." >&2
        return 1
    fi

    trans -b :ar "$word" 2>/dev/null
}

load_dictionary

echo "================================"
echo "       SMART TRANSLATE"
echo "================================"

mapfile -t WORD_LIST < <(extract_words)

echo
echo "Available words:"
echo

for i in "${!WORD_LIST[@]}"; do
    word="${WORD_LIST[$i]}"

    if [[ -n "${TRANSLATIONS[$word]+exists}" ]]; then
        echo "$((i+1)). $word => ${TRANSLATIONS[$word]}"
    else
        echo "$((i+1)). $word"
    fi
done

echo
echo "Select words to translate."
echo "Enter numbers separated by spaces."
echo "Example: 1 3 5"
echo "Enter ALL to select everything."
echo "Enter 0 to skip."
echo

read -r -p "Selection: " SELECTION

if [[ "$SELECTION" == "ALL" || "$SELECTION" == "all" ]]; then
    for word in "${WORD_LIST[@]}"; do
        SELECTED["$word"]=1
    done
elif [[ "$SELECTION" != "0" ]]; then
    for number in $SELECTION; do
        if [[ "$number" =~ ^[0-9]+$ ]] &&
           (( number >= 1 && number <= ${#WORD_LIST[@]} )); then

            word="${WORD_LIST[$((number-1))]}"
            SELECTED["$word"]=1
        fi
    done
fi

# Display selected words.
echo
echo "Selected words:"
echo

for i in "${!WORD_LIST[@]}"; do
    word="${WORD_LIST[$i]}"

    if [[ -n "${SELECTED[$word]+exists}" ]]; then
        echo "$((i+1)). $word"
    fi
done

# Select words for manual translation.
echo
echo "Select words for MANUAL translation."
echo "Use the original word numbers."
echo "All other selected words will use Google Translate."
echo "Enter numbers separated by spaces."
echo "Enter 0 for Google Translate for all."
echo

read -r -p "Manual selection: " MANUAL_SELECTION

if [[ "$MANUAL_SELECTION" != "0" ]]; then
    for number in $MANUAL_SELECTION; do
        if [[ "$number" =~ ^[0-9]+$ ]] &&
           (( number >= 1 && number <= ${#WORD_LIST[@]} )); then

            word="${WORD_LIST[$((number-1))]}"

            if [[ -n "${SELECTED[$word]+exists}" ]]; then
                MANUAL["$word"]=1
            fi
        fi
    done
fi

# Translate selected words.
for word in "${WORD_LIST[@]}"; do

    [[ -n "${SELECTED[$word]+exists}" ]] || continue

    # Skip words already translated.
    if [[ -n "${TRANSLATIONS[$word]+exists}" ]]; then
        echo "Already translated: $word"
        continue
    fi

    echo
    echo "================================"
    echo "Word: $word"

    translation=""

    if [[ -n "${MANUAL[$word]+exists}" ]]; then

        echo "Translation mode: MANUAL"

        read -r -p "Enter translation: " translation

    else

        echo "Translation mode: GOOGLE"

        translation="$(google_translate "$word" || true)"

        if [[ -z "$translation" ]]; then
            echo "Google translation failed."

            read -r -p "Enter translation manually (empty to skip): " translation
        else
            echo "Google result: $translation"
        fi

    fi

    if [[ -n "$translation" ]]; then
        save_translation "$word" "$translation"
        echo "Saved: $word => $translation"
    else
        echo "Skipped: $word"
    fi

done

# Save selected words.
SELECTED_FILE="$OUTPUT.selected"

: > "$SELECTED_FILE"

for word in "${WORD_LIST[@]}"; do
    if [[ -n "${SELECTED[$word]+exists}" ]]; then
        printf '%s\n' "$word" >> "$SELECTED_FILE"
    fi
done

# Replace selected words while preserving original separators.
python3 - "$INPUT" "$OUTPUT" "$DICT" "$SELECTED_FILE" <<'PY'
import sys
import re

source, output, dictionary, selected_file = sys.argv[1:]

translations = {}

with open(dictionary, encoding="utf-8") as f:
    for line in f:
        line = line.rstrip("\r\n")
        if "=" in line:
            word, translated = line.split("=", 1)
            translations[word] = translated

with open(selected_file, encoding="utf-8") as f:
    selected = {line.rstrip("\n") for line in f}

pattern = re.compile(r'[^ \t\r\n+=,.*&^%|()\/\\-]+')

with open(source, encoding="utf-8", newline="") as f:
    content = f.read()

def replace(match):
    word = match.group()

    if word in selected:
        return translations.get(word, word)

    return word

result = pattern.sub(replace, content)

with open(output, "w", encoding="utf-8", newline="") as f:
    f.write(result)
PY

rm -f "$SELECTED_FILE"

echo
echo "================================"
echo "Translation completed!"
echo "Output: $OUTPUT"
echo "Dictionary: $DICT"
echo "================================"

