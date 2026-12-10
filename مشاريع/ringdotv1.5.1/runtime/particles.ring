class ParticleSystem
    parts = []
    maxParts = 2000

    func init poolSize
        if poolSize maxParts = poolSize ok
    end

    func spawnExplosion pos, count, baseColor
        for k = 1 to count
            vel = Vector3(
                GetRandomValue(-160, 160) / 10.0,
                GetRandomValue(-160, 160) / 10.0,
                GetRandomValue(-160, 160) / 10.0
            )
            life = GetRandomValue(25, 45) / 100.0
            size = GetRandomValue(30, 65) / 100.0
            add(parts, [Vector3(pos.x, pos.y, pos.z), vel, baseColor, size, life, life])
        next
        trim()
    end

    func spawnSparks pos, count, baseColor
        for k = 1 to count
            vel = Vector3(
                GetRandomValue(-110, 110) / 10.0,
                GetRandomValue(-110, 110) / 10.0,
                GetRandomValue(-110, 110) / 10.0
            )
            life = GetRandomValue(10, 18) / 100.0
            size = GetRandomValue(18, 32) / 100.0
            add(parts, [Vector3(pos.x, pos.y, pos.z), vel, baseColor, size, life, life])
        next
        trim()
    end

    func update dt
        for i = len(parts) to 1 step -1
            p = parts[i]
            p[1].x += p[2].x * dt
            p[1].y += p[2].y * dt
            p[1].z += p[2].z * dt
            p[5]   -= dt
            if p[5] <= 0 del(parts, i) ok
        next
    end

    func draw3D()
        for i = 1 to len(parts)
            p = parts[i]
            ratio = p[5] / p[6]
            if ratio > 1.0 ratio = 1.0 ok
            if ratio < 0.0 ratio = 0.0 ok
            DrawSphere(p[1], p[4] * ratio * 0.45, p[3])
        next
    end

    func draw2D()
        for i = 1 to len(parts)
            p = parts[i]
            ratio = p[5] / p[6]
            if ratio > 1.0 ratio = 1.0 ok
            if ratio < 0.0 ratio = 0.0 ok
            DrawCircle(p[1].x, p[1].y, p[4] * ratio * 0.5, p[3])
        next
    end

    func count() return len(parts) end
    func clear() parts = [] end
    func trim()
        while len(parts) > maxParts
            del(parts, 1)
        end
    end
end

class PowerupPool
    items = []
    func spawn x, y, z, pType
        add(items, [Vector3(x, y, z), pType, 0.0])
    end
    func update dt
        for i = len(items) to 1 step -1
            items[i][3] += dt
        next
    end
    func pickup(i)
        if i >= 1 and i <= len(items)
            t = items[i][2]
            del(items, i)
            return t
        ok
        return 0
    end
    func count() return len(items) end
end

func spawnRandomPowerup pool, x, y, z
    pool.spawn(x, y, z, GetRandomValue(1, 3))
end
