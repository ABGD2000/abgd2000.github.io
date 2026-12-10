func _containsArabic text
    for cp in utf8Decode(text)
        if utf8IsArabicLetter(cp) or utf8IsArabic(cp) return true ok
    next
    return false

class Sprite2D from Node2D
    nodeType = "Sprite2D"
    texturePath = "" texture = NULL tint = NULL
    func init(n) name = n children = []; position = [0, 0]; scale = [1, 1] end
    func setTexture(path)
        texturePath = path
        texture = GlobalObj.callmethod("getTexture", [path])
    end
    func draw()
        if texture = NULL return ok
        gp = globalPosition()
        c = WHITE
        if tint != NULL c = tint ok
        DrawTexture(texture, gp[1], gp[2], c)
    end
end

class CharacterBody2D from Node2D
    nodeType = "CharacterBody2D"
    velocity = [0, 0] speed = 200 radius = 16 color = NULL
    func init(n)
        name = n children = []; position = [0, 0]; scale = [1, 1]; velocity = [0, 0]
    end
    func moveAndCollide(delta)
        position[1] = position[1] + velocity[1] * delta
        position[2] = position[2] + velocity[2] * delta
    end
    func update(delta)
    if motion != NULL
        motion.update(delta)
        position[1] = motion.transform.position[1]
        position[2] = motion.transform.position[2]
    else
        moveAndCollide(delta)
    ok
    end
    func draw()
        gp = globalPosition(); c = BLUE
        if color != NULL c = color ok
        DrawCircle(gp[1], gp[2], radius, c)
    end
end

class Camera2D_ from Node2D
    nodeType = "Camera2D_"
    target = NULL offset = [0, 0] zoom = 1
    func init(n) name = n children = []; position = [0, 0]; scale = [1, 1] end
    func update(d)
        if target = NULL return ok
        gp = target.globalPosition()
        position[1] = -gp[1] + 400 + offset[1]
        position[2] = -gp[2] + 300 + offset[2]
    end
end

class Label from Node2D
    nodeType    = "Label"
    text        = ""
    fontSize    = 20
    color       = NULL
    font        = NULL
    fontPath    = NULL
    isArabic    = false
    shapedText  = NULL
    spacing     = 2

    func init(n) name = n children = []; position = [0, 0]; scale = [1, 1] end
    func setText(t)
        text = t
        isArabic = _containsArabic(t)
        if isArabic shapedText = prepareArabicForRaylib(t)
        else shapedText = t ok
    end
  
    func setFont(path, size)
        fontPath = path
        fontSize = size

        font = GlobalObj.callmethod("getFont", [path, size, shapedText])
    
    end
    func ready()
        if font = NULL and GlobalObj.fonts != NULL
            fp = fontPath
            if fp = NULL fp = "default" ok
            font = GlobalObj.fonts.loadForText(name, fp, fontSize, shapedText)
        ok
    end
    func draw()
        if shapedText = NULL return ok
        gp = globalPosition()
        c = DARKGRAY
        if color != NULL c = color ok
        if font != NULL
            DrawTextEx(font, shapedText, Vector2(gp[1], gp[2]), fontSize, spacing, RAYLIBColor(c[1],c[2],c[3],c[4]))
        else
            DrawText(shapedText, gp[1], gp[2], fontSize,  RAYLIBColor(c[1],c[2],c[3],c[4]))
        ok
    end
end

class Area2D from Node2D
    nodeType = "Area2D"; radius = 20
    func init(n) name = n children = []; position = [0, 0]; scale = [1, 1] end
    func overlaps(other)
        a = globalPosition(); b = other.globalPosition()
        dx = a[1] - b[1]; dy = a[2] - b[2]
        return sqrt(dx*dx + dy*dy) < (radius + other.radius)
    end
    func draw()
        gp = globalPosition()
        DrawCircleLines(gp[1], gp[2], radius, GREEN)
    end
end
