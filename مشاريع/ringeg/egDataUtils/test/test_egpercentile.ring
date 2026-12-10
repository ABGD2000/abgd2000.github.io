load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0

see call egpercentile([10, 20, 30, 40], 50)
// see keys([["a", 1], ["b", 2]])
see nl

try
        assert_eq(call egpercentile([10, 20, 30, 40], 50), 30, "egpercentile : اختبار 1")
catch
        see "egpercentile : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egpercentile([10, 20, 30, 40], 100), 40, "egpercentile : اختبار 2")
catch
        see "egpercentile : فشل : في اختبار 2" + nl
        err_count++
done

see nl + "=== ملخص الاختبارات ===" + nl
see "ناجح: " + pass_count + nl
see "خطأ: " + fail_count + nl
see "فشل (استثناء): " + err_count + nl

func test_eq actual, expected

if islist(actual) && islist(expected) && len(actual)=len(expected)
 
    for item=1 to len(actual)
         if(!test_eq(actual[item],expected[item]))
              return 0
         ok
    next
 return 1
else 

 return  (actual = expected)

ok
end

func assert_eq actual, expected, label
        if test_eq(actual , expected)
                see label + " : ناجح" + nl
                pass_count++
        else
                see label + " : خطأ (المتوقع: "
                see expected
                see " | الفعلي: "
                see actual
                see ")" + nl
                fail_count++
        ok
end


// في مكتبة NumPy، النتيجة هي 25.0 (من نوع float64) لأن المكتبة تستخدم الاستيفاء الخطي (Linear Interpolation) كطريقة افتراضية (method='linear').
// 
// كيف تحسبها NumPy بالضبط؟
// 
// 1. تحديد الفهرس الافتراضي (Virtual Index). تحسب الدالة الموقع النسبي للمئين باستخدام المعادلة التالية، حيث N هو عدد العناصر (4) و q هو النسبة المئوية (50):
//  \(\text{index}=\frac{q}{100}\times (N-1)=\frac{50}{100}\times (4-1)=1.5\)
// 2. استخراج الجزء الصحيح والكسري. تقسم NumPy الفهرس 1.5 إلى جزأين:
// 	• الجزء الصحيح (i = 1). يشير إلى العنصر الثاني في المصفوفة وقيمته 20.
// 	• الجزء الكسري (g = 0.5). يمثل المسافة المتبقية نحو العنصر التالي (i + 1 = 2) وقيمته 30.
// 3. تطبيق معادلة الاستيفاء الخطي. تجمع القيمة الأولى مع نسبة الجزء الكسري من الفرق بين القيمتين:
// \(\text{Result}=a[i]+g\times (a[i+1]-a[i])\)
// \(\text{Result}=20+0.5\times (30-20)=20+5=25.0\)

// تغيير النتيجة باستخدام معامل method
// 
// إذا كنت لا تريد استيفاءً خطيًا في NumPy، يمكنك تغيير معامل method داخل دالة np.percentile([10, 20, 30, 40], 50, method=...) للحصول على نتائج مختلفة:
// 
// قيمة معامل method	طريقة العمل	النتيجة لمصفوفتك
// linear (الافتراضي)	يحسب القيمة الوسطى بالاستيفاء الخطي.	25.0
// lower	يختار القيمة الأدنى مباشرةً عند الفهرس الصحيح (i=1).	20
// higher	يختار القيمة الأعلى مباشرةً عند الفهرس التالي (i+1=2).	30
// midpoint	يحسب المتوسط الحسابي البسيط للقيمتين المحيطتين.	25.0
// nearest	يختار القيمة الأقرب للفهرس (يقرب 1.5 إلى أقرب عدد زوجي وهو 2).	30
// 
// إذا كنت تعمل على مصفوفة متعددة الأبعاد (2D Array) أو تتعامل مع قيم مفقودة (NaN)، أخبرني لأوضح لك كيفية استخدام معامل axis أو دالة np.nanpercentile.

