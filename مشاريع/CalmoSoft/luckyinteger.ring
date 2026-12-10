Lucky    = [1,1,4,3,2,4,3,4,3,2,4,4]
Lucky    = sort(Lucky)

okLucky  = []
newLucky = []

for n = 1 to len(Lucky)
		okLucky = []
		add(okLucky,Lucky[n])
 		for m = n + 1 to len(Lucky)	
			if Lucky[n] = Lucky[m]
			 	add(okLucky,Lucky[m])
                n = m
			ok
		next
		if okLucky[1] = len(okLucky) and len(okLucky) > len(newLucky)
           newLucky = okLucky	 
		ok
next

see "Input integers: " + "1,1,4,3,2,4,3,4,3,2,4,4" + nl
see "Lucky integer is: " + newLucky[1] + nl
