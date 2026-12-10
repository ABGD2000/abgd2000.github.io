load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0

see nl
see fexists("tmp_out_test.csv")
//see call egexists("tmp_out_test.csv")
// see keys([["a", 1], ["b", 2]])
see nl

try
        assert_eq(call egexists("tmp_out_test.csv"), true, "egexists : اختبار 1")
catch
        see "egexists : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("no_such_file_999.txt"), false, "egexists : اختبار 2")
catch
        see "egexists : فشل : في اختبار 2" + nl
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
