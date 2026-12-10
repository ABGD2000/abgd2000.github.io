perfect = []
n = 1
while len(perfect)<20
      tot = n
      tsum = 0
      while tot!=1 
            tot = totient(tot)
            tsum = tsum + tot
      end
      if tsum=n 
         add(perfect,n)
      ok
      n = n + 2 
end
see "The first 20 perfect totient numbers are:" + nl
showarray(perfect)

func totient n
     tot = n
     i = 2
     while i*i <= n
           if n%i=0 
              while true
                    n = n/i
                    if n%i!=0 
                       exit
                    ok
              end 
              tot = tot - tot/i
           ok
           if i=2
              i = i + 1
           else
              i = i + 2
           ok
     end
    if n>1 
       tot -= tot/n
    ok
    return tot
 
func showArray array
     txt = ""
     see "["
     for n = 1 to len(array)
         txt = txt + array[n] + ","
     next
     txt = left(txt,len(txt)-1)
     txt = txt + "]"
     see txt
