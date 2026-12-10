# v1.4.1 — demonstrate all motion types
load "../runtime/ringdot_core.ring"

app = new GameApp("RingDot — Motion Showcase", 1100, 700)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("World")
cam = new Camera3D_("Cam")
//cam.position = [0, 12, 25] 
cam.setPosition(0.0, 12.0, 25.0)
cam.target = [0.0, 1.0, 0.0]
scene.addChild(cam)
app.setCamera(cam)

# --- 1) Linear
b1 = new CharacterBody3D("Linear")
b1.setPosition(-9.0, 1.0, 0.0)
b1.attachMotion(new AbsoluteTransform(-9.0, 1.0, 0.0))
b1.motion.addMotion(new LinearMotion(1.5, 0.0, 0.0))
scene.addChild(b1)

# --- 2) Platformer
b2 = new CharacterBody3D("Platformer")
b2.setPosition(-6.0, 1.0, 0.0)
b2.attachMotion(new AbsoluteTransform(-6.0, 1.0, 0.0))
pm = new PlatformerMotion(-9.81, 5.0)
b2.motion.addMotion(pm)
scene.addChild(b2)

# --- 3) Orbit
b3 = new CharacterBody3D("Orbit")
b3.attachMotion(new AbsoluteTransform(0.0, 1.0, 0.0))
b3.motion.addMotion(new OrbitMotion(0.0, 1.0, 0.0, 3.0))
scene.addChild(b3)

# --- 4) Spring
b4 = new CharacterBody3D("Spring")
b4.setPosition(4.0, 3.0, 0.0)
b4.attachMotion(new AbsoluteTransform(4.0, 3.0, 0.0))
b4.motion.addMotion(new SpringMotion(4.0, 1.0, 0.0))
scene.addChild(b4)

# --- 5) Wave
b5 = new CharacterBody3D("Wave")
wm = new WaveMotion(6.0, 1.0, 0.0, 1.5, 1.5)
wm.axis = "y"
b5.attachMotion(new AbsoluteTransform(6.0, 1.0, 0.0))
b5.motion.addMotion(wm)
scene.addChild(b5)

# --- 6) Bezier
b6 = new CharacterBody3D("Bezier")
b6.attachMotion(new AbsoluteTransform(0.0, 1.0, 0.0))
bz = new BezierMotion(
    [-3.0, 1.0, -3.0],
    [3.0, 4.0, -3.0],
    [-3.0, 4.0, 3.0],
    [3.0, 1.0, 3.0], 3.0)
b6.motion.addMotion(bz)
scene.addChild(b6)

# --- 7) Seek (follows b1)
b7 = new CharacterBody3D("Seek")
b7.setPosition(0.0, 5.0, 5.0)
b7.attachMotion(new AbsoluteTransform(0.0, 5.0, 5.0))
b7.motion.addMotion(new SeekMotion(0.0, 1.0, 0.0))
scene.addChild(b7)

app.setScene(scene)
app.run()
