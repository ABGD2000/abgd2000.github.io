# ============================================================
#  motion_nodes.ring — Motion-aware nodes (v1.4.1-motion)
#  OPT-IN. Load AFTER ringdot_core.ring + movement.ring.
#
#  Does NOT modify v1's CharacterBody2D/3D — adds NEW classes:
#    MotionBody2D  — uses AbsoluteTransform + MovementController
#    MotionBody3D  — uses AbsoluteTransform + MovementController
#
#  v1 code (moveAndCollide etc.) is untouched.
# ============================================================

class MotionBody2D from Node2D
    nodeType = "MotionBody2D"
    radius   = 16
    color    = NULL
    body     = NULL    # AbsoluteTransform
    ctrl     = NULL    # MovementController

    func init n
        if n = NULL n = "MotionBody2D" ok
        name = n children = []
        position = [0.0, 0.0]; scale = [1.0, 1.0]
        body = new AbsoluteTransform(0.0, 0.0, 0.0)
        ctrl = new MovementController(body)
    end

    func setPhysicsPos x, y
        position[1] = x; position[2] = y
        body.position[1] = x; body.position[2] = y
    end

    func addMotion m ctrl.addMotion(m) end
    func removeMotion name ctrl.removeMotion(name) end
    func findMotion name return ctrl.findMotion(name) end

    func update d
        if ctrl != NULL
            ctrl.update(d)
            position[1] = body.position[1]
            position[2] = body.position[2]
        ok
    end

    func draw
        gp = globalPosition(); c = BLUE
        if color != NULL c = color ok
        DrawCircle(gp[1], gp[2], radius, c)
    end
end

class MotionBody3D from Node3D
    nodeType = "MotionBody3D"
    radius   = 0.5
    color    = NULL
    body     = NULL
    ctrl     = NULL

    func init n
        if n = NULL n = "MotionBody3D" ok
        name = n children = []
        position = [0.0, 0.0, 0.0]; scale = [1.0, 1.0, 1.0]
        body = new AbsoluteTransform(0.0, 0.0, 0.0)
        ctrl = new MovementController(body)
    end

    func setPhysicsPos x, y, z
        position = [x, y, z]
        body.position = [x, y, z]
    end

    func addMotion m ctrl.addMotion(m) end
    func removeMotion name ctrl.removeMotion(name) end
    func findMotion name return ctrl.findMotion(name) end

    func update d
        if ctrl != NULL
            ctrl.update(d)
            position = [
                body.position[1],
                body.position[2],
                body.position[3]
            ]
            rotation = [
                body.rotation[1],
                body.rotation[2],
                body.rotation[3]
            ]
        ok
    end

    func draw
        gp = globalPosition(); c = BLUE
        if color != NULL c = color ok
        DrawSphere(Vector3(gp[1], gp[2], gp[3]), radius, c)
    end
end
