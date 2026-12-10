load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0

 m1 = call egDataFrame(["id", "v1"], [[1, "a"], [2, "b"]])
 m2 = call egDataFrame(["id", "v2"], [[1, "x"], [3, "y"]])
        
see call egmerge(m1, m2, "id")["data"]
// see keys([["a", 1], ["b", 2]])
see nl

try
       
        assert_eq(len(call egmerge(m1, m2, "id")["data"]), 1, "egmerge : اختبار 1")
catch
        see "egmerge : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmerge(m1, m2, "no_key")["columns"], [], "egmerge : اختبار 2")
catch
        see "egmerge : فشل : في اختبار 2" + nl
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
