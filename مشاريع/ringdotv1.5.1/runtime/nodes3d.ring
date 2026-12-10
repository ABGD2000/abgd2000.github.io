class MeshInstance3D from Node3D
    nodeType = "MeshInstance3D"
    mesh = "cube" size = [1, 1, 1] radius = 1 color = NULL wireframe = false
    func init(n)
        name = n children = []; position = [0,0,0]; rotation = [0,0,0]; scale = [1,1,1]
    end
    func draw()
       // gp = globalPosition();
       gp=position
         c = LIGHTGRAY
        if color != NULL c = color ok
        switch mesh
            on "cube"
            see "cube$"+nl
            see position see gp[1] + nl see  gp[2] +nl see gp[3] + nl
            see "color : " + nl see color see  nl
            see "cube#" + nl
                DrawCube(Vector3(gp[1]+position[1], gp[2]+position[2], gp[3]+position[3]), size[1], size[2], size[3], c)
                if wireframe DrawCubeWires(Vector3(gp[1]+position[1], gp[2]+position[2], gp[3]+position[3]), size[1], size[2], size[3], BLACK) ok
            on "sphere"
                DrawSphere(Vector3(gp[1], gp[2], gp[3]), radius, c)
                if wireframe DrawSphereWires(Vector3(gp[1], gp[2], gp[3]), radius, 8, 8, BLACK) ok
            on "cylinder"
                DrawCylinder(Vector3(gp[1], gp[2], gp[3]), radius, radius, size[2], 16, c)
            on "plane"
                DrawPlane(Vector3(gp[1], gp[2], gp[3]), Vector2(size[1], size[3]), c)
        off
    end
end

class Model3D from Node3D
    nodeType = "Model3D" modelPath = "" model = NULL
    func init(n)
        name = n children = []; position = [0,0,0]; rotation = [0,0,0]; scale = [1,1,1]
    end
    func loadModel(path)
        modelPath = path
        model = GlobalObj.callmethod("getModel", [path])
    end
    func draw()
        if model = NULL return ok
        gp = globalPosition()
        DrawModel(model, [gp[1], gp[2], gp[3]], scale[1], WHITE)
    end
end

class Camera3D_ from Node3D
    nodeType = "Camera3D_"
    target = [0, 0, 0] up = [0, 1, 0] fovy = 60 projection = 0
    func init(n)
        name = n children = []; position = [0, 10, 10]; rotation = [0,0,0]; scale = [1,1,1]
    end
    func apply()
        gp = globalPosition()
     return   Camera3D(
gp[1], gp[2], gp[3],
target[1], target[2], target[3],
up[1], up[2], up[3],
fovy,
projection)
        return [
            :position   = [gp[1], gp[2], gp[3]],
            :target     = target,
            :up         = up,
            :fovy       = fovy,
            :projection = projection
        ]
    end
end

class CharacterBody3D from Node3D
    nodeType = "CharacterBody3D"
    velocity = [0, 0, 0] speed = 5 radius = 0.5 color = NULL
    func init(n)
        name = n children = []
        position = [0,0,0]; rotation = [0,0,0]; scale = [1,1,1]; velocity = [0,0,0]
    end
    func moveAndCollide(d)
        position[1] = position[1] + velocity[1] * d
        position[2] = position[2] + velocity[2] * d
        position[3] = position[3] + velocity[3] * d
    end
    func update(d)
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
    else
        moveAndCollide(d)
    ok
end
    func draw()
        gp = globalPosition(); c = BLUE
        if color != NULL c = color ok
        DrawSphere(Vector3(gp[1], gp[2], gp[3]), radius, c)
    end
end

class Light3D from Node3D
    nodeType = "Light3D"
    lightType = "point" color = NULL intensity = 1.0 range = 10
    func init(n)
        name = n children = []; position = [0, 5, 0]; rotation = [0,0,0]; scale = [1,1,1]
    end
    func draw()
        gp = globalPosition()
        DrawSphereWires(Vector3(gp[1], gp[2], gp[3]), 0.2, 6, 6, YELLOW)
    end
end
