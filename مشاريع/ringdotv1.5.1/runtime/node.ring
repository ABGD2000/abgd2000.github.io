class Node from Camera3D
    # --- identity ---
    name = "Node"
    parent = NULL
    children = []
    nodeType = "Node"
    active = true

    # --- v1.4.1 addition: optional motion attachment ---
    motion = NULL

    func init n name = n; children = []; return self end
    func addChild c c.parent = this; add(children, c); return c end
    func removeChild c
        for i = 1 to len(children)
            if children[i] = c delete(children, i); c.parent = NULL; return true ok
        next
        return false
    end
    func getChild n
        for c in children if c.name = n return c ok next
        return NULL
    end
    func getNode path
        parts = split(path, "/"); cur = this
        for p in parts
            if p = "." loop ok
            if p = "" loop ok
            cur = cur.getChild(p)
            if cur = NULL return NULL ok
        next
        return cur
    end

    # --- v1.4.1 addition: motion helper (user opts in) ---
    func attachMotion transform
        motion = new MovementController(transform)
        return motion
    end
    
    func ready end
    func update d end
    func draw end
    func free end

    func process d
        if not active return ok
        update(d)
        for c in children c.process(d) next
    end
    func render
        if not active return ok
        draw()
        for c in children c.render() next
    end
    func cleanup
        for c in children c.cleanup() next
        free()
        children = []
    end
end


class Node2D from Node
    nodeType = "Node2D"
    position = [0.0, 0.0]
    rotation = 0.0
    scale = [1.0, 1.0]
    zIndex = 0

    func init n
        if n = NULL n = "Node2D" ok
        name = n; children = []
        position = [0.0, 0.0]; scale = [1.0, 1.0]
    end

    func setPosition x, y position= [x, y] end
    func translate dx, dy position[1] += dx; position[2] += dy end

    func update d
        # v1.4.1: only runs if user attached a motion
        if motion != NULL
            motion.update(d)
            position[1] = motion.transform.position[1]
            position[2] = motion.transform.position[2]
        ok
    end

    func globalPosition
        if parent = NULL return position ok
        if ismethod(parent, "globalPosition")

            p = parent.globalPosition()
            if len(p)=1
             p + 0 
            ok
            if len(position)=1
             position + 0 
            ok
            
            try
            
            return [p[1] + position[1], p[2] + position[2]]
            catch
            return position
            done 
        ok
        return position
    end
end

class Node3D from Node
    nodeType = "Node3D"
    position = [0.0, 0.0, 0.0]
    rotation = [0.0, 0.0, 0.0]
    scale = [1.0, 1.0, 1.0]

    func init n
        if n = NULL n = "Node3D" ok
        name = n; children = []
        position = [0.0, 0.0, 0.0]
        rotation = [0.0, 0.0, 0.0]
        scale = [1.0, 1.0, 1.0]
    end

    func setPosition x, y, z position = [x, y, z] end
    func translate dx, dy, dz
        position[1] += dx; position[2] += dy; position[3] += dz
    end

    func update d
        if motion != NULL
            motion.update(d)
            position = [
                motion.transform.position[1],
                motion.transform.position[2],
                motion.transform.position[3]
            ]
            rotation = [
                motion.transform.rotation[1],
                motion.transform.rotation[2],
                motion.transform.rotation[3]
            ]
        ok
    end

    func globalPosition
        if parent = NULL return position ok
        if len(position)=1
        position + 0 
        ok
        if len(position)=2
        position + 0 
        ok
        
        if ismethod(parent, "globalPosition")
            p = parent.globalPosition()
            return [p[1] + position[1], p[2] + position[2], p[3] + position[3]]
        ok
        return position
    end
end

