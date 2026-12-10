load "stdlib.ring"

inputStr = ["","   ","2","333",".55","tttTTT","4444 444k"]

for n = 1 to len(inputStr)
    check = 1
    for x = 1 to len(inputStr[n])
        for y = x + 1 to len(inputStr[n])
            if inputStr[n][x] != inputStr[n][y]
               check = 0
               char = inputStr[n][y]
               see "Input = " + "'" + inputStr[n] + "'" + ", length = " + len(inputStr[n]) + nl
               see " First difference at position " + y + ", character = " + "'" + char + "'" + nl
               exit 2
            ok
        next
    next
    if check = 1
       see "Input = " + "'" + inputStr[n] + "'" + ", length = " + len(inputStr[n]) + nl
       see "  All characters are the same." + nl
    ok
next
