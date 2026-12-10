load "stdlib.ring"

miss = [9,6,4,2,3,5,7,0,1]

for n = 0 to len(miss)+1
    check = find(miss,n)
    if check = 0
       missNum = n
       exit
    ok
next

see "Missing number is: " + missNum + nl
 
