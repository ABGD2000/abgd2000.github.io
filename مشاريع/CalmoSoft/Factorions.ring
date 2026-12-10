load "stdlib.ring"

for n = 1 to 1000000
    fac = 0
    numStr = string(n)
    for m = 1 to len(numStr)
        num = number(numStr[m])
        fac = fac + factorial(num)
    next
    if n = fac  
       see "Factorian: " + n + nl
    ok
next
see "ok" + nl
