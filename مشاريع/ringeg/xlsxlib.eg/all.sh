#!/bin/bash

OUTPUT="all_contents.txt"

# Create/clear output file
> "$OUTPUT"

# Find all files recursively
find . -type f ! -name "$OUTPUT" | while IFS= read -r file; do
    echo "========================================" >> "$OUTPUT"
    echo "FILE: $file" >> "$OUTPUT"
    echo "========================================" >> "$OUTPUT"
    cat "$file" >> "$OUTPUT"
    echo -e "\n\n" >> "$OUTPUT"
done

echo "Done! All contents saved to $OUTPUT"

