load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0

see  call egDataFrame(["name", "age"], [["Ali", 20], ["Sara", 25]])
// see keys([["a", 1], ["b", 2]])
see nl

try
        df_test = call egDataFrame(["name", "age"], [["Ali", 20], ["Sara", 25]])
        assert_eq(df_test["columns"], ["name", "age"], "egDataFrame : اختبار 1")
catch
        see "egDataFrame : فشل : في اختبار 1" + nl
        err_count++
done

try
        df_test2 = call egDataFrame(["x"], [[10]])
        assert_eq(len(df_test2["data"]), 1, "egDataFrame : اختبار 2")
catch
        see "egDataFrame : فشل : في اختبار 2" + nl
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
