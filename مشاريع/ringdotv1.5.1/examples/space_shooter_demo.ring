load "../runtime/ringdot_core.ring"

# --- Registry (single source of truth) ---
ships = new EntityRegistry()
ships.addDef([:id=1, :name="COYOTE",       :scale=0.02,  :hp=120, :speed=52.0])
ships.addDef([:id=2, :name="FIGHTER-38",   :scale=2.6,   :hp=90,  :speed=65.0])
ships.addDef([:id=3, :name="FIGHTER-232",  :scale=0.26,  :hp=160, :speed=42.0])
ships.addDef([:id=4, :name="RAZOR-INT",    :scale=1.15,  :hp=100, :speed=58.0])
ships.addDef([:id=5, :name="ATTACK-CRU",   :scale=0.0085,:hp=140, :speed=46.0])
ships.addDef([:id=6, :name="TITAN-BOSS",   :scale=2.90,  :hp=600, :speed=28.0])

app = new GameApp("RingDot — Space Shooter Demo", 1000, 650)
app.mode3D = true
GlobalObj.setEngine(app)

scene = new Scene3D("World")
cam = new Camera3D_("Cam")
cam.setposition(0, 10, -20) cam.target = [0, 2, 30]
scene.addChild(cam)
app.setCamera(cam)

grid = new MeshInstance3D("Grid")
grid.mesh = "plane" grid.size = [80, 1, 200] grid.color = RAYLibColor(20, 30, 50, 255)
scene.addChild(grid)

ps = GlobalObj.particles

play = new MiniPlayer("Player")
scene.addChild(play)

# Minimal enemy list
enemies = []
for i = 1 to 5
    add(enemies, [Vector3(GetRandomValue(-40,40), 2, 60 + i*15), 30 + i*5, true])
next

t = 0.0

st = new PlayDemo
st.init2(play, enemies, ps, scene)
fsm = new StateMachine(STATE_PLAYING)
fsm.register(STATE_PLAYING, st)
app.setStateMachine(fsm)
app.setScene(scene)
app.run()
app.setScene(scene)
app.run()
# Minimal player based on registry ship 1
class MiniPlayer from Node3D
    vx=0.0 vy=0.0 vz=0.0 yaw=0.0 pitch=0.0 speed=40
    health=120 maxHealth=120
    func init(n)
        name=n children=[]
        position=[0, 2, 0]; rotation=[0,0,0]; scale=[1,1,1]
    end
    func update(dt)
        if IsKeyDown(KEY_A) or IsKeyDown(KEY_LEFT)  yaw -= 80*dt ok
        if IsKeyDown(KEY_D) or IsKeyDown(KEY_RIGHT) yaw += 80*dt ok
        if IsKeyDown(KEY_W) or IsKeyDown(KEY_UP)    pitch += 50*dt ok
        if IsKeyDown(KEY_S) or IsKeyDown(KEY_DOWN)  pitch -= 50*dt ok
        yr=yaw*DEG2RAD; pr=pitch*DEG2RAD
        fX=-sin(yr)*cos(pr); fY=sin(pr); fZ=cos(yr)*cos(pr)
        //setposition()
        position[1] += fX*speed*dt
        position[2] += fY*speed*dt
        position[3] += fZ*speed*dt
    end
end


class PlayDemo
     player = NULL;
     enemies = NULL; ps_ = NULL; waves = NULL; scene = NULL
    func init2(p, e, part, s)
        player = p; enemies = e; ps_ = part; scene = s
        waves = new WaveManager(10, 2.0)
    end
    func onEnter() end
    func onUpdate(dt)
        player.update(dt)
        cam = GlobalObj.engine.activeCamera
        cam.setposition(player.position[1], player.position[2] + 8, player.position[3] - 20)
        cam.target   = [player.position[1], player.position[2] + 1, player.position[3] + 30]
        if IsMouseButtonPressed(MOUSE_LEFT_BUTTON) or IsKeyPressed(KEY_SPACE)
            # spawn a bullet particle as visual feedback
            ps_.spawnSparks(Vector3(player.position[1], player.position[2], player.position[3] + 3), 6, CYAN)
        ok
        ps_.update(dt)
    end
    func onDraw()
        # draw enemies
        for e in enemies
            DrawSphere(e[1], 2.0, RED)
            DrawSphereWires(e[1], 2.4, 6, 6, MAROON)
        next
        # draw bullets
        ps.draw3D()
        DrawText("Space Shooter Demo — WASD/A/D + Space", 20, 20, 18, WHITE)
    end
end


