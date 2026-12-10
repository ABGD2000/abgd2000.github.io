load "../egDataUtils.ring"

try 
see call egmax([5, 10, 15]) 
see nl
if call egmax([5, 10, 15]) = 15
see " see call egmax([5, 10, 15]) ناجح : في اختبار 1 "  + nl
else
see " see call egmax([5, 10, 15]) خطأ : في اختبار 1 "  + nl
ok
catch
see " see call egmax([5, 10, 15]) فشل : في اختبار 1 "  + nl
done
