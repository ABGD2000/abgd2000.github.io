/* arabic_text.ring — game-engine-oriented Arabic helpers */
func fixIsolatedForms text
    aMap = [
        [0xFE80, 0x0621], [0xFE81, 0x0622], [0xFE83, 0x0623], [0xFE85, 0x0624],
        [0xFE87, 0x0625], [0xFE8D, 0x0627], [0xFE93, 0x0629], [0xFEA9, 0x062F],
        [0xFEAB, 0x0630], [0xFEAD, 0x0631], [0xFEAF, 0x0632], [0xFEED, 0x0648],
        [0xFEEF, 0x0649]
    ]
    aCodes = utf8Decode(text)
    for i = 1 to len(aCodes)
        for aPair in aMap
            if aCodes[i] = aPair[1]
                aCodes[i] = aPair[2]
                exit
            ok
        next
    next
    return utf8Encode(aCodes)

func uniqueCharset text
    aSeen = []; aCodes = utf8Decode(text)
    for nCode in aCodes
        if find(aSeen, nCode) = 0 aSeen + nCode ok
    next
    return utf8Encode(aSeen)

func prepareArabicForRaylib text
    return fixIsolatedForms(arabicShapeForGame(text))
end

func prepareArabicShapedOnly text
    return fixIsolatedForms(arabicShapeOnly(text))
end
