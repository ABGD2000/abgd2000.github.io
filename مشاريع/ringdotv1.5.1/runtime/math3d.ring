class Basis3D
    fwd = [0.0, 0.0, 1.0]
    up  = [0.0, 1.0, 0.0]
    rgt = [1.0, 0.0, 0.0]

    func fromForward fx, fy, fz, ux, uy, uz
        fwd = [fx, fy, fz]
        rx = fy * uz - fz * uy
        ry = fz * ux - fx * uz
        rz = fx * uy - fy * ux
        l = sqrt(rx*rx + ry*ry + rz*rz)
        if l > 0.0001
            rgt = [rx/l, ry/l, rz/l]
        ok
        ux2 = rgt[2]*fz - rgt[3]*fy
        uy2 = rgt[3]*fx - rgt[1]*fz
        uz2 = rgt[1]*fy - rgt[2]*fx
        up = [ux2, uy2, uz2]
        return self
    end

    func toMatrix()
        return [
            rgt[1], up[1], fwd[1], 0.0,
            rgt[2], up[2], fwd[2], 0.0,
            rgt[3], up[3], fwd[3], 0.0,
            0.0,    0.0,   0.0,    1.0
        ]
    end
end

func smoothFollow current, target, dt, speed
    return current + (target - current) * speed * dt
end

func wrapAngle360 a
    while a >= 360.0 a -= 360.0 end
    while a < 0.0    a += 360.0 end
    return a
end

func angleDiff a, b
    d = b - a
    while d > 180.0  d -= 360.0 end
    while d < -180.0 d += 360.0 end
    return d
end
