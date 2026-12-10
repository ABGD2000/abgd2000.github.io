class SignalBus
    slots = []
    func init
    func connect(sigName, node, method)
        add(slots, ["name"=sigName, "node"=node, "method"=method])
    end
    func disconnect(sigName, node)
        i = 1
        while i <= len(slots)
            s = slots[i]
            if s["name"] = sigName and s["node"] = node
                delete(slots, i)
            else i = i + 1 ok
        end
    end
    func emit(sigName, data)
        for s in slots
            if s["name"] = sigName
                s["node"].callmethod(s["method"], data)
            ok
        next
    end
end
