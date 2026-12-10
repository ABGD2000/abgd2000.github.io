#!/bin/bash

# ملفات تريد استثناؤها
exclude=("ringsyntax.ring" "stat.sh" "st.sh" "s.sh")

for file in *; do
  if [[ -f "$file" ]]; then
    
    # تحقق هل الملف ضمن الاستثناء
    skip=false
    for ex in "${exclude[@]}"; do
      if [[ "$file" == "$ex" ]]; then
        skip=true
        break
      fi
    done

    $skip && continue

    total_words=$(wc -w < "$file")

    # عد English words (only letters A-Z or a-z)
    en_words=$(grep -oE '\b[A-Za-z]+\b' "$file" | wc -l)

    echo "File: $file"
    echo "Total words: $total_words"
    echo "English words: $en_words"
    echo "-------------------------"

    # طباعة lines that contain at least one English word
    grep -E '[A-Za-z]+' "$file"

    echo "-------------------------"
    
  fi
done
