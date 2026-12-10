# ============================================================
#  advanced_space_shooter.ring — Movement-style shooter
# ============================================================
load "../runtime/ringdot_core.ring"

app = new GameApp("RingDot — Space Shooter", 1200, 720)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("Space")
cam = new Camera3D_("Cam")
cam.setPosition(0.0, 15.0, -20.0)
cam.target = [0.0, 0.0, 40.0]
scene.addChild(cam)
app.setCamera(cam)

grid = new MeshInstance3D("Grid")
grid.mesh  = "plane"
grid.size  = [200, 1, 400]
grid.color = RAYLibColor(10, 20, 40, 255)
scene.addChild(grid)

ps = GlobalObj.particles

player = new PlayerShip("Player")
player.setPhysicsPos(0.0, 2.0, 0.0)
scene.addChild(player)

# ── Shared game state ─────────────────────────────────────
G = new G
G.score    = 0
G.bullets  = []
G.enemies  = []

for i = 1 to 4
    ex = (i - 2.5) * 8.0
    ez = 30.0 + i * 6.0
    e  = new EnemyShip("Enemy" + i, ex, ez)
    e.setPhysicsPos(ex, 1.5, ez)
    scene.addChild(e)
    add(G.enemies, e)
next

spawnTimer = 0.0

st  = new GameState(player, scene, cam)
fsm = new StateMachine(STATE_PLAYING)
fsm.register(STATE_PLAYING, st)
app.setStateMachine(fsm)
app.setScene(scene)
app.run()

class G 
score bullets enemies
end
# ── Player ────────────────────────────────────────────────
class PlayerShip from MotionBody3D
    flight = NULL
    fireCd = 0.0
    health = 100
    func init(n)
        super.init(n)
        radius = 0.7
        color  = CYAN
        flight = new FlightMotion()
        flight.maxSpeed = 50.0
        flight.thrust   = 110.0
        flight.drag     = 0.8
        addMotion(flight)
    end
    func update(dt)
        inp = GlobalObj.callvar("input")
        t = 0.0
        if inp.isKeyDown(KEY_W) t =  1.0 ok
        if inp.isKeyDown(KEY_S) t = -0.4 ok
        flight.inputThrust = t
        yaw = 0.0
        if inp.isKeyDown(KEY_A) yaw = -1.0 ok
        if inp.isKeyDown(KEY_D) yaw =  1.0 ok
        flight.inputYaw = yaw
        pitch = 0.0
        if inp.isKeyDown(KEY_UP)   pitch =  1.0 ok
        if inp.isKeyDown(KEY_DOWN) pitch = -1.0 ok
        flight.inputPitch = pitch
        if fireCd > 0.0 fireCd -= dt ok
        super.update(dt)
    end
end

# ── Bullet ────────────────────────────────────────────────
class Bullet from MotionBody3D
    ttl = 2.5
    func init(n)
        super.init(n)
        radius = 0.18
        color  = YELLOW
    end
    func update(dt)
        super.update(dt)
        ttl -= dt
        if ttl <= 0.0 this.active = false ok
    end
end

# ── Enemy ─────────────────────────────────────────────────
class EnemyShip from MotionBody3D
    seek = NULL
    health = 30
    func init(n, tx, tz)
        super.init(n)
        radius = 0.85
        color  = RED
        seek = new SeekMotion(tx, 1.5, tz)
        seek.maxSpeed = 10.0
        seek.maxForce = 20.0
        addMotion(seek)
    end
end

class GameState
    player = NULL; scene = NULL; cam = NULL
    func init(p, s, c)
        player = p; scene = s; cam = c
    end
    func onEnter end
    func onUpdate(dt)
        inp = GlobalObj.callvar("input")
        player.update(dt)

        # Camera follow
        px = player.position[1]
        py = player.position[2]
        pz = player.position[3]
        cam.setPosition(px, py + 8.0, pz - 15.0)
        cam.target = [px, py, pz + 20.0]

        # Fire
        if inp.isKeyPressed(KEY_SPACE) and player.fireCd <= 0.0
            b = new Bullet("Bullet")
            yaw = player.rotation[3]
            b.setPhysicsPos(px, py, pz + 1.2)
            b.addMotion(new LinearMotion(
                sin(yaw) * 70.0, 0.0, cos(yaw) * 70.0))
            scene.addChild(b)
            add(G.bullets, b)
            player.fireCd = 0.18
        ok

        # Enemies
        for e in G.enemies e.update(dt) next

        # Bullets (backward iteration for safe removal)
        i = len(G.bullets)
        while i >= 1
            b = G.bullets[i]
            b.update(dt)
            removed = false
            if not b.active
                scene.removeChild(b)
                del(G.bullets, i)
                removed = true
            else
                j = len(G.enemies)
                while j >= 1
                    e = G.enemies[j]
                    dx = b.position[1] - e.position[1]
                    dy = b.position[2] - e.position[2]
                    dz = b.position[3] - e.position[3]
                    if sqrt(dx*dx + dy*dy + dz*dz) < 1.3
                        e.health -= 10
                        scene.removeChild(b)
                        del(G.bullets, i)
                        removed = true
                        if e.health <= 0
                            ps.spawnExplosion(
                                Vector3(e.position[1], e.position[2], e.position[3]),
                                35, ORANGE)
                            scene.removeChild(e)
                            del(G.enemies, j)
                            G.score += 100
                        ok
                        exit
                    ok
                    j--
                end
            ok
            i--
        end

        ps.update(dt)

        # Respawn
        spawnTimer += dt
        if spawnTimer > 2.5 and len(G.enemies) < 8
            spawnTimer = 0.0
            ex = GetRandomValue(-25, 25)
            ez = player.position[3] + 45.0
            e  = new EnemyShip("E", ex, ez)
            e.setPhysicsPos(ex, 1.5, ez)
            scene.addChild(e)
            add(G.enemies, e)
        ok
    end
    func onDraw
        cam2 = GlobalObj.engine.activeCamera
        BeginMode3D(cam2.apply())
       //     scene.render()
            DrawGrid(60, 2.0)
            ps.draw3D()
        EndMode3D()
       // DrawText("SPACE SHOOTER — v1.4.1", 20, 20, 28, CYAN)
       // DrawText("Score: " + G.score, 20, 55, 22, WHITE)
       // DrawText("HP:    " + player.health, 20, 85, 22, GREEN)
       // DrawText("WASD/Arrows: fly  |  Space: fire  |  ESC: quit",  20, 720 - 40, 16, LIGHTGRAY)
    end
end


