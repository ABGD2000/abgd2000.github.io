class PostFX
    shaderPath  = ""
    shader      = 0
    target      = NULL
    enabled     = false
    w = SCREEN_WIDTH
    h = SCREEN_HEIGHT
    func init(w0, h0, path)
        w = w0; h = h0; shaderPath = path
        target = LoadRenderTexture(w, h)
        if fexists(path)
            shader = LoadShader("", path)
            enabled = true
        ok
        return self
    end
    func toggle() enabled = !enabled end
    func has() return enabled end
    func beginCapture() BeginTextureMode(target) end
    func endCapture() EndTextureMode() end
    func draw()
        if enabled BeginShaderMode(shader) ok
        src = Rectangle(0, 0, target.texture.width, -target.texture.height)
        DrawTextureRec(target.texture, src, Vector2(0, 0), WHITE)
        if enabled EndShaderMode() ok
    end
    func cleanup()
        if shader != 0 UnloadShader(shader) ok
        if target != NULL UnloadRenderTexture(target) ok
    end
end
