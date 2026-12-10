class Input
    func init
    func isKeyDown(k)   return IsKeyDown(k)   end
    func isKeyPressed(k) return IsKeyPressed(k) end
    func isKeyUp(k)     return IsKeyUp(k)     end
    func mouseX()       return GetMouseX()    end
    func mouseY()       return GetMouseY()    end
    func mouseDown(b)   return IsMouseButtonDown(b)    end
    func mousePressed(b) return IsMouseButtonPressed(b) end
    func gamepadAxis(g, a) return GetGamepadAxisMovement(g, a) end
end
