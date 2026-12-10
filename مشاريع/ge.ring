
############## مثال استخدام ##############


# أنشئ كائن
o = new Person

# بعد نهاية تعريف الكائن — استدعي دالة التعريف
تعريف_دوال_الاسناد(o)

# الآن يمكنك استخدام الغلاف الإنجليزي
o.setName("أحمد")
see o.getName() + nl   # يجب أن تطبع: السيد/ة أحمد (معالجة)

# ولا يزال يمكنك الوصول للخاصية العربية مباشرة
o.{ الاسم = "محمود" }
see o.الاسم + nl       # تطبع: محمود



# دالة تساعد على تعريف تناسب بين أسماء عربية / إنجليزية
func arabic_to_english_name arabicName
    # خريطة بسيطة — أضف كما تحتاج
    # هنا مثال: "الاسم" → "Name"
    if arabicName = "الاسم" return "Name"
    # مثال آخر
    if arabicName = "العمر" return "Age"
    # ... غيرها حسب تعريفك
    return ""
end

# الدالة الرئيسية: تأخذ object (نفسي) وتضيف دوال setter/getter إن لقيت دوال عربية
func تعريف_دوال_الاسناد obj
    # خذ قائمة الخصائص
    a = attributes(obj)
    # خذ قائمة الدوال المتاحة
    m = methods(obj)
    # لِكل خاصية
    for i = 1 to len(a)
        arabicAttr = a[i]
        en = arabic_to_english_name(arabicAttr)
        if en <> "" then
            # الاسم المتوقع للدوال العربية
            setterArab = "ضبط_" + arabicAttr        # مثال: ضبط_الاسم
            getterArab = "جلب_" + arabicAttr        # أو: جلب_الاسم
            # تحقق إذا الدالة العربية موجودة
            # ملاحظة: methods() تعيد أسماء الدوال
            if setterArab in m
                # أنشئ دالة setter انجليزية
                # نستخدم anonymous function كغلاف
                func wrapper_setter value
                    # استدعاء الدالة العربية
                    call obj.setterArab value
                end
                addmethod(obj, "set" + en, wrapper_setter)
            end
            if getterArab in m
                # أنشئ دالة getter انجليزية
                func wrapper_getter
                    result = call obj.getterArab
                    return result
                end
                addmethod(obj, "get" + en, wrapper_getter)
            end
        end
    next
end


Class Person
    الاسم   العمر

    # دوال عربية (setter / getter)
    func ضبط_الاسم قيمة
        الاسم = قيمة + " (معالجة)"
    end

    func جلب_الاسم
        return "السيد/ة " + الاسم
    end

    # ملاحظة: في هذا المثال لم نعرف setter/getter للعمر
end
