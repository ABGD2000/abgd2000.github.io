class StateMachine
    current = 0
    prev    = -1
    states  = []

    func init(initial)
        see "StateMachine init" + nl
        current = initial
        return self
    end

    func register(stateId, handler)
     

        states[""+stateId] = handler
        see "StateMachine register" + nl
        see  states[""+stateId] 

    end

    func change(stateId)
        if ""+stateId = current return ok
        h = NULL
        h = states[""+current]
        if current >= 1 and current <= len(states) ok
        if h != NULL and ismethod(h, "onExit") h.onExit() ok
        prev = current
        current = stateId
        h2 = NULL
        h2 = states[""+current]
        if current >= 1 and current <= len(states)  ok
        if h2 != NULL and ismethod(h2, "onEnter") h2.onEnter() ok
    end

    func is(stateId) return current = ""+stateId end

    func update dt
        h = NULL
        h = states[""+current]
        if current >= 1 and current <= len(states)  ok
      
       // if h != NULL and ismethod(h, "onUpdate") h.onUpdate(dt) ok
    end

    func draw()
       see "draw()" + " " + "state_machine.ring" + nl
       see :current + " " + current + " state_machine.ring" + nl
        h = NULL
        h = states[""+current]
        see :h + " " 
        see h 
        see " state_machine.ring" + nl
        if current >= 1 and current <= len(states)  ok
        if h != NULL and ismethod(h, "onDraw") see "onDraw()" + " " + "state_machine.ring" + nl see h
         
         h.onDraw() 
         
         ok
         
    end
end
