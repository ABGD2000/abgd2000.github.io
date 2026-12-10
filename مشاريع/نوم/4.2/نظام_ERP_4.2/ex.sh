#!/bin/bash
# ============================================================
# سكربت تصدير مرن - يقرأ أي مجلد ويكتب محتواه في ملف sh واحد
# يدعم:
#   - تحديد مجلد المصدر والوجهة
#   - تصفية الملفات (تضمين/استبعاد)
#   - الحفاظ على بنية المجلدات
#   - دعم الأحرف الخاصة والمسافات
#   - إضافة تعليمات مخصصة
# ============================================================

# ============================================================
# 1. الإعدادات الافتراضية
# ============================================================
SOURCE_DIR="${1:-.}"                      # المجلد المصدر (افتراضي: المجلد الحالي)
OUTPUT_FILE="${2:-export_$(date +%Y%m%d_%H%M%S).sh}"  # ملف الوجهة
EXCLUDE_PATTERNS=("*.tmp" "*.swp" "*~" ".DS_Store" "Thumbs.db" "*.log")
INCLUDE_PATTERNS=()
ROOT_DIR_NAME="$(basename "$SOURCE_DIR")"  # اسم المجلد الجذر
PRESERVE_STRUCTURE=true                     # الحفاظ على بنية المجلدات
CREATE_DIRS=true                            # إنشاء المجلدات في الوجهة
ADD_HEADER=true                             # إضافة رأس للملف
ADD_FOOTER=true                             # إضافة خاتمة للملف
VERBOSE=true                               # عرض تفاصيل التصدير

# ============================================================
# 2. دوال مساعدة
# ============================================================
print_usage() {
    cat << EOF
الاستخدام: $0 [المجلد_المصدر] [ملف_الوجهة] [خيارات]

الخيارات:
  -h, --help          عرض هذه المساعدة
  -v, --verbose       عرض تفاصيل التصدير
  -q, --quiet         عدم عرض أي رسائل (صامت)
  -e, --exclude <نمط> استبعاد ملفات تطابق النمط (يمكن تكرارها)
  -i, --include <نمط> تضمين ملفات تطابق النمط فقط (يمكن تكرارها)
  -o, --output <ملف>  تحديد ملف الوجهة
  -r, --root <اسم>    تحديد اسم المجلد الجذر (افتراضي: اسم المصدر)
  -n, --no-dirs       عدم إنشاء المجلدات في الوجهة
  -f, --flat          وضع مسطح (عدم الحفاظ على بنية المجلدات)
  -c, --custom-header <نص> إضافة رأس مخصص للملف
  -t, --custom-footer <نص> إضافة خاتمة مخصصة للملف

أمثلة:
  $0 ~/my_project              # تصدير مجلد المشروع
  $0 ~/my_project backup.sh    # تصدير إلى ملف محدد
  $0 -e "*.log" -e "*.tmp" my_app  # استبعاد ملفات log و tmp
  $0 -i "*.sh" -i "*.py" scripts/  # تضمين ملفات sh و py فقط

EOF
}

# دالة للطباعة حسب وضع الصمت
log() {
    if [ "$VERBOSE" = true ]; then
        echo "$@"
    fi
}

# دالة للتحقق مما إذا كان الملف مستبعداً
is_excluded() {
    local file="$1"
    for pattern in "${EXCLUDE_PATTERNS[@]}"; do
        if [[ "$file" == $pattern ]]; then
            return 0  # مستبعد
        fi
    done
    return 1  # غير مستبعد
}

# دالة للتحقق مما إذا كان الملف مضموماً (إذا تم تحديد تضمين)
is_included() {
    if [ ${#INCLUDE_PATTERNS[@]} -eq 0 ]; then
        return 0  # جميع الملفات مضمنة
    fi
    local file="$1"
    for pattern in "${INCLUDE_PATTERNS[@]}"; do
        if [[ "$file" == $pattern ]]; then
            return 0  # مضمن
        fi
    done
    return 1  # غير مضمن
}

# دالة لكتابة محتوى ملف مع تجنب مشاكل heredoc
write_file_content() {
    local dest_path="$1"
    local content="$2"
    
    # استخدام printf مع %s لتجنب تفسير الأحرف الخاصة
    printf '%s' "$content"
}

# ============================================================
# 3. معالجة الخيارات
# ============================================================
while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            print_usage
            exit 0
            ;;
        -v|--verbose)
            VERBOSE=true
            shift
            ;;
        -q|--quiet)
            VERBOSE=false
            shift
            ;;
        -e|--exclude)
            EXCLUDE_PATTERNS+=("$2")
            shift 2
            ;;
        -i|--include)
            INCLUDE_PATTERNS+=("$2")
            shift 2
            ;;
        -o|--output)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        -r|--root)
            ROOT_DIR_NAME="$2"
            shift 2
            ;;
        -n|--no-dirs)
            CREATE_DIRS=false
            shift
            ;;
        -f|--flat)
            PRESERVE_STRUCTURE=false
            shift
            ;;
        -c|--custom-header)
            CUSTOM_HEADER="$2"
            shift 2
            ;;
        -t|--custom-footer)
            CUSTOM_FOOTER="$2"
            shift 2
            ;;
        -*)
            echo "❌ خيار غير معروف: $1"
            print_usage
            exit 1
            ;;
        *)
            # إذا لم يتم تعيين المصدر بعد
            if [ -z "$SOURCE_DIR_SET" ]; then
                SOURCE_DIR="$1"
                SOURCE_DIR_SET=true
            elif [ -z "$OUTPUT_FILE_SET" ]; then
                OUTPUT_FILE="$1"
                OUTPUT_FILE_SET=true
            else
                echo "❌ معامل إضافي غير متوقع: $1"
                exit 1
            fi
            shift
            ;;
    esac
done

# ============================================================
# 4. التحقق من وجود المجلد المصدر
# ============================================================
if [ ! -d "$SOURCE_DIR" ]; then
    echo "❌ خطأ: المجلد المصدر غير موجود: $SOURCE_DIR"
    exit 1
fi

log "📤 بدء تصدير المجلد: $SOURCE_DIR"
log "📄 ملف الوجهة: $OUTPUT_FILE"

# ============================================================
# 5. كتابة رأس الملف
# ============================================================
cat > "$OUTPUT_FILE" << 'EOF'
#!/bin/bash
# ============================================================
# سكربت استعادة النظام - تم إنشاؤه تلقائياً
# ============================================================

EOF

# إضافة رأس مخصص إن وجد
if [ -n "$CUSTOM_HEADER" ]; then
    echo "# $CUSTOM_HEADER" >> "$OUTPUT_FILE"
fi

# إضافة معلومات التصدير
cat >> "$OUTPUT_FILE" << EOF
# المصدر: $SOURCE_DIR
# تاريخ التصدير: $(date)
# اسم الجذر: $ROOT_DIR_NAME
# ============================================================

echo "🚀 بدء استعادة النظام..."

EOF

# ============================================================
# 6. كتابة دوال مساعدة في ملف الوجهة
# ============================================================
cat >> "$OUTPUT_FILE" << 'EOF'
# دالة لإنشاء مجلدات
create_dirs() {
    mkdir -p "$1"
}

# دالة لكتابة ملف
write_file() {
    local dest="$1"
    local content="$2"
    echo "📝 كتابة: $dest"
    echo "$content" > "$dest"
}

EOF

# ============================================================
# 7. تصدير الملفات
# ============================================================
# إعلان مسار الجذر
echo "ROOT_DIR=\"$ROOT_DIR_NAME\"" >> "$OUTPUT_FILE"

# إذا كان الحفاظ على البنية مفعلاً
if [ "$PRESERVE_STRUCTURE" = true ]; then
    echo "mkdir -p \"\$ROOT_DIR\"" >> "$OUTPUT_FILE"
fi

# تعقب الملفات المصدرة
EXPORTED_FILES=0

# البحث عن جميع الملفات في المجلد المصدر
while IFS= read -r -d '' file; do
    # المسار النسبي
    relative_path="${file#$SOURCE_DIR/}"
    
    # إذا كان وضع مسطح، نأخذ اسم الملف فقط
    if [ "$PRESERVE_STRUCTURE" = false ]; then
        dest_path="$ROOT_DIR_NAME/$(basename "$file")"
    else
        dest_path="$ROOT_DIR_NAME/$relative_path"
    fi
    
    # التحقق من الاستبعاد والتضمين
    if is_excluded "$relative_path"; then
        log "   ⏭️ مستبعد: $relative_path"
        continue
    fi
    
    if ! is_included "$relative_path"; then
        log "   ⏭️ غير مضمن: $relative_path"
        continue
    fi
    
    # قراءة محتوى الملف
    content=$(cat "$file")
    
    # إنشاء المجلدات إذا لزم الأمر
    if [ "$CREATE_DIRS" = true ] && [ "$PRESERVE_STRUCTURE" = true ]; then
        dir_path=$(dirname "$dest_path")
        if [ "$dir_path" != "." ]; then
            echo "mkdir -p \"\$ROOT_DIR/$dir_path\" 2>/dev/null" >> "$OUTPUT_FILE"
        fi
    fi
    
    # كتابة الملف في سكربت التصدير
    {
        echo ""
        echo "# ----- $relative_path -----"
        echo "cat > \"\$ROOT_DIR/$dest_path\" << 'ENDOFFILE'"
        cat "$file"
        echo "ENDOFFILE"
        echo "# ----- نهاية $relative_path -----"
    } >> "$OUTPUT_FILE"
    
    EXPORTED_FILES=$((EXPORTED_FILES + 1))
    log "   ✅ تم تصدير: $relative_path"
    
done < <(find "$SOURCE_DIR" -type f -print0)

# ============================================================
# 8. إضافة خاتمة الملف
# ============================================================
cat >> "$OUTPUT_FILE" << 'EOF'

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║     ✅ تم استعادة النظام بنجاح!                        ║"
echo "║                                                            ║"
echo "║  المجلد المستعاد: \$ROOT_DIR                            ║"
echo "║                                                            ║"
echo "║  للاستخدام:                                                ║"
echo "║    cd \$ROOT_DIR                                           ║"
echo "║    # قم بتشغيل الملف المناسب                             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

EOF

# إضافة خاتمة مخصصة إن وجدت
if [ -n "$CUSTOM_FOOTER" ]; then
    echo "# $CUSTOM_FOOTER" >> "$OUTPUT_FILE"
fi

# ============================================================
# 9. جعل الملف قابلاً للتنفيذ
# ============================================================
chmod +x "$OUTPUT_FILE"

# ============================================================
# 10. عرض النتيجة النهائية
# ============================================================
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║     ✅ تم تصدير النظام بنجاح!                            ║"
echo "║                                                            ║"
echo "║  المصدر: $SOURCE_DIR                                      ║"
echo "║  الملف الناتج: $OUTPUT_FILE                              ║"
echo "║  عدد الملفات المصدرة: $EXPORTED_FILES                    ║"
echo "║  حجم الملف: $(du -h "$OUTPUT_FILE" | cut -f1)            ║"
echo "║                                                            ║"
echo "║  لاستعادة النظام في جهاز آخر:                             ║"
echo "║    ./$OUTPUT_FILE                                        ║"
echo "║                                                            ║"
echo "║  أو:                                                       ║"
echo "║    bash $OUTPUT_FILE                                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# ============================================================
# 11. إظهار كيفية استخدام السكربت (مرجع سريع)
# ============================================================
if [ "$VERBOSE" = true ]; then
    echo "📖 مرجع سريع:"
    echo "   استبعاد ملفات: $0 -e '*.log' -e '*.tmp' <مجلد>"
    echo "   تضمين ملفات: $0 -i '*.sh' -i '*.py' <مجلد>"
    echo "   وضع مسطح: $0 -f <مجلد>"
    echo ""
fi
