load "../runtime/ringdot_core.ring"

t = 0.0

func main()
    app = new GameApp("RingDot — 3D Particles Demo (fixed)", 1000, 650)
    app.mode3D = true
    GlobalObj.setEngine(app)

    scene = new Scene3D("World")

    cam = new Camera3D_("Cam")
    cam.setPosition(8, 8, 12)
    cam.target = [0, 2, 0]
    scene.addChild(cam)
    app.setCamera(cam)

    grid = new MeshInstance3D("Grid")
    grid.mesh  = "plane"
    grid.size  = [20, 1, 20]
    grid.color = DARKGREEN
    scene.addChild(grid)

    # ---- Fix: use CharacterBody3D so the motion system drives it
    # Before:  MeshInstance3D + cube.setPosition(...) in both
    # onUpdate and onDraw  → the cube teleported every frame.
    # After:   OrbitMotion is the only source of motion.
    cube = new CharacterBody3D("Cube")
    cube.attachMotion(new AbsoluteTransform(0.0, 1.0, 0.0))
    cube.motion.addMotion(new OrbitMotion(0.0, 1.0, 0.0, 3.0))
    scene.addChild(cube)

    ps = GlobalObj.particles
    ps.spawnExplosion(Vector3(0, 1, 0), 60, GOLD)

    st = new DemoState
    st.init2(ps, cube, scene)

    fsm = new StateMachine(STATE_PLAYING)
    fsm.register(STATE_PLAYING, st)
    app.setStateMachine(fsm)
    app.setScene(scene)
    app.run()
end

class DemoState
    ps    = NULL
    cube  = NULL
    scene = NULL
    t     = 0.0

    func init2(p, c, s)
        ps = p ; cube = c ; scene = s
    end

    func onEnter() end

    func onUpdate(dt)
        t += dt
        cube.update(dt)          # ← movement system advances
        ps.update(dt)
        ps.spawnExplosion(
            Vector3(cube.position[1], cube.position[2], cube.position[3]),
            40, SKYBLUE)
    end

    func onDraw()
        cam = GlobalObj.engine.activeCamera
        BeginMode3D(cam.apply())
            scene.render()
            DrawGrid(20, 1.0)
            ps.draw3D()
        EndMode3D()
        DrawText("3D Particles Demo — cube driven by OrbitMotion",
                 20 +t*10, 20, 18, WHITE)
    end
end
