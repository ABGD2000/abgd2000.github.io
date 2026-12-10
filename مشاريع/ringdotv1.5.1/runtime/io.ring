class TscnParser
    extResources = [] nodes = []
    func loadFile(path)
        if not fexists(path) return NULL ok
        f = fopen(path, "r"); current = NULL
        while not feof(f)
            line = trim(fgets(f))
            if len(line) = 0 loop ok
            if left(line, 1) = "#" loop ok
            if left(line, 1) = "["
                current = parseHeader(line)
                if current["kind"] = "node" add(nodes, current) ok
            else
                if current != NULL and current["kind"] = "node" parseProp(current, line) ok
            ok
        end
        fclose(f); return self
    end
    func parseHeader(line)
        inner = substr(line, 2, len(line)-2)
        parts = split(inner, " ")
        head = parts[1]
        if head = "ringdot_scene" return ["kind"="scene"] ok
        if head = "ext_resource"
            add(extResources, ["type"=extractAttr(inner, "type"), "path"=extractAttr(inner, "path"), "id"=extractAttr(inner, "id")])
            return ["kind"="ext_resource"]
        ok
        if head = "node"
            p = extractAttr(inner, "parent"); if p = "" p = "." ok
            return ["kind"="node", "name"=extractAttr(inner, "name"), "type"=extractAttr(inner, "type"), "parent"=p, "props"=[]]
        ok
        return ["kind"="unknown"]
    end
    func parseProp(node, line)
        eq = substr(line, "="); if eq = 0 return ok
        add(node["props"], [trim(left(line, eq - 1)), trim(substr(line, eq + 1, len(line)))])
    end
    func extractAttr(s, key)
        key2 = key + '="'
        i = substr(s, key2); if i = 0 return "" ok
        rest = substr(s, i + len(key2), len(s))
        j = substr(rest, '"'); if j = 0 return "" ok
        return left(rest, j - 1)
    end
end

class SceneFactory
    parser = NULL
    func init(p) parser = p end
    func build()
        roots = []; index = []
        for n in parser.nodes
            if n["parent"] = "."
                root = createNode(n["type"], n["name"])
                applyProps(root, n["props"])
                add(roots, root); index[n["name"]] = root
            ok
        next
        for n in parser.nodes
            if n["parent"] != "."
                parent = index[n["parent"]]
                if parent != NULL
                    child = createNode(n["type"], n["name"])
                    applyProps(child, n["props"])
                    parent.addChild(child); index[n["name"]] = child
                ok
            ok
        next
        if len(roots) = 1 return roots[1] ok
        s = new Scene("__root__")
        for r in roots s.addChild(r) next
        return s
    end
    func createNode(type, name)
        switch type
            on "Node2D"          return new Node2D(name)
            on "Node3D"          return new Node3D(name)
            on "Sprite2D"        return new Sprite2D(name)
            on "CharacterBody2D" return new CharacterBody2D(name)
            on "Camera2D"        return new Camera2D(name)
            on "Label"           return new Label(name)
            on "Area2D"          return new Area2D(name)
            on "MeshInstance3D"  return new MeshInstance3D(name)
            on "Camera3D"        return new Camera3D(name)
            on "CharacterBody3D" return new CharacterBody3D(name)
            on "Light3D"         return new Light3D(name)
            on "Model3D"         return new Model3D(name)
        off
        return new Node(name)
    end
    func applyProps(node, props)
        for p in props
            k = p[1]; v = p[2]
            if k = "position" node.position = parseVec(v) ok
            if k = "rotation" and isattribute(node, "rotation") node.rotation = parseVec(v) ok
            if k = "scale"    node.scale    = parseVec(v) ok
            if k = "speed"    node.speed    = number(v) ok
            if k = "text"     node.text     = stripQ(v) ok
        next
    end
    func parseVec(s)
        s = strip(s, "["); s = strip(s, "]")
        parts = split(s, ","); out = []
        for p in parts add(out, number(trim(p))) next
        return out
    end
    func stripQ(s)
        if left(s, 1) = '"' and right(s, 1) = '"' return substr(s, 2, len(s) - 2) ok
        return s
    end
end

func loadScene(path)
    p = new TscnParser(); p.loadFile(path)
    return new SceneFactory(p).build()
