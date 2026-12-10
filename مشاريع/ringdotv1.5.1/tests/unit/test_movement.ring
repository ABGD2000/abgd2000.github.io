# Tests for movement.ring (loaded explicitly, AFTER ringdot_core)
load "../runtime/ringdot_core.ring"
load "../runtime/movement.ring"

passed = 0
failed = 0

func tEq actual, expected, msg
    if actual = expected passed++ else failed++; see "FAIL " + msg + " | got=" + string(actual) + " exp=" + string(expected) + nl ok
end

func tNear actual, expected, eps, msg
    if abs(actual - expected) <= eps passed++ else failed++; see "FAIL " + msg + " | got=" + string(actual) + " exp~=" + string(expected) + nl ok
end

# ── vec2 ──
tEq(vec2_add([1,2],[3,4]), [4,6], "vec2_add")
tNear(vec2_len([3,4]), 5.0, 0.001, "vec2_len 3-4-5")
n = vec2_norm([3,4])
tNear(n[1], 0.6, 0.001, "vec2_norm.x")
tNear(n[2], 0.8, 0.001, "vec2_norm.y")

# ── vec3 ──
tNear(vec3_len([1,2,2]), 3.0, 0.001, "vec3_len 1-2-2")
n3 = vec3_norm([3,0,4])
tNear(n3[1], 0.6, 0.001, "vec3_norm.x")
tNear(n3[3], 0.8, 0.001, "vec3_norm.z")

# ── AbsoluteTransform ──
tr = new AbsoluteTransform(10.0, 20.0, 30.0)
tEq(tr.position[1], 10.0, "tr.position.x")
tEq(tr.position[2], 20.0, "tr.position.y")
tEq(tr.position[3], 30.0, "tr.position.z")

tr2 = new AbsoluteTransform(0.0, 0.0, 0.0)
tr2.mass = 2.0
tr2.applyForce(10.0, 0.0, 0.0)
tNear(tr2.acceleration[1], 5.0, 0.001, "applyForce a=F/m")

tr3 = new AbsoluteTransform(0.0, 0.0, 0.0)
tr3.velocity = [10.0, 0.0, 0.0]
tr3.useFixedStep = false
tr3.integrate(1.0)
tNear(tr3.position[1], 10.0, 0.001, "integrate x+=10")

tr4 = new AbsoluteTransform(0.0, 0.0, 0.0)
tr4.acceleration = [10.0, 0.0, 0.0]
tr4.useFixedStep = false
tr4.integrate(1.0)
tNear(tr4.velocity[1], 10.0, 0.001, "integrate v=10")
tNear(tr4.position[1], 10.0, 0.001, "integrate x=10")
tNear(tr4.acceleration[1], 0.0, 0.001, "accel cleared")

tr5 = new AbsoluteTransform(0.0, 0.0, 0.0)
tr5.velocity = [100.0, 0.0, 0.0]
tr5.drag = 1.0
tr5.useFixedStep = false
tr5.integrate(1.0)
tNear(tr5.velocity[1] < 100.0, true, 0.001, "drag decays")

tr6 = new AbsoluteTransform(0.0, 0.0, 0.0)
tr6.velocity = [10000.0, 0.0, 0.0]
tr6.maxSpeed = 100.0
tr6.useFixedStep = false
tr6.integrate(0.001)
tNear(tr6.velocity[1], 100.0, 0.001, "maxSpeed clamps")

# ── LinearMotion ──
lm = new LinearMotion(10.0, 20.0, 0.0)
tr7 = new AbsoluteTransform(0.0, 0.0, 0.0)
lm.update(tr7, 0.016)
tNear(tr7.velocity[1], 10.0, 0.001, "Linear vx")
tNear(tr7.velocity[2], 20.0, 0.001, "Linear vy")

# ── PlatformerMotion ──
pm = new PlatformerMotion(-980.0, 450.0)
tr8 = new AbsoluteTransform(0.0, 0.0, 0.0)
pm.update(tr8, 0.016)
tNear(tr8.acceleration[2] < 0.0, true, 0.001, "Platformer gravity")

pm.onGround = true
pm.jump(tr8)
tEq(tr8.velocity[2], 450.0, "Platformer jump")

# ── TopDownMotion ──
tm = new TopDownMotion(200.0, 2000.0)
tm.setInput(1.0, 1.0)
tNear(tm.inputX, 0.7071, 0.001, "TopDown normalize.x")

# ── SeekMotion ──
sm = new SeekMotion(100.0, 0.0, 0.0)
tr9 = new AbsoluteTransform(0.0, 0.0, 0.0)
sm.update(tr9, 0.016)
tNear(tr9.acceleration[1] > 0.0, true, 0.001, "Seek +x")

# ── MovementController ──
ctrl = new MovementController(new AbsoluteTransform(0.0, 0.0, 0.0))
ctrl.addMotion(new LinearMotion(100.0, 0.0, 0.0))
ctrl.update(0.1)
tNear(ctrl.transform.velocity[1], 100.0, 0.001, "Ctrl sets velocity")
tNear(ctrl.findMotion("Linear") != NULL, true, 0.001, "Ctrl finds motion")
ctrl.removeMotion("Linear")
tNear(ctrl.findMotion("Linear") = NULL, true, 0.001, "Ctrl removes motion")

see nl
see "movement.ring: " + passed + " passed, " + failed + " failed" + nl
if failed = 0 see "MOVEMENT TESTS PASSED" + nl
else see "MOVEMENT TESTS FAILED" + nl ok
