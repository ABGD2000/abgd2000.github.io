class AssetManager
    textures = [] sounds = [] models = [] fonts = []
    func init
    func getTexture(path)
        for t in textures if t["path"] = path return t["handle"] ok next
        h = LoadTexture(path); add(textures, ["path"=path, "handle"=h]); return h
    end
    func getSound(path)
        for s in sounds if s["path"] = path return s["handle"] ok next
        h = LoadSound(path); add(sounds, ["path"=path, "handle"=h]); return h
    end
    func getModel(path)
        for m in models if m["path"] = path return m["handle"] ok next
        h = LoadModel(path); add(models, ["path"=path, "handle"=h]); return h
    end
    func getFont(path, size, sample)
        see "------"
        fm = GlobalObj.fonts
        see "------"
        if fm = NULL
            for f in fonts if f["path"] = path return f["handle"] ok next
            h = LoadFont(path);
            add(fonts, ["path"=path, "handle"=h]);
             return h
        ok
        return fm.loadForText(path, path, size, sample)
    end
    func unloadAll()
        for t in textures UnloadTexture(t["handle"]) next
        for s in sounds UnloadSound(s["handle"]) next
        for m in models UnloadModel(m["handle"]) next
        for f in fonts UnloadFont(f["handle"]) next
        textures = [] sounds = [] models = [] fonts = []
    end
end

class ResourceDatabase
    resources = []
    func init
    func loadFile(path)
        if not fexists(path) return false ok
        f = fopen(path, "r")
        while not feof(f) parseLine(fgets(f)) end
        fclose(f)
        return true
    end
    func parseLine(line)
        line = trim(line)
        if len(line) = 0 return ok
        if left(line, 1) = "#" return ok
        if left(line, 1) = "[" and right(line, 1) = "]"
            inner = substr(line, 2, len(line) - 2)
            parts = split(inner, " ")
            t = parts[1]
            id = extractAttr(inner, "id")
            p  = extractAttr(inner, "path")
            if id != "" and p != "" add(resources, ["type"=t, "id"=id, "path"=p]) ok
        ok
    end
    func extractAttr(s, key)
        key2 = key + '="'
        i = substr(s, key2); if i = 0 return "" ok
        rest = substr(s, i + len(key2), len(s))
        j = substr(rest, '"'); if j = 0 return "" ok
        return left(rest, j - 1)
    end
    func getbyid(id)
        for r in resources
            if r["id"] = id
                switch r["type"]
                    on "texture" return GlobalObj.callmethod("getTexture", [r["path"]])
                    on "sound"   return GlobalObj.callmethod("getSound",   [r["path"]])
                    on "model"   return GlobalObj.callmethod("getModel",   [r["path"]])
                off
                return r["path"]
            ok
        next
        return NULL
    end
end
