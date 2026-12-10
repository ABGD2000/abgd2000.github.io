class Scene from Node2D
    nodeType = "Scene" is3D = false
    func init(n) name = n children = []; position = [0, 0]; scale = [1, 1] end
end

class Scene3D from Node3D
    nodeType = "Scene3D" is3D = true
    func init(n)
        name = n children = []
        position = [0, 0, 0]; rotation = [0, 0, 0]; scale = [1, 1, 1]
    end
end

class SceneTree
    scenes = [] current = NULL nxt = NULL
    func init
    func register(name, scene) scenes[name] = scene end
    func changeScene(name) if scenes[name] nxt = scenes[name] ok end
    func setScene(s) current = s end
    func applyPending()
        if nxt != NULL
            if current != NULL current.cleanup() ok
            current = nxt nxt = NULL
            current.ready()
        ok
    end
end
