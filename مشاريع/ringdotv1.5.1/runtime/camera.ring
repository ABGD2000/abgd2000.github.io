class ChaseCamera
    cam        = NULL
    target     = NULL
    distance   = 25.0
    height     = 8.5
    lookAhead  = 42.0
    smooth     = 10.0
    fov        = 56.0
    targetFov  = 56.0
    shake      = 0.0

    func init(fov0)
        fov = fov0
        targetFov = fov0
        cam = Camera3D(0, 8.5, -25, 0, 1.8, 35, 0, 1, 0, fov0, CAMERA_PERSPECTIVE)
        return self
    end
    func attach(t) target = t end
    func setDistance(d) distance = d end
    func setFov(f) targetFov = f end
    func addShake(s) shake += s end
end

class OrbitCamera
    cam         = NULL
    target      = [0.0, 0.0, 0.0]
    desiredT    = [0.0, 0.0, 0.0]
    dist        = 30.0
    desiredDist = 30.0
    pitch       = 20.0
    desiredPitch = 20.0
    yaw         = 0.0
    desiredYaw  = 0.0
    lastX = 0; lastY = 0

    func init()
        cam = Camera3D(0, 20, 30, 0, 3.5, 0, 0, 1, 0, 48.0, CAMERA_PERSPECTIVE)
        lastX = GetMouseX(); lastY = GetMouseY()
        return self
    end
    func focusAt x, y, z
        desiredT = [x, y, z]
    end
end
