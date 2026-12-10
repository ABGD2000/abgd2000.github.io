load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0

see isclass(egmode) // isclass(1) bad! , isclass([]) bad!
see nl

see call egstd_1([1, 2, 3, 4, 5])
see nl
rus= call egkurtosis([1, 2, 3, 4, 5]) 
see rus
see nl
see type(rus) see nl 
see rus=-1.2 
see nl 
see -1.2=-1.2
see nl

try
        assert_eq(call egkurtosis([1, 2, 3, 4, 5]), -1.2, "egkurtosis : اختبار 1")
catch
        see "egkurtosis : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egkurtosis([2, 4, 6, 8, 10]), -1.2, "egkurtosis : اختبار 2")
catch
        see "egkurtosis : فشل : في اختبار 2" + nl
        err_count++
done
see nl + "=== ملخص الاختبارات ===" + nl
see "ناجح: " + pass_count + nl
see "خطأ: " + fail_count + nl
see "فشل (استثناء): " + err_count + nl

func almostEqual(a, b)
    return fabs(a - b) < 0.000001

func test_eq actual, expected

if islist(actual) && islist(expected) && len(actual)=len(expected)
 
    for item=1 to len(actual)
         if(!test_eq(actual[item],expected[item]))
              return 0
         ok
    next
 return 1
elseif  isnumber(actual) &&  isnumber(expected) 
 return almostEqual(actual , expected )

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

// تساوي قيمة معامل التفرطح الزائد (Excess Kurtosis) للمجموعة [1, 2, 3, 4, 5] -1.3 (في دوال بايثون الافتراضية مثل scipy.stats.kurtosis) أو -1.2 (عند // استخدام تصحيح العينة في pandas أو Excel)، بينما تساوي قيمة التفرطح الخام (Raw Kurtosis) 1.7. [1] (https://en.wikipedia.org/wiki/Kurtosis), [2] (https://www.investopedia.com/terms/k/kurtosis.asp)

// لماذا القيمة سالبة وتساوي هذا الرقم؟

// يقيس معامل التفرطح مدى تركز القيم في الأطراف (الذيول) مقارنة بالتوزيع الطبيعي. ولأن الأرقام [1, 2, 3, 4, 5] موزعة بالتساوي (توزيع منتظم) ولا تحتوي على أي قيم متطرفة بعيدة عن الوسط، يكون التوزيع مفلطحًا وذو ذيول خفيفة جدًا (Platykurtic)، مما يعطي قيمة سالبة أقل من الصفر. [1] (https://www.mathwords.com/k/kurtosis.htm), [2] (https://www.facebook.com/groups/716721052041720/posts/2538478893199251/)

// خطوات الحساب الرياضي (للمجتمع الإحصائي)
// 
// 1. حساب المتوسط الحسابي (\(\mu \)):
// \(\mu =\frac{1+2+3+4+5}{5}=3\)
// 2. حساب الانحرافات عن المتوسط (\(x_i - \mu\)):
// \([-2,-1,0,1,2]\)
// 3. حساب التباين (\(\sigma ^{2}\)) (العزم الثاني):
// \(\sigma ^{2}=\frac{(-2)^{2}+(-1)^{2}+0^{2}+1^{2}+2^{2}}{5}=\frac{4+1+0+1+4}{5}=\frac{10}{5}=2\)
// 4. حساب العزم الرابع (\(\mu _{4}\)):
// \(\mu _{4}=\frac{(-2)^{4}+(-1)^{4}+0^{4}+1^{4}+2^{4}}{5}=\frac{16+1+0+1+16}{5}=\frac{34}{5}=6.8\)
// 5. حساب التفرطح الخام والزائد:
// 	• التفرطح الخام (Pearson): يُحسب بقسمة العزم الرابع على مربع التباين (\(\sigma ^{4}\)):
// \(\text{Kurtosis}=\frac{6.8}{2^{2}}=\frac{6.8}{4}=1.7\)
// 	• التفرطح الزائد (Fisher): يُطرح منه 3 (قيمة التوزيع الطبيعي القياسي) لتصبح النتيجة: [1] (https://www.mathwords.com/k/kurtosis.htm)
// \(\text{Excess\ Kurtosis}=1.7-3=-1.3\)
// (ملاحظة: مكتبات مثل pandas وبرامج مثل Excel تطبق معادلة تصحيح التحيز للعينات الصغيرة \(G_{2}\)، مما يجعل الناتج -1.2 بدلاً من -1.3). [1] (https://www.investopedia.com/terms/k/kurtosis.asp), [2] (https://en.wikipedia.org/wiki/Kurtosis)
// هل تستخدم مكتبة برمجية محددة (مثل SciPy أو Pandas) أم تحل مسألة إحصائية يدوية حتى أؤكد لك الصيغة المعتمدة في سياقك؟
// Hide Code
// python
// import scipy.stats as stats
// import pandas as pd
// import numpy as np
// 
// data = [1, 2, 3, 4, 5]
// excess_scipy = stats.kurtosis(data, bias=True)
// excess_unbiased = stats.kurtosis(data, bias=False)
// raw_kurtosis = stats.kurtosis(data, fisher=False, bias=True)
// pd_kurt = pd.Series(data).kurt()

// print("excess_scipy (fisher=True, bias=True):", excess_scipy)
// print("excess_unbiased (fisher=True, bias=False / pandas / excel):", excess_unbiased)
// print("raw_kurtosis (fisher=False, bias=True):", raw_kurtosis)
// print("pd_kurt:", pd_kurt)
// Use code with caution.

