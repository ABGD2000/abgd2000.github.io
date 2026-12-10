load "../runtime/ringdot_core.ring"
t = 0.0
func main()
    app = new GameApp("RingDot — 3D Particles Demo", 1000, 650)
    app.mode3D = true
    GlobalObj.setEngine(app)

    scene = new Scene3D("World")

    cam = new Camera3D_("Cam")
    cam.setPosition(8, 8, 12)             # ← حرف P كبير
    cam.target = [0, 2, 0]
    scene.addChild(cam)
    app.setCamera(cam)
   # --- 1) Linear
   b1 = new CharacterBody3D("Linear")
   b1.setPosition(-9.0, 1.0, 0.0)
   b1.attachMotion(new AbsoluteTransform(-9.0, 1.0, 0.0))
    b1.motion.addMotion(new LinearMotion(1, 0.0, 0.0))
    scene.addChild(b1)
    
    grid = new MeshInstance3D("Grid")
    grid.mesh = "plane"
    grid.size = [20, 1, 20]
    grid.color = DARKGREEN
    scene.addChild(grid)

    cube = new MeshInstance3D("Cube")
    cube.mesh = "cube"
    cube.active=0
   cube.setPosition(0, 1, 0)             # ← حرف P كبير
  // cube.attachMotion(new AbsoluteTransform(-9.0, 1.0, 0.0))
//    cube.motion.addMotion(new LinearMotion(1.5, 0.0, 0.0))
    cube.color = RED
    scene.addChild(cube)
DrawCube(Vector3(0,0, 0), 1, 2, 3, BLACK)
    ps = GlobalObj.particles
    ps.spawnExplosion(Vector3(0, 1, 0), 60, GOLD)

    st = new DemoState
    st.init2(ps, cube, scene)             # ← 3 معاملات (scene)

    fsm = new StateMachine(STATE_PLAYING)
    fsm.register(STATE_PLAYING, st)
    app.setStateMachine(fsm)
    app.setScene(scene)
    app.run()
end

class DemoState
    ps = NULL; cube = NULL; ; scene = NULL

    func init2(p, c, s)
        ps = p; cube = c; scene = s
    end

    func onEnter() end

    func onUpdate(dt)
        t += dt
        see cube.Position
        ps.update(dt)
        //see t + nl
        //x = sin(t) * 3.0
        //y = 1 + sin(t * 2.0) * 0.5
        //z = cos(t) * 3.0
        
        //cube.setPosition(t, t, t)         # ← حرف P كبير — هذا هو المفتاح

        //if t > 2.0
        //   ps.spawnExplosion(Vector3(x, y, z), 40, SKYBLUE)
        //   t = 0.0
        //ok
    end

    func onDraw()
         t++
         cube.active=1
        cam = GlobalObj.engine.activeCamera
        cubePosition = Vector3(t/20, t/20, 0)
        BeginMode3D(cam.apply())
         //z = cos(t) * 3.0
         
         see :T  + " " + t + nl
         cube.attachMotion(new AbsoluteTransform(t, t, 0.0))
        cube.setPosition(t/10, t/10, 1) 
         //   scene.render()                 # ← نرسم المشهد هنا (Grid + Cube) all children
 
         cube.draw()
      //  size=cube.size
      //  position=cube.position
      //  c= BLACK
      //  see :position
      //  see position
      //  DrawCube(cubePosition, 1, 2, 3, c)
      //  DrawCubeWires(cubePosition, 2, 2, 2, MAROON)   
        //DrawGrid(10, 1)
            DrawGrid(20, 1.0)
           // ps.draw3D()
        EndMode3D()


        see cube.Position
        cube.active=0
        //ps.spawnExplosion(Vector3(t*50, t*50, 1) , 40, SKYBLUE)
        DrawText("3D Particles  — ESC to quit", 20+t*10, 20, 18, BLACK) //WHITE)
    end
end
