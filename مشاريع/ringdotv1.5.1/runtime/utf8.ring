/* RingUTF8 — Unicode + Arabic shaping for Ring */
_g_hexChars = "0123456789ABCDEF"
_g_shapingCount = 0x064A - 0x0621 + 1
_g_shapingData = list(_g_shapingCount)
for _g_si = 1 to _g_shapingCount
    _g_shapingData[_g_si] = [0, 0, 0, 0, 0]
next
_g_shapingData[1]  = [0xFE80, 0, 0, 0, 0]
_g_shapingData[2]  = [0xFE81, 0xFE82, 0, 0, 0]
_g_shapingData[3]  = [0xFE83, 0xFE84, 0, 0, 0]
_g_shapingData[4]  = [0xFE85, 0xFE86, 0, 0, 0]
_g_shapingData[5]  = [0xFE87, 0xFE88, 0, 0, 0]
_g_shapingData[6]  = [0xFE89, 0xFE8A, 0xFE8B, 0xFE8C, 1]
_g_shapingData[7]  = [0xFE8D, 0xFE8E, 0, 0, 0]
_g_shapingData[8]  = [0xFE8F, 0xFE90, 0xFE91, 0xFE92, 1]
_g_shapingData[9]  = [0xFE93, 0xFE94, 0, 0, 0]
_g_shapingData[10] = [0xFE95, 0xFE96, 0xFE97, 0xFE98, 1]
_g_shapingData[11] = [0xFE99, 0xFE9A, 0xFE9B, 0xFE9C, 1]
_g_shapingData[12] = [0xFE9D, 0xFE9E, 0xFE9F, 0xFEA0, 1]
_g_shapingData[13] = [0xFEA1, 0xFEA2, 0xFEA3, 0xFEA4, 1]
_g_shapingData[14] = [0xFEA5, 0xFEA6, 0xFEA7, 0xFEA8, 1]
_g_shapingData[15] = [0xFEA9, 0xFEAA, 0, 0, 0]
_g_shapingData[16] = [0xFEAB, 0xFEAC, 0, 0, 0]
_g_shapingData[17] = [0xFEAD, 0xFEAE, 0, 0, 0]
_g_shapingData[18] = [0xFEAF, 0xFEB0, 0, 0, 0]
_g_shapingData[19] = [0xFEB1, 0xFEB2, 0xFEB3, 0xFEB4, 1]
_g_shapingData[20] = [0xFEB5, 0xFEB6, 0xFEB7, 0xFEB8, 1]
_g_shapingData[21] = [0xFEB9, 0xFEBA, 0xFEBB, 0xFEBC, 1]
_g_shapingData[22] = [0xFEBD, 0xFEBE, 0xFEBF, 0xFEC0, 1]
_g_shapingData[23] = [0xFEC1, 0xFEC2, 0xFEC3, 0xFEC4, 1]
_g_shapingData[24] = [0xFEC5, 0xFEC6, 0xFEC7, 0xFEC8, 1]
_g_shapingData[25] = [0xFEC9, 0xFECA, 0xFECB, 0xFECC, 1]
_g_shapingData[26] = [0xFECD, 0xFECE, 0xFECF, 0xFED0, 1]
_g_shapingData[32] = [0x0640, 0x0640, 0x0640, 0x0640, 1]
_g_shapingData[33] = [0xFED1, 0xFED2, 0xFED3, 0xFED4, 1]
_g_shapingData[34] = [0xFED5, 0xFED6, 0xFED7, 0xFED8, 1]
_g_shapingData[35] = [0xFED9, 0xFEDA, 0xFEDB, 0xFEDC, 1]
_g_shapingData[36] = [0xFEDD, 0xFEDE, 0xFEDF, 0xFEE0, 1]
_g_shapingData[37] = [0xFEE1, 0xFEE2, 0xFEE3, 0xFEE4, 1]
_g_shapingData[38] = [0xFEE5, 0xFEE6, 0xFEE7, 0xFEE8, 1]
_g_shapingData[39] = [0xFEE9, 0xFEEA, 0xFEEB, 0xFEEC, 1]
_g_shapingData[40] = [0xFEED, 0xFEEE, 0, 0, 0]
_g_shapingData[41] = [0xFEEF, 0xFEF0, 0, 0, 0]
_g_shapingData[42] = [0xFEF1, 0xFEF2, 0xFEF3, 0xFEF4, 1]

func _shapeLookup cp
    idx = cp - 0x0621 + 1
    if idx < 1 or idx > 42 return NULL ok
    entry = _g_shapingData[idx]
    if entry[1] = 0 return NULL ok
    return entry

func utf8Decode text
    result = []; textLen = len(text); i = 1
    while i <= textLen
        b1 = ascii(text[i])
        if b1 < 0x80
            result + b1; i++
        elseif (b1 & 0xE0) = 0xC0
            if i + 1 <= textLen
                b2 = ascii(text[i + 1])
                if (b2 & 0xC0) = 0x80
                    cp = ((b1 & 0x1F) << 6) | (b2 & 0x3F)
                    if cp >= 0x80 result + cp else result + 0xFFFD ok
                else result + 0xFFFD ok
                i += 2
            else result + 0xFFFD; i++ ok
        elseif (b1 & 0xF0) = 0xE0
            if i + 2 <= textLen
                b2 = ascii(text[i + 1]); b3 = ascii(text[i + 2])
                if (b2 & 0xC0) = 0x80 and (b3 & 0xC0) = 0x80
                    cp = ((b1 & 0x0F) << 12) | ((b2 & 0x3F) << 6) | (b3 & 0x3F)
                    if cp >= 0x800 result + cp else result + 0xFFFD ok
                else result + 0xFFFD ok
                i += 3
            else result + 0xFFFD; i++ ok
        elseif (b1 & 0xF8) = 0xF0
            if i + 3 <= textLen
                b2 = ascii(text[i + 1]); b3 = ascii(text[i + 2]); b4 = ascii(text[i + 3])
                if (b2 & 0xC0) = 0x80 and (b3 & 0xC0) = 0x80 and (b4 & 0xC0) = 0x80
                    cp = ((b1 & 0x07) << 18) | ((b2 & 0x3F) << 12) | ((b3 & 0x3F) << 6) | (b4 & 0x3F)
                    if cp >= 0x10000 and cp <= 0x10FFFF result + cp else result + 0xFFFD ok
                else result + 0xFFFD ok
                i += 4
            else result + 0xFFFD; i++ ok
        else result + 0xFFFD; i++ ok
    end
    return result

func utf8Encode codepoints
    parts = []; cpLen = len(codepoints)
    for i = 1 to cpLen
        cp = codepoints[i]
        if cp < 0x80
            parts + char(cp)
        elseif cp < 0x800
            parts + (char(0xC0 | ((cp >> 6) & 0x1F)) + char(0x80 | (cp & 0x3F)))
        elseif cp < 0x10000
            parts + (char(0xE0 | ((cp >> 12) & 0x0F)) + char(0x80 | ((cp >> 6) & 0x3F)) + char(0x80 | (cp & 0x3F)))
        elseif cp <= 0x10FFFF
            parts + (char(0xF0 | ((cp >> 18) & 0x07)) + char(0x80 | ((cp >> 12) & 0x3F)) + char(0x80 | ((cp >> 6) & 0x3F)) + char(0x80 | (cp & 0x3F)))
        ok
    next
    result = ""
    for i = 1 to len(parts) result += parts[i] next
    return result

func utf8Char cp
    if cp < 0x80 return char(cp) ok
    if cp < 0x800 return char(0xC0 | ((cp >> 6) & 0x1F)) + char(0x80 | (cp & 0x3F)) ok
    if cp < 0x10000 return char(0xE0 | ((cp >> 12) & 0x0F)) + char(0x80 | ((cp >> 6) & 0x3F)) + char(0x80 | (cp & 0x3F)) ok
    if cp <= 0x10FFFF return char(0xF0 | ((cp >> 18) & 0x07)) + char(0x80 | ((cp >> 12) & 0x3F)) + char(0x80 | ((cp >> 6) & 0x3F)) + char(0x80 | (cp & 0x3F)) ok
    return ""

func utf8Len text
    count = 0; textLen = len(text); i = 1
    while i <= textLen
        b = ascii(text[i])
        if b < 0x80 i++
        elseif (b & 0xE0) = 0xC0 i += 2
        elseif (b & 0xF0) = 0xE0 i += 3
        elseif (b & 0xF8) = 0xF0 i += 4
        else i++ ok
        count++
    end
    return count

func utf8Sub text, start, count
    codepoints = utf8Decode(text); cpLen = len(codepoints)
    if start < 1 start = 1 ok
    if start > cpLen return "" ok
    if count < 0 count = cpLen - start + 1 ok
    endPos = start + count - 1
    if endPos > cpLen endPos = cpLen ok
    sub = []
    for i = start to endPos sub + codepoints[i] next
    return utf8Encode(sub)

func utf8Reverse text
    codepoints = utf8Decode(text); cpLen = len(codepoints); reversed = []
    for i = cpLen to 1 step -1 reversed + codepoints[i] next
    return utf8Encode(reversed)

func utf8Code text, pos
    codepoints = utf8Decode(text)
    if pos >= 1 and pos <= len(codepoints) return codepoints[pos] ok
    return -1

func utf8Bytes cp
    if cp < 0x80 return 1 ok
    if cp < 0x800 return 2 ok
    if cp < 0x10000 return 3 ok
    if cp <= 0x10FFFF return 4 ok
    return 0

func utf8Valid text
    textLen = len(text); i = 1
    while i <= textLen
        b1 = ascii(text[i])
        if b1 < 0x80 i++
        elseif (b1 & 0xE0) = 0xC0
            if i + 1 > textLen return 0 ok
            if (ascii(text[i + 1]) & 0xC0) != 0x80 return 0 ok
            i += 2
        elseif (b1 & 0xF0) = 0xE0
            if i + 2 > textLen return 0 ok
            if (ascii(text[i + 1]) & 0xC0) != 0x80 or (ascii(text[i + 2]) & 0xC0) != 0x80 return 0 ok
            i += 3
        elseif (b1 & 0xF8) = 0xF0
            if i + 3 > textLen return 0 ok
            if (ascii(text[i + 1]) & 0xC0) != 0x80 or (ascii(text[i + 2]) & 0xC0) != 0x80 or (ascii(text[i + 3]) & 0xC0) != 0x80 return 0 ok
            i += 4
        else return 0 ok
    end
    return 1

func utf8IsArabic cp       return cp >= 0x0600 and cp <= 0x06FF
func utf8IsArabicLetter cp return (cp >= 0x0621 and cp <= 0x064A) or cp = 0x0640
func utf8IsArabicDiacritic cp return (cp >= 0x064B and cp <= 0x0652) or cp = 0x0670
func utf8IsLatin cp        return (cp >= 0x41 and cp <= 0x5A) or (cp >= 0x61 and cp <= 0x7A) or (cp >= 0xC0 and cp <= 0xFF) or (cp >= 0x0100 and cp <= 0x024F)
func utf8IsDigit cp        return cp >= 0x30 and cp <= 0x39
func utf8IsArabicDigit cp  return cp >= 0x0660 and cp <= 0x0669
func utf8IsSpace cp        return cp = 0x20 or cp = 0x09 or cp = 0x0A or cp = 0x0D or cp = 0xA0 or (cp >= 0x2000 and cp <= 0x200A)
func utf8IsRTL cp          return (cp >= 0x0590 and cp <= 0x05FF) or (cp >= 0x0600 and cp <= 0x06FF) or (cp >= 0xFB50 and cp <= 0xFDFF) or (cp >= 0xFE70 and cp <= 0xFEFF)

func arabicShapeCodes codepoints
    cpLen = len(codepoints); if cpLen = 0 return [] ok
    result = []; i = 1
    while i <= cpLen
        cp = codepoints[i]; handled = false
        if cp = 0x0644 and i < cpLen
            nextIdx = i + 1; skipDone = false
            while nextIdx <= cpLen and !skipDone
                if utf8IsArabicDiacritic(codepoints[nextIdx]) nextIdx++
                else skipDone = true ok
            end
            if nextIdx <= cpLen
                nextCP = codepoints[nextIdx]; lig = 0
                if nextCP = 0x0627 lig = 0xFEFB
                elseif nextCP = 0x0622 lig = 0xFEF5
                elseif nextCP = 0x0623 lig = 0xFEF7
                elseif nextCP = 0x0625 lig = 0xFEF9 ok
                if lig > 0
                    if _prevIsDualJoining(codepoints, i, cpLen) result + (lig + 1)
                    else result + lig ok
                    for di = i + 1 to nextIdx - 1 result + codepoints[di] next
                    i = nextIdx + 1; handled = true
                ok
            ok
        ok
        if !handled and !utf8IsArabicLetter(cp)
            result + cp; i++; handled = true
        ok
        if !handled
            entry = _shapeLookup(cp)
            if entry = NULL result + cp; i++; handled = true ok
        ok
        if !handled
            prevJ = _prevIsDualJoining(codepoints, i, cpLen)
            nextJ = false; ni = i + 1; skipDone = false
            while ni <= cpLen and !skipDone
                if utf8IsArabicDiacritic(codepoints[ni]) ni++
                else skipDone = true ok
            end
            if ni <= cpLen and utf8IsArabicLetter(codepoints[ni]) nextJ = true ok
            if prevJ and nextJ and entry[5] = 1
                if entry[4] > 0 result + entry[4] else result + entry[1] ok
            elseif prevJ
                if entry[2] > 0 result + entry[2] else result + entry[1] ok
            elseif nextJ and entry[5] = 1
                if entry[3] > 0 result + entry[3] else result + entry[1] ok
            else
                result + entry[1]
            ok
            i++
        ok
    end
    return result

func _prevIsDualJoining codepoints, i, cpLen
    pi = i - 1; skipDone = false
    while pi >= 1 and !skipDone
        if utf8IsArabicDiacritic(codepoints[pi]) pi--
        else skipDone = true ok
    end
    if pi >= 1
        prevCP = codepoints[pi]
        if utf8IsArabicLetter(prevCP)
            e = _shapeLookup(prevCP)
            if e != NULL and e[5] = 1 return true ok
        ok
    ok
    return false

func arabicShape text
    return utf8Encode(arabicShapeCodes(utf8Decode(text)))

func bidiReorderCodes codepoints
    cpLen = len(codepoints); if cpLen = 0 return [] ok
    types = list(cpLen)
    for i = 1 to cpLen
        cp = codepoints[i]
        if utf8IsArabicLetter(cp) or utf8IsArabicDiacritic(cp) or (cp >= 0xFE70 and cp <= 0xFEFF) or (cp >= 0xFB50 and cp <= 0xFDFF)
            types[i] = 1
        elseif utf8IsLatin(cp) or utf8IsDigit(cp)
            types[i] = 2
        else
            types[i] = 0
        ok
    next
    for i = 1 to cpLen
        if types[i] = 0
            prevType = 1; nextType = 1
            pi = i - 1; found = false
            while pi >= 1 and !found
                if types[pi] != 0 prevType = types[pi]; found = true ok
                pi--
            end
            ni = i + 1; found = false
            while ni <= cpLen and !found
                if types[ni] != 0 nextType = types[ni]; found = true ok
                ni++
            end
            if prevType = nextType types[i] = prevType else types[i] = 1 ok
        ok
    next
    runs = []; runStart = 1
    for i = 2 to cpLen
        if types[i] != types[runStart]
            run = []
            for j = runStart to i - 1 run + codepoints[j] next
            runs + [types[runStart], run]
            runStart = i
        ok
    next
    run = []
    for j = runStart to cpLen run + codepoints[j] next
    runs + [types[runStart], run]
    runsLen = len(runs); revRuns = list(runsLen)
    for i = 1 to runsLen revRuns[i] = runs[runsLen - i + 1] next
    result = []
    for i = 1 to runsLen
        rt = revRuns[i][1]; rc = revRuns[i][2]; rl = len(rc)
        if rt = 1
            for j = rl to 1 step -1 result + rc[j] next
        else
            for j = 1 to rl result + rc[j] next
        ok
    next
    return result

func bidiReorder text
    return utf8Encode(bidiReorderCodes(utf8Decode(text)))

func arabicProcessCodes codepoints
    return bidiReorderCodes(arabicShapeCodes(codepoints))

func arabicProcess text
    return utf8Encode(arabicProcessCodes(utf8Decode(text)))

func arabicShapeOnly text
    return utf8Encode(arabicShapeCodes(utf8Decode(text)))

func arabicShapeForGame text
    return arabicProcess(text)

func utf8ToHex text
    parts = []; textLen = len(text)
    for i = 1 to textLen
        b = ascii(text[i])
        parts + (_g_hexChars[((b >> 4) & 0x0F) + 1] + _g_hexChars[(b & 0x0F) + 1])
    next
    return _joinList(parts, " ")

func _joinList parts, sep
    result = ""; n = len(parts)
    for i = 1 to n
        if i > 1 result += sep ok
        result += parts[i]
    next
    return result
