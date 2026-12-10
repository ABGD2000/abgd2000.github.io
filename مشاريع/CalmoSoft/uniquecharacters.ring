load "stdlib.ring"

inputStr = ["",".","abcABC","XYZ ZYX","1234567890ABCDEFGHIJKLMN0PQRSTUVWXYZ"]

for n = 1 to len(inputStr)
    check = 1
    for x = 1 to len(inputStr[n])
        for y = x + 1 to len(inputStr[n])
            if inputStr[n][x] = inputStr[n][y]
               check = 0
               char = inputStr[n][x]
               see "Input = " + "'" + inputStr[n] + "'" + ", length = " + len(inputStr[n]) + nl
               see " First duplicate at positions " + x + " and " + y + ", character = " + "'" + char + "'" + nl
               exit 2
            ok
        next
    next
    if check = 1
       see "Input = " + "'" + inputStr[n] + "'" + ", length = " + len(inputStr[n]) + nl
       see " All characters are unique." + nl
    ok
next
