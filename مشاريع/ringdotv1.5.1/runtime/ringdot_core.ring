load "utf8.ring"
load "arabic_text.ring"
load "raylib.ring"
load "font_manager.ring"
load "config.ring"
load "math3d.ring"
load "input.ring"
load "signal.ring"
load "movement.ring"
load "motion_nodes.ring"
load "node.ring"
load "resources.ring"
load "audio.ring"
load "particles.ring"
load "camera.ring"
load "state_machine.ring"
load "wave_manager.ring"
load "registry.ring"
load "hud.ring"
load "ui.ring"
load "save.ring"
load "shader.ring"
load "io.ring"
load "nodes2d.ring"
load "nodes3d.ring"
load "scene.ring"
load "engine.ring"

GlobalObj = new RingDotGlobal()

class RingDotGlobal
    systems = [] engine = NULL assets = NULL input = NULL
    signals = NULL resdb = NULL tree = NULL fonts = NULL
    audio = NULL particles = NULL camera = NULL
    waves = NULL registry = NULL save = NULL

    func init()
        input     = new Input()
        signals   = new SignalBus()
        assets    = new AssetManager()
        resdb     = new ResourceDatabase()
        tree      = new SceneTree()
        fonts     = new FontManager()
        audio     = new AudioManager()
        particles = new ParticleSystem(2000)
        save      = new SaveGame(null)
        systems = [
            "engine"    = NULL,
            "assets"    = assets,
            "input"     = input,
            "signals"   = signals,
            "resdb"     = resdb,
            "tree"      = tree,
            "fonts"     = fonts,
            "audio"     = audio,
            "particles" = particles,
            "save"      = save
        ]
    end

    func callvar(name)
        if systems[name] return systems[name] ok
        return NULL
    end

    func callmethod(name, params)
        switch name
            on "getTexture"  return assets.getTexture(params[1])
            on "getSound"    return assets.getSound(params[1])
            on "getModel"    return assets.getModel(params[1])
            on "getFont"    return  assets.getFont(params[1], params[2], params[3])
            on "loadFontForText" return fonts.loadForText(params[1], params[2], params[3], params[4])
            on "getResource" return resdb.getbyid(params[1])
            on "connect"     return signals.connect(params[1], params[2], params[3])
            on "emit"        return signals.emit(params[1], params[2])
            on "changeScene" return tree.changeScene(params[1])
            on "isKeyDown"   return input.isKeyDown(params[1])
            on "isKeyPressed" return input.isKeyPressed(params[1])
            on "mouseX"      return input.mouseX()
            on "mouseY"      return input.mouseY()
            on "shaped"      return prepareArabicForRaylib(params[1])
        off
        return NULL
    end

    func setEngine(app) engine = app; systems["engine"] = app end
end
