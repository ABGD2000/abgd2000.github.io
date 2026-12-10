class Button
    x = 0; y = 0; w = 160; h = 44
    label = "Button"
    bg = NULL; hover = NULL; fg = NULL
    onClickFn = NULL

    func init(lbl, x0, y0, w0, h0)
        label = lbl; x = x0; y = y0
        if w0 w = w0 ok
        if h0 h = h0 ok
        bg    = RAYLibColor(40, 80, 140, 220)
        hover = RAYLibColor(70, 130, 200, 240)
        fg    = WHITE
        return self
    end
    func onClick(fn) onClickFn = fn end
    func update()
        mx = GetMouseX(); my = GetMouseY()
        hovered = (mx >= x and mx <= x + w and my >= y and my <= y + h)
        if hovered and IsMouseButtonPressed(MOUSE_LEFT_BUTTON)
            if onClickFn != NULL onClickFn() ok
        ok
        return hovered
    end
    func draw()
        mx = GetMouseX(); my = GetMouseY()
        hovered = (mx >= x and mx <= x + w and my >= y and my <= y + h)
        rec = Rectangle(x, y, w, h)
        col = bg
        if hovered col = hover ok
        DrawRectangleRounded(rec, 0.25, 4, col)
        tw = MeasureText(label, 18)
        DrawText(label, x + w/2 - tw/2, y + h/2 - 9, 18, fg)
    end
end

class TextField
    x = 0; y = 0; w = 300; h = 36
    text = ""; focused = false; placeholder = ""
    func init(x0, y0, w0)
        x = x0; y = y0
        if w0 w = w0 ok
        return self
    end
    func update()
        mx = GetMouseX(); my = GetMouseY()
        if IsMouseButtonPressed(MOUSE_LEFT_BUTTON)
            focused = (mx >= x and mx <= x + w and my >= y and my <= y + h)
        ok
        if focused
            c = GetCharPressed()
            while c > 0
                if c >= 32 and c < 127 text += char(c) ok
                c = GetCharPressed()
            end
            if IsKeyPressed(KEY_BACKSPACE) and len(text) > 0
                text = left(text, len(text) - 1)
            ok
        ok
    end
    func draw()
        rec = Rectangle(x, y, w, h)
        DrawRectangleRounded(rec, 0.15, 4, RAYLibColor(25, 35, 55, 230))
        col = RAYLibColor(60, 80, 110, 220)
        if focused col = RAYLibColor(120, 170, 255, 255) ok
        DrawRectangleRoundedLines(rec, 0.15, 4, 1.5, col)
        shown = text
        if len(shown) = 0 shown = placeholder ok
        DrawText(shown, x + 10, y + h/2 - 8, 16, RAYLibColor(210, 220, 240, 255))
    end
end
