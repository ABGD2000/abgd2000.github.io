
if almostEqual(kurtosis([1, 2, 3, 4, 5]) , -1.20)
see " see kurtosis([1, 2, 3, 4, 5]) ناجح : في اختبار 1 "  + nl
else
see " see kurtosis([1, 2, 3, 4, 5]) خطأ : في اختبار 1 "  + nl
ok
decimals(5)
rus= kurtosis([1, 2, 3, 4, 5])
see rus
see nl
see type(rus) see nl
see almostEqual(rus,-1.2)
see nl
see ""+rus=""+-1.2
see nl
see -1.2=-1.2
see nl


func sum_list(lst)  {
        total = 0
        for x in lst
                if isnumber(x) total += x ok
        next
        return total
}

func mean(lst)  {
        return sum_list(lst) / len(lst)
}

func std_1(lst)  {
        m = mean(lst)
        s = 0
        for x in lst
                s += pow(x - m,2)
        next
   
        return sqrt(s / (len(lst)-1) )
}


func kurtosis(lst) {
        n = len(lst)
        if n < 4 {
                return 0
        }

        m =  mean(lst)
        s =  std_1(lst)
        if s = 0 {
                return 0
        }

        sum = 0
        for x in lst
                sum += pow((x - m) / s, 4)
        next

        return (n * (n + 1) / ((n - 1) * (n - 2) * (n - 3))) * sum - (3 * pow(n - 1, 2) / ((n - 2) * (n - 3)))
}

func almostEqual(a, b)
    return fabs(a - b) < 0.000001
