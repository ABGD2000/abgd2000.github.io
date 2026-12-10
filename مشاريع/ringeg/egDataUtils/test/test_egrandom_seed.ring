load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0


// see keys([["a", 1], ["b", 2]])
see nl


try
        call egrandom_seed(123)
        r1 = call egrand(2, 2)
        call egrandom_seed(123)
        r2 = call egrand(2, 2)
        assert_eq(r1, r2, "egrandom_seed : اختبار 1")
catch
        see "egrandom_seed : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egrandom_seed(42)
        assert_eq(len(call egrand(1, 3)[1]), 3, "egrandom_seed : اختبار 2")
catch
        see "egrandom_seed : فشل : في اختبار 2" + nl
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

elseif (!islist(actual) && !islist(expected))  

 return  (""+actual = ""+expected)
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
