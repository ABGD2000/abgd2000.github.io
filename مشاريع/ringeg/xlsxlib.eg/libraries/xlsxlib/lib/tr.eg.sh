#!/usr/bin/env bash
set -euo pipefail

DICT="dictionary.txt"
maxWait=1   #128s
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

google_translate_() {
    local word="$1"

    # Automatically install translate-shell if missing.
    if ! command -v trans >/dev/null 2>&1; then
        echo "Installing translate-shell..." >&2

        sudo dpkg --configure -a
        sudo apt install -y translate-shell

        if ! command -v trans >/dev/null 2>&1; then
            echo "ERROR: translate-shell installation failed." >&2
            return 1
        fi
    fi

    # Normalize Arabic Unicode.
    word=$(python3 -c '
import sys
import unicodedata
print(unicodedata.normalize("NFKC", sys.argv[1]))
' "$word")

    # Google Translate request with timeout.
    timeout 60s trans -b :ar "$word" 2>/dev/null
}


google_translate_retry_() {
    local word="$1"
    local delay=1
    local result=""

    while true; do

        echo "Requesting Google Translate..." >&2

        result=$(google_translate "$word") || result=""

        if [[ -n "$result" ]]; then
            echo "$result"
            return 0
        fi

        if (( delay > maxWait )); then
            echo "Maximum retries reached." >&2
            break
        fi

        echo "Google Translate failed." >&2
        echo "Retrying in $delay seconds..." >&2

        sleep "$delay"

        delay=$((delay * 2))

    done

    return 1
}


google_translate__() {
    local word="$1"

    if ! command -v trans >/dev/null 2>&1; then
        echo "Google Translate requires translate-shell." >&2
        return 1
    fi

    # Normalize Arabic Unicode characters.
    word=$(python3 -c '
import sys
import unicodedata
print(unicodedata.normalize("NFKC", sys.argv[1]))
' "$word")

    trans -b :ar "$word" 2>/dev/null
}

google_translate() {
    local word="$1"

    if ! command -v trans >/dev/null 2>&1; then
        echo "translate-shell is not installed." >&2
        return 1
    fi

    word=$(python3 -c '
import sys
import unicodedata
print(unicodedata.normalize("NFKC", sys.argv[1]))
' "$word")

    timeout 60s trans -b :ar "$word" 
}

# Exponential retry: 1, 2, 4, 8, 16, 32, 64, 128 seconds.
google_translate_retry() {
    local word="$1"
    local delay=1
    local result=""

    while true; do
        echo "Requesting Google Translate..." >&2

        result=$(google_translate "$word") || result=""

        if [[ -n "$result" ]]; then
            echo "$result"
            return 0
        fi

        if (( delay > maxWait )); then
             
            echo "Maximum retries reached." >&2
            return 1
        fi

        echo "Google Translate failed." >&2
        echo "Waiting $delay seconds before retry..." >&2

        sleep "$delay"
        if ((delay>=maxWait)); then
        echo "$word"
        #trans -b :en $word
        fi
        delay=$((delay * 2))
    done
}

google_translate_retry__() {
    local word="$1"
    local delay=1
    local result=""

    while true; do
        echo "Requesting Google Translate..." >&2

        result=$(google_translate "$word") || result=""

        if [[ -n "$result" ]]; then
            echo "$result"
            return 0
        fi

        if (( delay > 128 )); then
            break
        fi

        echo "Google Translate failed." >&2
        echo "Retrying in $delay seconds..." >&2

        sleep "$delay"

        delay=$((delay * 2))
    done

    return 1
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

echo
echo "Selected words:"
echo

for i in "${!WORD_LIST[@]}"; do
    word="${WORD_LIST[$i]}"

    if [[ -n "${SELECTED[$word]+exists}" ]]; then
        echo "$((i+1)). $word"
    fi
done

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

        translation="$(google_translate_retry "$word" || true)"

        if [[ -z "$translation" ]]; then
            echo
            echo "Google Translate failed after all retries."

            read -r -p "Enter translation manually (or press ENTER to skip): " translation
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

check_translation=""
echo "dictionary.txt ends! "
read -r -p "check translation manually ? (or press ENTER to skip): " translation

# Save selected words.
SELECTED_FILE="$OUTPUT.selected"

: > "$SELECTED_FILE"

for word in "${WORD_LIST[@]}"; do
    if [[ -n "${SELECTED[$word]+exists}" ]]; then
        printf '%s\n' "$word" >> "$SELECTED_FILE"
    fi
done

# Replace selected words while preserving original separators.
python3 - "$INPUT" "$OUTPUT" "$DICT" "$SELECTED_FILE" --reverse-arabic <<'PY'
#!/usr/bin/env python3
"""
word_replace.py — replace selected words in a source file using a dictionary,
with Unicode / Arabic normalization.

Usage:
    python word_replace.py SOURCE OUTPUT DICTIONARY SELECTED [options]
"""

import argparse
import re
import sys
import unicodedata

# --- Regexes --------------------------------------------------------------
ARABIC_RUN = re.compile(
    r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF'
    r'\uFB50-\uFDFF\uFE70-\uFEFF]+'
)
ARABIC_DIACRITICS = re.compile(
    r'[\u0610-\u061A\u064B-\u065F\u0670'
    r'\u06D6-\u06DC\u06DF-\u06E4\u06E7\u06E8\u06EA-\u06ED]'
)
TATWEEL = "\u0640"
TOKEN = re.compile(r'\w+')          # Unicode-aware by default in Py3


# --- Normalization helpers ------------------------------------------------
def normalize_text(text, *, strip_diacritics=False, strip_tatweel=True):
    """Normalize a string for lookup."""
    text = unicodedata.normalize("NFKC", text)
    text = text.replace("_", " ")
    if strip_tatweel:
        text = text.replace(TATWEEL, "")
    if strip_diacritics:
        text = ARABIC_DIACRITICS.sub("", text)
    return text


def reverse_arabic_runs(text):
    """Reverse each maximal Arabic run.
    The dictionary was exported in visual order (reversed), so reversing
    each Arabic run yields the logical (readable) form.
    """
    return ARABIC_RUN.sub(lambda m: m.group()[::-1], text)


# --- Loaders --------------------------------------------------------------
def read_dictionary(path, *, strip_values, norm_kw):
    entries = {}
    with open(path, encoding="utf-8") as f:
        for raw in f:
            line = raw.rstrip("\r\n")
            if not line or line.lstrip().startswith("#"):
                continue
            if "=" not in line:
                continue
            key, value = line.split("=", 1)
            key = normalize_text(key, **norm_kw)
            if not key:
                continue
            entries[key] = value.strip() if strip_values else value
    return entries


def read_selected(path, *, norm_kw):
    words = set()
    with open(path, encoding="utf-8") as f:
        for raw in f:
            w = raw.rstrip("\r\n")
            if w:
                words.add(normalize_text(w, **norm_kw))
    return words


# --- Main -----------------------------------------------------------------
def main(argv=None):
    p = argparse.ArgumentParser(description="Translate selected words in a file.")
    p.add_argument("source")
    p.add_argument("output")
    p.add_argument("dictionary")
    p.add_argument("selected")
    p.add_argument("--strip-diacritics", action="store_true",
                   help="Remove Arabic diacritics before matching")
    p.add_argument("--keep-tatweel", action="store_true",
                   help="Do not strip the Arabic tatweel U+0640")
    p.add_argument("--keep-value-spaces", action="store_true",
                   help="Do not strip leading/trailing whitespace from values")
    p.add_argument("--reverse-arabic", action="store_true",
                   help="Reverse Arabic runs in replacement values "
                        "(use when dictionary was saved in visual order)")
    p.add_argument("--show-arabic", action="store_true",
                   help="Print every dictionary entry that contains Arabic "
                        "(raw form + logical/reversed form)")
    p.add_argument("--dry-run", action="store_true",
                   help="Parse and count but do not write output")
    p.add_argument("-v", "--verbose", action="store_true")
    args = p.parse_args(argv)

    norm_kw = dict(
        strip_diacritics=args.strip_diacritics,
        strip_tatweel=not args.keep_tatweel,
    )

    dictionary = read_dictionary(
        args.dictionary,
        strip_values=not args.keep_value_spaces,
        norm_kw=norm_kw,
    )
    selected = read_selected(args.selected, norm_kw=norm_kw)

    # ---- diagnostics ----
    if args.show_arabic:
        print("Dictionary entries containing Arabic:")
        for k, v in dictionary.items():
            if ARABIC_RUN.search(v):
                logical = reverse_arabic_runs(v)
                print(f"  {k!r:25s}  raw={v!r}   logical={logical}")
        print()

    if args.verbose:
        matched = selected & dictionary.keys()
        missing = sorted(selected - dictionary.keys())
        print(f"dictionary : {len(dictionary)} entries", file=sys.stderr)
        print(f"selected   : {len(selected)} words", file=sys.stderr)
        print(f"matched    : {len(matched)} words", file=sys.stderr)
        if missing:
            print("missing from dictionary:", file=sys.stderr)
            for w in missing:
                print(f"  - {w}", file=sys.stderr)

    # ---- read source ----
    with open(args.source, encoding="utf-8", newline="") as f:
        content = f.read()

    count = 0

    def replace(m):
        nonlocal count
        word = m.group(0)
        norm = normalize_text(word, **norm_kw)
        if norm in selected and norm in dictionary:
            count += 1
            value = dictionary[norm]
            for i in ["<" , ">" , "'" , ":" , '"'] :
                if norm.startswith(i) or norm.endswith(i)  :
                   return norm
            value = value.replace(" ", "_")
            if args.reverse_arabic:
                value = reverse_arabic_runs(value)
            return value
        return word

    result = TOKEN.sub(replace, content)

    if args.dry_run:
        if args.verbose:
            print(f"replacements: {count}  (dry run – nothing written)",
                  file=sys.stderr)
        return 0

    with open(args.output, "w", encoding="utf-8", newline="") as f:
        f.write(result)

    if args.verbose:
        print(f"replacements: {count}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

PY

rm -f "$SELECTED_FILE"

echo
echo "================================"
echo "Translation completed!"
echo "Output: $OUTPUT"
echo "Dictionary: $DICT"
echo "================================"

