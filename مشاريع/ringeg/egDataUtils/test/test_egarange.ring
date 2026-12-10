load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0


try
        assert_eq(call egarange(0, 5, 1), [0, 1, 2, 3, 4], "egarange : اختبار 1")
catch
        see "egarange : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egarange(2, 8, 2), [2, 4, 6], "egarange : اختبار 2")
catch
        see "egarange : فشل : في اختبار 2" + nl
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
