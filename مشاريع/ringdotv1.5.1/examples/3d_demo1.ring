load "runtime/ringdot_core.ring"

# ============================================================
#  RingDot — Merged Demo:  Movement + StateMachine
#  ------------------------------------------------------------
#  • Movement style  : CharacterBody3D + OrbitMotion (auto-update)
#  • StateMachine    : MergedState runs per-frame logic + drawing
#  • The two systems coexist — neither blocks the other.
# ============================================================

app = new GameApp("RingDot — Merged (Movement + FSM)", 1100, 700)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("World")

# --- Camera -------------------------------------------------
cam = new Camera3D_("Cam")
cam.setPosition(0.0, 10.0, 22.0)
cam.target = [0.0, 1.0, 0.0]
scene.addChild(cam)
app.setCamera(cam)

# --- Ground -------------------------------------------------
grid = new MeshInstance3D("Grid")
grid.mesh  = "plane"
grid.size  = [40, 1, 40]
grid.color = DARKGREEN
scene.addChild(grid)

# --- Cube driven by MOTION (movement style) -----------------
# CharacterBody3D + OrbitMotion → its own motion system moves
# it every frame. FSM does not fight this.
cube = new CharacterBody3D("Cube")
cube.attachMotion(new AbsoluteTransform(0.0, 1.0, 0.0))
cube.motion.addMotion(new OrbitMotion(0.0, 1.0, 0.0, 3.0))
scene.addChild(cube)

# --- Static marker at the orbit center ---------------------
mark = new MeshInstance3D("Marker")
mark.mesh  = "cube"
mark.size  = [0.4, 0.4, 0.4]
mark.color = GOLD
mark.setPosition(0.0, 1.0, 0.0)
scene.addChild(mark)

# --- Particles ----------------------------------------------
ps = GlobalObj.particles

# --- StateMachine (state machine style) ---------------------
st  = new MergedState
st.init2(ps, scene, cam, cube)
fsm = new StateMachine(STATE_PLAYING)
fsm.register(STATE_PLAYING, st)
app.setStateMachine(fsm)
app.setScene(scene)
app.run()

# ============================================================
class MergedState
    ps    = NULL
    scene = NULL
    cam   = NULL
    cube  = NULL
    t     = 0.0

    func init2(p, s, c, cu)
        ps = p ; scene = s ; cam = c ; cube = cu
    end

    func onEnter() end

    # Called once per frame by the state machine.
    func onUpdate(dt)
        t += dt

        # ---- (1) Movement style ------------------------------
        # Advance the CharacterBody3D's attached motion manually,
        # because an active StateMachine disables auto scene
        # updates. (Alternatives if your build differs:
        #   scene.update(dt)  or  cube.motion.update(dt) )
        cube.update(dt)

        # ---- (2) State machine style -------------------------
        ps.update(dt)
        ps.spawnExplosion(
            Vector3(cube.position[1], cube.position[2], cube.position[3]),
            4, SKYBLUE)

        # Smooth camera follow
        cam.setPosition(cube.position[1] * 0.6,
                        cube.position[2] + 10.0,
                        cube.position[3] + 22.0)
        cam.target = [cube.position[1], cube.position[2], cube.position[3]]
    end

    func onDraw()
        BeginMode3D(cam.apply())
            scene.render()
            DrawGrid(40, 1.0)
            ps.draw3D()
        EndMode3D()
        DrawText("Merged Demo — movement + FSM running together",
                 20, 20, 18, WHITE)
        DrawText("Cube follows OrbitMotion — FSM only reads its position",
                 20, 46, 16, LIGHTGRAY)
    end
end
