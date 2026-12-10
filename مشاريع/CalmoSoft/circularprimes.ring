load "stdlib.ring"

limit = 20
prim = 0
num = 0 
aPrimes = []

while num < limit
      flag = 1
      prim = prim + 1
      primStr = string(prim)
      for n = 1 to len(primStr)-1
          str1 = substr(primStr,n+1,len(primStr)-n)
          str2 = substr(primStr,1,n)
          primNew = str1 + str2
          primNum = number(primNew)
          if isprime(primNum) and isprime(prim) and primNum >= prim and prim > 9
             flag = 1
          else
             flag = 0
             exit
          ok
      next
      if isprime(prim) and prim < 10
         flag = 1
      but not isprime(prim) and prim < 10
         flag = 0
      ok
      if flag = 1
         num = num + 1
         add(aPrimes,prim)
      ok
end

see "The first 19 circular primes are:" + nl
showarray(aPrimes)

func showarray(vect)
     see "["
     svect = ""
     for n = 1 to len(vect)
         svect = svect + " " + vect[n] + ","
     next
     see left(svect, len(svect) - 1) + "]"
