load "stdlib.ring"

aMiss = [9,6,4,2,3,5,7,0,1]

for n = 0 to len(aMiss)+1
    if ! find(aMiss,n)        
       ? "Missing number is: " + n
       return
    ok
next
 
