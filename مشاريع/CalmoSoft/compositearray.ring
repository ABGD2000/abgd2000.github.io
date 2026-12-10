aList= [:Eight = 8, :Two = 2, :Five = 5, :Nine = 9, :One = 1,
        :Three = 3, :Six = 6, :Seven = 7, :Four = 4, :Ten = 10]
bList = sort(aList,2)
for n = 1 to len(bList)
    len = len(bList[n][1])
    blen = 10-len
    ? bList[n][1] + space(blen) + bList[n][2]
next
