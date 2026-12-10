class SaveGame
    data = []
    path = "save.ringdot"
    func init(p)
        if p path = p ok
        return self
    end
    func set(key, value) data[key] = value end
    func getkey(key, defV)
        if isattribute(data, key) return data[key] ok
        return defV
    end
    func save()
        f = fopen(path, "w")
        fwrite(f, "# RingDot save" + nl)
        for k in keys(data)
            fwrite(f, k + "=" + string(data[k]) + nl)
        next
        fclose(f)
    end
    func loadfile()
        if not fexists(path) return false ok
        data = []
        f = fopen(path, "r")
        while not feof(f)
            line = trim(fgets(f))
            if len(line) = 0 loop ok
            if left(line, 1) = "#" loop ok
            eq = substr(line, "=")
            if eq = 0 loop ok
            k = trim(left(line, eq - 1))
            v = trim(substr(line, eq + 1, len(line)))
            data[k] = v
        end
        fclose(f)
        return true
    end
end
