load "ringdot_core.ring"

app = new GameApp("RingDot — 3D", 900, 600)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("World3D")
cam = new Camera3D("Cam")
cam.position = [0, 8, 12] cam.target = [0, 0, 0]
scene.addChild(cam)
app.setCamera(cam)

g = new MeshInstance3D("Ground")
g.mesh = "plane" g.size = [20, 1, 20] g.color = DARKGREEN
scene.addChild(g)

cube = new MeshInstance3D("Cube")
cube.mesh = "cube" cube.position = [0, 1, 0] cube.color = RED
scene.addChild(cube)

app.setScene(scene)
app.run()
