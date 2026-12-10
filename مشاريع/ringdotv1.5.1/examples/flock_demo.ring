# v1.4.1 — Flocking (boids) demo
load "../runtime/ringdot_core.ring"

app = new GameApp("RingDot — Flock", 1000, 650)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("World")
cam = new Camera3D_("Cam")
cam.setPosition(0.0, 15.0, 20.0)
cam.target = [0.0, 3.0, 0.0]
scene.addChild(cam)
app.setCamera(cam)

# create 12 boids
boids = []
transforms = []
for i = 1 to 12
    b = new CharacterBody3D("B" + i)
    x = GetRandomValue(-30, 30) / 10.0
    y = GetRandomValue(10, 50) / 10.0
    z = GetRandomValue(-30, 30) / 10.0
    b.setPosition(x, y, z)
    t = new AbsoluteTransform(x, y, z)
    b.attachMotion(t)
    fm = new FlockMotion()
    b.motion.addMotion(fm)
    scene.addChild(b)
    add(boids, b)
    add(transforms, t)
next

# wire up neighbors
// for i = 1 to len(boids)
  //  fm = boids[i].motion.findMotion("Flock")
  //  ns = []
  //  for j = 1 to len(transforms)
  //      if i != j add(ns, transforms[j]) ok
  //  next
  //  fm.setNeighbors(ns)
//next

fms = []
for i = 1 to 12
    fm = new FlockMotion()
    b.motion.addMotion(fm)
    add(fms, fm)
next
for i = 1 to len(boids)
  //  fms[i].setNeighbors(...)
next
app.setScene(scene)
app.run()
