str = []
people = [2,3,5,11]
result = list(len(people))
for i=1 to len(people)
    str = []
    see "" + people[i] + ": "
    fair(25, people[i])
    for n = 1 to len(result)
        add(str,result[n])
    next
    showarray(str)
next

func fair(n,base)
     result = list(n)
     for i=1 to n
         j = i-1
         t = 0
         while j>0 
               t = t + j % base
               j = floor(j/base)
         end
         result[i] = t % base
     next
     return [base,result]


func showarray(vect)
     see "["
     svect = ""
     for n = 1 to len(vect)
         svect = svect + " " + vect[n] + ","
     next
     svect = left(svect, len(svect) - 1)
     see svect
     see "]" + nl
