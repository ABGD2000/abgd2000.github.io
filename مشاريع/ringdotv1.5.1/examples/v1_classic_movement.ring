# v1.4.0 classic — unchanged behavior
load "../runtime/ringdot_core.ring"

class ClassicPlayer from CharacterBody2D
    func init n
        name = n; children = []
        position = [400.0, 300.0]; scale = [1.0, 1.0]
        velocity = [0.0, 0.0]; speed = 250.0; color = BLUE
    end
    func update delta
        inp = GlobalObj.callvar("input")
        vx = 0.0; vy = 0.0
        if inp.isKeyDown(KEY_RIGHT) vx += 1.0 ok
        if inp.isKeyDown(KEY_LEFT)  vx -= 1.0 ok
        if inp.isKeyDown(KEY_DOWN)  vy += 1.0 ok
        if inp.isKeyDown(KEY_UP)    vy -= 1.0 ok
        velocity[1] = vx * speed
        velocity[2] = vy * speed
        moveAndCollide(delta)
    end
end

app = new GameApp("v1 Classic", 800, 600)
GlobalObj.setEngine(app)
scene = new Scene("Main")
scene.addChild(new ClassicPlayer("Player"))
app.setScene(scene)
app.run()
