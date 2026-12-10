#!/bin/bash

# ملفات تريد استثناؤها
exclude=("ringsyntax.ring" "stat.sh" "st.sh" "s.sh")

# الكلمات المطلوبة
words=("oProcessEditbox =" "msginfo"  ) # "QPlaintextedit" "محرر_النصوص" "شاشتي" msginfo  rnotetabwidth.ring

# مؤقت لتجميع المخرجات
temp_file=$(mktemp)

for file in *; do
  if [[ -f "$file" ]]; then

    # استثناء الملفات
    skip=false
    for ex in "${exclude[@]}"; do
      if [[ "$file" == "$ex" ]]; then
        skip=true
        break
      fi
    done
    $skip && continue

    total_words=$(wc -w < "$file")
    en_words=$(grep -oE '\b[A-Za-z]+\b' "$file" | wc -l)

    echo "File: $file"
    echo "Total words: $total_words"
    echo "English words: $en_words"
    echo "-------------------------"

    # البحث عن الكلمات حتى لو داخل كلمات أكبر
    awk -v file="$file" -v word_list="$(IFS=,; echo "${words[*]}")" '
    BEGIN {
      n = split(word_list, w, ",")
    }

    {
      line = tolower($0)

      for (i = 1; i <= n; i++) {
        target = tolower(w[i])
        pos = 1

        while ((idx = index(substr(line, pos), target)) > 0) {
          real_pos = pos + idx - 1

          print target " -> " file ": line " NR ": " $0

          pos = real_pos + length(target)
        }
      }
    }
    ' "$file" >> "$temp_file"

  fi
done

# بعد كل الملفات
echo "Matching words and lines:"
echo "-------------------------"
cat "$temp_file"

rm "$temp_file"
