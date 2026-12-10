# ============================================================
#  movement.ring — Advanced absolute-space motion system
#  ADDITIVE: separate from v1's moveAndCollide — both coexist.
#  All coordinates are ABSOLUTE (world-space).
#  Uses fixed-step integration for determinism.
# ============================================================
MAX_SUBSTEPS = 10
# ── pure vector helpers (2D) ─────────────────────────────────
func vec2 x, y return [x, y] end
func vec2_add a, b return [a[1]+b[1], a[2]+b[2]] end
func vec2_sub a, b return [a[1]-b[1], a[2]-b[2]] end
func vec2_mul a, s return [a[1]*s, a[2]*s] end
func vec2_len a return sqrt(a[1]*a[1] + a[2]*a[2]) end
func vec2_dist a, b return sqrt((a[1]-b[1])*(a[1]-b[1]) + (a[2]-b[2])*(a[2]-b[2])) end
func vec2_norm a
    l = vec2_len(a)
    if l > 0.0001 return [a[1]/l, a[2]/l] ok
    return [0.0, 0.0]
end

# ── pure vector helpers (3D) ─────────────────────────────────
func vec3 x, y, z return [x, y, z] end
func vec3_add a, b return [a[1]+b[1], a[2]+b[2], a[3]+b[3]] end
func vec3_sub a, b return [a[1]-b[1], a[2]-b[2], a[3]-b[3]] end
func vec3_mul a, s return [a[1]*s, a[2]*s, a[3]*s] end
func vec3_len a return sqrt(a[1]*a[1] + a[2]*a[2] + a[3]*a[3]) end
func vec3_dist a, b
    return sqrt((a[1]-b[1])*(a[1]-b[1]) + (a[2]-b[2])*(a[2]-b[2]) + (a[3]-b[3])*(a[3]-b[3]))
end
func vec3_norm a
    l = vec3_len(a)
    if l > 0.0001 return [a[1]/l, a[2]/l, a[3]/l] ok
    return [0.0, 0.0, 0.0]
end
func vec3_clampLen a, maxLen
    l = vec3_len(a)
    if l > maxLen return [a[1]*maxLen/l, a[2]*maxLen/l, a[3]*maxLen/l] ok
    return a
end

# ============================================================
#  AbsoluteTransform — fixed-step deterministic integrator
#  Variable ordering: identity → config → state → internal
# ============================================================
class AbsoluteTransform
    # --- identity / configuration ---
    mass         = 1.0
    drag         = 0.0
    maxSpeed     = 100000.0
    fixedStep    = 0.0166667
    useFixedStep = true

    # --- runtime state ---
    position     = [0.0, 0.0, 0.0]
    velocity     = [0.0, 0.0, 0.0]
    acceleration = [0.0, 0.0, 0.0]
    rotation     = [0.0, 0.0, 0.0]
    angularVel   = [0.0, 0.0, 0.0]
    scale        = [1.0, 1.0, 1.0]

    # --- internal ---
    prevPos      = [0.0, 0.0, 0.0]
    accumulator  = 0.0

    func init x, y, z
        position = [x, y, z]
        prevPos  = [x, y, z]
        return self
    end

    func syncPrev
        prevPos[1] = position[1]
        prevPos[2] = position[2]
        prevPos[3] = position[3]
    end

    func applyForce fx, fy, fz
        if mass <= 0.0 return ok
        acceleration[1] += fx / mass
        acceleration[2] += fy / mass
        acceleration[3] += fz / mass
    end

    func applyImpulse ix, iy, iz
        if mass <= 0.0 return ok
        velocity[1] += ix / mass
        velocity[2] += iy / mass
        velocity[3] += iz / mass
    end

    func integrate dt
        velocity[1] += acceleration[1] * dt
        velocity[2] += acceleration[2] * dt
        velocity[3] += acceleration[3] * dt

        if drag > 0.0
            damp = exp(-drag * dt)
            velocity[1] *= damp
            velocity[2] *= damp
            velocity[3] *= damp
        ok

        sp = vec3_len(velocity)
        if sp > maxSpeed
            f = maxSpeed / sp
            velocity[1] *= f; velocity[2] *= f; velocity[3] *= f
        ok

        position[1] += velocity[1] * dt
        position[2] += velocity[2] * dt
        position[3] += velocity[3] * dt

        rotation[1] += angularVel[1] * dt
        rotation[2] += angularVel[2] * dt
        rotation[3] += angularVel[3] * dt

        acceleration[1] = 0.0
        acceleration[2] = 0.0
        acceleration[3] = 0.0
    end

    func update dt
        syncPrev()
        if useFixedStep
            accumulator += dt
            steps = 0
            while accumulator >= fixedStep and steps < MAX_SUBSTEPS
                integrate(fixedStep)
                accumulator -= fixedStep
                steps += 1
            end
        else
            integrate(dt)
        ok
    end

    func lerpedPos alpha
        return [
            prevPos[1] + (position[1] - prevPos[1]) * alpha,
            prevPos[2] + (position[2] - prevPos[2]) * alpha,
            prevPos[3] + (position[3] - prevPos[3]) * alpha
        ]
    end
end

# ============================================================
#  Motion base — all motions derive from this
# ============================================================
class Motion
    # --- identity ---
    name = "Motion"

    # --- configuration ---
    weight = 1.0
    active = true

    func init return self end
    func update transform, dt end
    func reset end
end

# ── 1. Linear ────────────────────────────────────────────────
class LinearMotion from Motion
    velocity = [0.0, 0.0, 0.0]
    func init vx, vy, vz
        name = "Linear"
        velocity = [vx, vy, vz]
        return self
    end
    func update transform, dt
        if not active return ok
        transform.velocity[1] = velocity[1] * weight
        transform.velocity[2] = velocity[2] * weight
        transform.velocity[3] = velocity[3] * weight
    end
end

# ── 2. Accelerated ───────────────────────────────────────────
class AcceleratedMotion from Motion
    accel = [0.0, 0.0, 0.0]
    maxSpeed = 1000.0
    func init ax, ay, az
        name = "Accelerated"
        accel = [ax, ay, az]
        return self
    end
    func update transform, dt
        if not active return ok
        transform.applyForce(accel[1]*weight, accel[2]*weight, accel[3]*weight)
        transform.maxSpeed = maxSpeed
    end
end

# ── 3. Platformer ────────────────────────────────────────────
class PlatformerMotion from Motion
    gravity = -980.0
    jumpForce = 450.0
    groundY = 0.0
    maxFall = 900.0
    onGround = true
    func init g, j
        name = "Platformer"
        gravity = g; jumpForce = j
        return self
    end
    func jump transform
        if onGround
            transform.velocity[2] = jumpForce
            onGround = false
        ok
    end
    func update transform, dt
        if not active return ok
        transform.applyForce(0.0, gravity * transform.mass, 0.0)
        if transform.velocity[2] < -maxFall transform.velocity[2] = -maxFall ok
    end
    func resolveGround transform
        if transform.position[2] <= groundY
            transform.position[2] = groundY
            if transform.velocity[2] < 0.0 transform.velocity[2] = 0.0 ok
            onGround = true
        else
            onGround = false
        ok
    end
end

# ── 4. TopDown ───────────────────────────────────────────────
class TopDownMotion from Motion
    speed = 200.0
    accel = 2000.0
    friction = 8.0
    inputX = 0.0
    inputY = 0.0
    use8Dir = true
    func init s, a
        name = "TopDown"
        speed = s; accel = a
        return self
    end
    func setInput ix, iy
        inputX = ix; inputY = iy
        if use8Dir
            l = sqrt(ix*ix + iy*iy)
            if l > 0.0001
                inputX = ix / l; inputY = iy / l
            ok
        ok
    end
    func update transform, dt
        if not active return ok
        dvx = inputX * speed * weight
        dvy = inputY * speed * weight
        vx = moveToward(transform.velocity[1], dvx, accel * dt)
        vy = moveToward(transform.velocity[2], dvy, accel * dt)
        if inputX = 0.0 and inputY = 0.0
            vx = moveToward(vx, 0.0, friction * speed * dt)
            vy = moveToward(vy, 0.0, friction * speed * dt)
        ok
        transform.velocity[1] = vx
        transform.velocity[2] = vy
    end
end

# ── 5. Flight (3D) ───────────────────────────────────────────
class FlightMotion from Motion
    thrust = 100.0
    turnSpeed = 90.0
    maxSpeed = 200.0
    drag = 0.5
    inputThrust = 0.0
    inputPitch = 0.0
    inputYaw = 0.0
    inputRoll = 0.0
    func init
        name = "Flight"
        return self
    end
    func update transform, dt
        if not active return ok
        transform.rotation[1] += inputPitch * turnSpeed * dt
        transform.rotation[2] += inputRoll * turnSpeed * dt
        transform.rotation[3] += inputYaw * turnSpeed * dt
        py = transform.rotation[1]; yy = transform.rotation[3]
        fx = -sin(yy) * cos(py)
        fy = sin(py)
        fz = cos(yy) * cos(py)
        transform.applyForce(fx * inputThrust * thrust * weight,
                             fy * inputThrust * thrust * weight,
                             fz * inputThrust * thrust * weight)
        transform.drag = drag
        transform.maxSpeed = maxSpeed
    end
end

# ── 6. Seek ──────────────────────────────────────────────────
class SeekMotion from Motion
    target = [0.0, 0.0, 0.0]
    maxSpeed = 200.0
    maxForce = 500.0
    func init tx, ty, tz
        name = "Seek"
        target = [tx, ty, tz]
        return self
    end
    func update transform, dt
        if not active return ok
        d = vec3_sub(target, transform.position)
        if vec3_len(d) < 0.0001 return ok
        desired = vec3_mul(vec3_norm(d), maxSpeed)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), maxForce)
        transform.applyForce(steer[1]*weight, steer[2]*weight, steer[3]*weight)
    end
end

# ── 7. Arrive ────────────────────────────────────────────────
class ArriveMotion from Motion
    target = [0.0, 0.0, 0.0]
    slowRadius = 50.0
    arriveRadius = 5.0
    maxSpeed = 200.0
    maxForce = 500.0
    func init tx, ty, tz
        name = "Arrive"
        target = [tx, ty, tz]
        return self
    end
    func update transform, dt
        if not active return ok
        d = vec3_sub(target, transform.position)
        dist = vec3_len(d)
        if dist < arriveRadius
            transform.velocity = [0.0, 0.0, 0.0]
            return
        ok
        speed = maxSpeed
        if dist < slowRadius speed = maxSpeed * (dist / slowRadius) ok
        desired = vec3_mul(vec3_norm(d), speed)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), maxForce)
        transform.applyForce(steer[1]*weight, steer[2]*weight, steer[3]*weight)
    end
end

# ── 8. Wander ────────────────────────────────────────────────
class WanderMotion from Motion
    wanderRadius = 50.0
    wanderDistance = 100.0
    wanderJitter = 30.0
    maxSpeed = 100.0
    maxForce = 300.0
    angle = 0.0
    func init
        name = "Wander"
        return self
    end
    func update transform, dt
        if not active return ok
        angle += (GetRandomValue(-1000, 1000) / 1000.0) * wanderJitter * dt
        dx = cos(angle) * wanderRadius
        dy = sin(angle) * wanderRadius
        v = vec3_norm(transform.velocity)
        if vec3_len(v) < 0.0001 v = [0.0, 0.0, 1.0] ok
        target = [
            transform.position[1] + v[1] * wanderDistance + dx,
            transform.position[2] + v[2] * wanderDistance + dy,
            transform.position[3] + v[3] * wanderDistance
        ]
        d = vec3_sub(target, transform.position)
        if vec3_len(d) < 0.0001 return ok
        desired = vec3_mul(vec3_norm(d), maxSpeed)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), maxForce)
        transform.applyForce(steer[1]*weight, steer[2]*weight, steer[3]*weight)
    end
end

# ── 9. Flee ──────────────────────────────────────────────────
class FleeMotion from Motion
    threat = [0.0, 0.0, 0.0]
    panicRadius = 200.0
    maxSpeed = 300.0
    maxForce = 800.0
    func init tx, ty, tz
        name = "Flee"
        threat = [tx, ty, tz]
        return self
    end
    func update transform, dt
        if not active return ok
        d = vec3_sub(transform.position, threat)
        dist = vec3_len(d)
        if dist > panicRadius
            transform.velocity[1] *= 0.9
            transform.velocity[2] *= 0.9
            transform.velocity[3] *= 0.9
            return
        ok
        if dist < 0.0001 return ok
        desired = vec3_mul(vec3_norm(d), maxSpeed)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), maxForce)
        transform.applyForce(steer[1]*weight, steer[2]*weight, steer[3]*weight)
    end
end

# ── 10. Orbit ────────────────────────────────────────────────
class OrbitMotion from Motion
    center = [0.0, 0.0, 0.0]
    radius = 100.0
    speed = 90.0
    angle = 0.0
    func init cx, cy, cz, r
        name = "Orbit"
        center = [cx, cy, cz]; radius = r
        return self
    end
    func update transform, dt
        if not active return ok
        angle += speed * dt * weight
        rad = angle * 0.0174532925
        transform.position = [
            center[1] + cos(rad) * radius,
            center[2] + sin(rad) * radius,
            center[3]
        ]
        transform.velocity = [0.0, 0.0, 0.0]
    end
end

# ── 11. Wave ─────────────────────────────────────────────────
class WaveMotion from Motion
    baseX = 0.0; baseY = 0.0; baseZ = 0.0
    amplitude = 50.0
    frequency = 2.0
    phase = 0.0
    axis = "x"
    func init ax, ay, az, amp, freq
        name = "Wave"
        baseX = ax; baseY = ay; baseZ = az
        amplitude = amp; frequency = freq
        return self
    end
    func update transform, dt
        if not active return ok
        phase += frequency * dt * 6.28318530 * weight
        offset = sin(phase) * amplitude
        if axis = "x"      transform.position = [baseX + offset, baseY, baseZ]
        elseif axis = "y"  transform.position = [baseX, baseY + offset, baseZ]
        else               transform.position = [baseX, baseY, baseZ + offset]
        ok
        transform.velocity = [0.0, 0.0, 0.0]
    end
end

# ── 12. Spring ───────────────────────────────────────────────
class SpringMotion from Motion
    target = [0.0, 0.0, 0.0]
    stiffness = 100.0
    damping = 10.0
    func init tx, ty, tz
        name = "Spring"
        target = [tx, ty, tz]
        return self
    end
    func update transform, dt
        if not active return ok
        dx = transform.position[1] - target[1]
        dy = transform.position[2] - target[2]
        dz = transform.position[3] - target[3]
        fx = -stiffness * dx * weight - damping * transform.velocity[1]
        fy = -stiffness * dy * weight - damping * transform.velocity[2]
        fz = -stiffness * dz * weight - damping * transform.velocity[3]
        transform.applyForce(fx, fy, fz)
    end
end

# ── 13. Path ─────────────────────────────────────────────────
class PathMotion from Motion
    waypoints = []
    currentIdx = 1
    speed = 100.0
    loops = true
    arriveRadius = 5.0
    func init wps
        name = "Path"
        waypoints = wps
        return self
    end
    func update transform, dt
        if not active return ok
        if len(waypoints) = 0 return ok
        if currentIdx > len(waypoints)
            if loops currentIdx = 1 else return ok
        ok
        target = waypoints[currentIdx]
        d = vec3_sub(target, transform.position)
        dist = vec3_len(d)
        if dist < arriveRadius
            currentIdx += 1
            return
        ok
        desired = vec3_mul(vec3_norm(d), speed * weight)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), 500.0)
        transform.applyForce(steer[1], steer[2], steer[3])
    end
end

# ── 14. Patrol ───────────────────────────────────────────────
class PatrolMotion from Motion
    pointA = [0.0, 0.0, 0.0]
    pointB = [100.0, 0.0, 0.0]
    speed = 100.0
    towardB = true
    arriveRadius = 5.0
    func init ax, ay, az, bx, by, bz
        name = "Patrol"
        pointA = [ax, ay, az]; pointB = [bx, by, bz]
        return self
    end
    func update transform, dt
        if not active return ok
        target = pointB
        if not towardB target = pointA ok
        d = vec3_sub(target, transform.position)
        dist = vec3_len(d)
        if dist < arriveRadius
            towardB = not towardB
            return
        ok
        if dist < 0.0001 return ok
        transform.velocity = vec3_mul(vec3_norm(d), speed * weight)
    end
end

# ── 15. Chase (predictive) ───────────────────────────────────
class ChaseMotion from Motion
    target = NULL
    maxSpeed = 200.0
    maxForce = 500.0
    lookAhead = 0.5
    func init t
        name = "Chase"
        target = t
        return self
    end
    func update transform, dt
        if not active return ok
        if target = NULL return ok
        predicted = [
            target.position[1] + target.velocity[1] * lookAhead,
            target.position[2] + target.velocity[2] * lookAhead,
            target.position[3] + target.velocity[3] * lookAhead
        ]
        d = vec3_sub(predicted, transform.position)
        if vec3_len(d) < 0.0001 return ok
        desired = vec3_mul(vec3_norm(d), maxSpeed)
        steer = vec3_sub(desired, transform.velocity)
        if vec3_len(steer) < 0.0001 return ok
        steer = vec3_mul(vec3_norm(steer), maxForce)
        transform.applyForce(steer[1]*weight, steer[2]*weight, steer[3]*weight)
    end
end

# ============================================================
#  ADVANCED MOTIONS (new in v1.4.1)
# ============================================================

# ── 16. Bezier (cubic) ───────────────────────────────────────
class BezierMotion from Motion
    p0 = [0.0, 0.0, 0.0]
    p1 = [0.0, 0.0, 0.0]
    p2 = [0.0, 0.0, 0.0]
    p3 = [0.0, 0.0, 0.0]
    duration = 2.0
    elapsed = 0.0
    loops = true
    func init a0, a1, a2, a3, dur
        name = "Bezier"
        p0 = a0; p1 = a1; p2 = a2; p3 = a3
        duration = dur
        return self
    end
    func _bezier t
        u = 1.0 - t
        bx = u*u*u*p0[1] + 3*u*u*t*p1[1] + 3*u*t*t*p2[1] + t*t*t*p3[1]
        by = u*u*u*p0[2] + 3*u*u*t*p1[2] + 3*u*t*t*p2[2] + t*t*t*p3[2]
        bz = u*u*u*p0[3] + 3*u*u*t*p1[3] + 3*u*t*t*p2[3] + t*t*t*p3[3]
        return [bx, by, bz]
    end
    func update transform, dt
        if not active return ok
        elapsed += dt * weight
        t = elapsed / duration
        if t >= 1.0
            if loops
                elapsed = 0.0
                t = 0.0
            else
                t = 1.0
                active = false
            ok
        ok
        old = transform.position
        pos = _bezier(t)
        transform.position = pos
        if dt > 0.0
            vx = (pos[1] - old[1]) / dt
            vy = (pos[2] - old[2]) / dt
            vz = (pos[3] - old[3]) / dt
            transform.velocity = [vx, vy, vz]
        ok
    end
end

# ── 17. Spline (Catmull-Rom) ─────────────────────────────────
class SplineMotion from Motion
    points = []
    currentSeg = 1
    t = 0.0
    speed = 1.0
    loops = true
    func init pts
        name = "Spline"
        points = pts
        return self
    end
    func _catmullRom p0, p1, p2, p3, t
        t2 = t*t
        t3 = t2*t
        return [
            0.5*((2*p1[1]) + (-p0[1]+p2[1])*t + (2*p0[1]-5*p1[1]+4*p2[1]-p3[1])*t2 + (-p0[1]+3*p1[1]-3*p2[1]+p3[1])*t3),
            0.5*((2*p1[2]) + (-p0[2]+p2[2])*t + (2*p0[2]-5*p1[2]+4*p2[2]-p3[2])*t2 + (-p0[2]+3*p1[2]-3*p2[2]+p3[2])*t3),
            0.5*((2*p1[3]) + (-p0[3]+p2[3])*t + (2*p0[3]-5*p1[3]+4*p2[3]-p3[3])*t2 + (-p0[3]+3*p1[3]-3*p2[3]+p3[3])*t3)
        ]
    end
    func update transform, dt
        if not active return ok
        n = len(points)
        if n < 4 return ok
        t += speed * dt * weight
        if t >= 1.0
            t = 0.0
            currentSeg += 1
            if currentSeg > n - 3
                if loops currentSeg = 1 else active = false; return ok
            ok
        ok
        i0 = currentSeg - 1; if i0 < 1 i0 = n ok
        i1 = currentSeg
        i2 = currentSeg + 1; if i2 > n i2 = 1 ok
        i3 = currentSeg + 2; if i3 > n i3 = 1 ok
        transform.position = _catmullRom(points[i0], points[i1], points[i2], points[i3], t)
    end
end

# ── 18. Flocking / Boids ─────────────────────────────────────
class FlockMotion from Motion
    neighbors = []
    neighborRadius = 100.0
    separationRadius = 30.0
    sepWeight = 1.5
    alignWeight = 1.0
    cohWeight = 1.0
    maxSpeed = 150.0
    maxForce = 400.0
    func init
        name = "Flock"
        return self
    end
    func setNeighbors ns neighbors = ns end
    func update transform, dt
        if not active return ok
        sep = [0.0, 0.0, 0.0]
        ali = [0.0, 0.0, 0.0]
        coh = [0.0, 0.0, 0.0]
        sepCount = 0; aliCount = 0; cohCount = 0

        for others in neighbors
            if others = NULL return ok
            if others.position[1] = transform.position[1] and
               others.position[2] = transform.position[2] and
               others.position[3] = transform.position[3] loops ok
            d = vec3_sub(transform.position, others.position)
            dist = vec3_len(d)
            if dist < neighborRadius and dist > 0.0001
                # separation
                if dist < separationRadius
                    sep = vec3_add(sep, vec3_mul(vec3_norm(d), 1.0 / dist))
                    sepCount += 1
                ok
                # alignment
                ali = vec3_add(ali, others.velocity)
                aliCount += 1
                # cohesion
                coh = vec3_add(coh, others.position)
                cohCount += 1
            ok
        next

        force = [0.0, 0.0, 0.0]
        if sepCount > 0
            sep = vec3_mul(vec3_norm(sep), maxSpeed)
            steer = vec3_sub(sep, transform.velocity)
            if vec3_len(steer) > 0.0001
                force = vec3_add(force, vec3_mul(vec3_norm(steer), sepWeight))
            ok
        ok
        if aliCount > 0
            avgV = vec3_mul(ali, 1.0 / aliCount)
            desired = vec3_mul(vec3_norm(avgV), maxSpeed)
            steer = vec3_sub(desired, transform.velocity)
            if vec3_len(steer) > 0.0001
                force = vec3_add(force, vec3_mul(vec3_norm(steer), alignWeight))
            ok
        ok
        if cohCount > 0
            center = vec3_mul(coh, 1.0 / cohCount)
            d = vec3_sub(center, transform.position)
            if vec3_len(d) > 0.0001
                desired = vec3_mul(vec3_norm(d), maxSpeed)
                steer = vec3_sub(desired, transform.velocity)
                if vec3_len(steer) > 0.0001
                    force = vec3_add(force, vec3_mul(vec3_norm(steer), cohWeight))
                ok
            ok
        ok

        force = vec3_mul(vec3_norm(force), maxForce)
        transform.applyForce(force[1]*weight, force[2]*weight, force[3]*weight)
    end
end

# ── 19. Steering (combined behaviors) ────────────────────────
class SteeringMotion from Motion
    behaviors = []
    maxForce = 500.0
    func init
        name = "Steering"
        return self
    end
    
    func addBehavior b add(behaviors, b) end
  //  func clearBehaviors behaviors = [] end
    func update transform, dt
        if not active return ok
        if len(behaviors) = 0 return ok
        total = [0.0, 0.0, 0.0]
        for b in behaviors
            if ismethod(b, "computeForce")
                f = b.computeForce(transform, dt)
                if f != NULL total = vec3_add(total, f) ok
            ok
        next
        total = vec3_clampLen(total, maxForce)
        transform.applyForce(total[1]*weight, total[2]*weight, total[3]*weight)
    end
end

# ============================================================
#  MovementController — stacks multiple motions on one transform
# ============================================================
class MovementController
    motions = []
    transform = NULL
    enabled = true
    func init t
        transform = t
        return self
    end
    func addMotion m
        add(motions, m)
        return self
    end
    func removeMotion name
        for i = 1 to len(motions)
            if motions[i].name = name del(motions, i); return ok
        next
    end
    func findMotion name
        for m in motions
            if m.name = name return m ok
        next
        return NULL
    end
    // func clearMotions motions = [] end
    func update dt
        if not enabled return ok
        if transform = NULL return ok
        for m in motions
            if m.active m.update(transform, dt) ok
        next
        transform.update(dt)
    end
end
