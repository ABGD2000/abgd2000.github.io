class HUD
    font = NULL
    fontLoaded = false
    screenW = SCREEN_WIDTH
    screenH = SCREEN_HEIGHT

    func init(w, h)
        screenW = w; screenH = h
        return self
    end
    func loadFont(path)
        if fexists(path)
            font = LoadFont(path)
            fontLoaded = true
        ok
    end
    func drawTextStyled txt, x, y, size, col
        if fontLoaded
            DrawTextEx(font, txt, Vector2(x, y), size, 1.0, col)
        else
            DrawText(txt, x, y, size, col)
        ok
    end
    func drawTextWithin text, x, y, maxW, fontSize, color
        words = _splitWords(text)
        lineStr = ""; curY = y
        for w in words
            test = lineStr
            if len(test) > 0 test += " " ok
            test += w
            if MeasureText(test, fontSize) > maxW and len(lineStr) > 0
                DrawText(lineStr, x, curY, fontSize, color)
                curY += fontSize + 3
                lineStr = w
            else
                lineStr = test
            ok
        next
        if len(lineStr) > 0
            DrawText(lineStr, x, curY, fontSize, color)
            curY += fontSize + 4
        ok
        return curY
    end
    func _splitWords str
        words = []; w = ""
        for i = 1 to len(str)
            c = str[i]
            if c = " " or c = char(9) or c = char(10) or c = char(13)
                if len(w) > 0 add(words, w); w = "" ok
            else
                w += c
            ok
        next
        if len(w) > 0 add(words, w) ok
        return words
    end
    func panel(x, y, w, h, color)
        rec = Rectangle(x, y, w, h)
        DrawRectangleRounded(rec, 0.12, 6, color)
        DrawRectangleRoundedLines(rec, 0.12, 6, 1.5, RAYLibColor(90, 130, 180, 180))
    end
    func healthBar(x, y, w, h, cur, maxV)
        ratio = 0.0
        if maxV > 0 ratio = cur / maxV ok
        if ratio > 1.0 ratio = 1.0 ok
        if ratio < 0.0 ratio = 0.0 ok
        DrawRectangle(x, y, w, h, DARKGRAY)
        col = GREEN
        if ratio < 0.5 col = ORANGE ok
        if ratio < 0.25 col = RED ok
        DrawRectangle(x, y, w * ratio, h, col)
        DrawRectangleLines(x, y, w, h, WHITE)
    end
    func cleanup()
        if fontLoaded UnloadFont(font) ok
    end
end
