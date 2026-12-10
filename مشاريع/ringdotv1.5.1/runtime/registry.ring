class EntityRegistry
    defs = []
    func init
        return self
    end
    func addDef(d)
        if type(d)="LIST"
        for pair in d
        if pair[1]= "id"
            see "[Registry] def have id" + nl
            add(defs, d)
            return
        ok
        next
        ok
    end
    func all() return defs end
    func count() return len(defs) end
    func byId(id)
        for d in defs
            if d["id"] = id return d ok
        next
        return NULL
    end
    func byIndex(i)
        if i >= 1 and i <= len(defs) return defs[i] ok
        return NULL
    end
    func filterBy(key, value)
        out = []
        for d in defs
            if isattribute(d, key) and d[key] = value out + d ok
        next
        return out
    end
end
