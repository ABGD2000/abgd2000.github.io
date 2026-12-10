class GameApp
    title = "RingDot Game" width = SCREEN_WIDTH height = SCREEN_HEIGHT fps = 60
    backgroundColor = NULL running = false tree = NULL
    mode3D = false activeCamera = NULL
    fsm = NULL
    postFx = NULL

    func init(n , w, h)
        title = n width = w height = h
        InitWindow(width, height, title)
        SetTargetFPS(fps)
        tree = GlobalObj.tree
    end
    func setTitle(t) title = t end
    func setSize(w, h) width = w; height = h end
    func setBackground(c) backgroundColor = c end
    func setScene(s) if tree tree.setScene(s) ok end
    func register(name, s) tree.register(name, s) end
    func setCamera(cam) activeCamera = cam end
    func setStateMachine(sm)
      see :setStateMachine + " " + "engine.ring" + nl
     fsm = sm
    end
    func setPostFX(fx) postFx = fx end

    func run()
        
        running = true
        GlobalObj.setEngine(this)
        if tree && tree.current != NULL tree.current.ready() ok
fisrtactiveCamera=1
        while running and not WindowShouldClose()
            delta = GetFrameTime()
            if delta > 0.05 delta = 0.05 ok
            if tree && tree.current != NULL
               tree.current.process(delta)
            ok
            if fsm != NULL
                see "fsm != NULL " + " " + "engine.ring" + nl
               fsm.update(delta)
               if tree && tree.current != NULL
                  tree.current.process(delta)
               ok
            elseif tree && tree.current != NULL
                see "tree.current" + " " + "engine.ring" + nl
                tree.current.process(delta)
            ok

            //if postFx != NULL and postFx.has() postFx.beginCapture() ok

            BeginDrawing()
            see "after BeginDrawing" +  nl 
                if backgroundColor = NULL ClearBackground(RAYWHITE)
                else ClearBackground(backgroundColor) ok

                if fsm != NULL
                   fsm.draw()
                ok
               if mode3D and activeCamera != NULL 
                  
                    see "activeCamera.apply()" + nl
                    BeginMode3D(activeCamera.apply())
                        
                        if tree.current != NULL tree.current.render() ok
                        DrawGrid(20, 1.0)
                    EndMode3D()
                ok
                see "tree.current.render() "  + "engine.ring" + nl
                  //  if tree && tree.current != NULL tree.current.render() ok
                see "DrawFPS "  + "engine.ring" + nl
                DrawFPS(10, height - 25)
             see " EndDrawing" +  nl 
            EndDrawing()
            see "postFx != NULL "  + "engine.ring" + nl
            if postFx != NULL and postFx.has()
               see "postFx != NULL" + "  " + "engine.ring" + nl
                postFx.endCapture()
                BeginDrawing()
                postFx.draw()
                EndDrawing()
            ok
            see "tree.applyPending() "  + "engine.ring" + nl
            if tree
            tree.applyPending()
            ok
        end
        if tree && tree.current != NULL tree.current.cleanup() ok
        if GlobalObj  GlobalObj.assets.unloadAll() ok
        fm = GlobalObj.fonts if fm != NULL fm.unloadAll() ok
        if postFx != NULL postFx.cleanup() ok
        CloseWindow()
    end
    func quit() running = false end
end
