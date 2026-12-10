load "ringdot_core.ring"

class Player from CharacterBody2D
    func init(n)
        name = n children = []
        position = [400, 300] scale = [1, 1]
        velocity = [0, 0] speed = 250 color = BLUE
    end
    func update(delta)
        inp = GlobalObj.callvar("input")
        vx = 0; vy = 0
        if inp.isKeyDown(KEY_RIGHT) vx = vx + 1 ok
        if inp.isKeyDown(KEY_LEFT)  vx = vx - 1 ok
        if inp.isKeyDown(KEY_DOWN)  vy = vy + 1 ok
        if inp.isKeyDown(KEY_UP)    vy = vy - 1 ok
        velocity[1] = vx * speed
        velocity[2] = vy * speed
        moveAndCollide(delta)
    end
end

app = new GameApp("RingDot — 2D", 800, 600)
GlobalObj.setEngine(app)
scene = new Scene("Main")
scene.addChild(new Player())
app.setScene(scene)
app.run()
