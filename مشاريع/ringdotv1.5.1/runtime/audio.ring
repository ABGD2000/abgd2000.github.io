class AudioManager
    sounds  = []
    musics  = []
    muted   = false
    masterVolume = 1.0

    func init
        return self
    end
    func loadSound(id, path)
        for s in sounds if s["id"] = id return s["handle"] ok next
        if not fexists(path)
            see "[Audio] missing sound: " + path + nl
            return NULL
        ok
        h = LoadSound(path)
        add(sounds, ["id"=id, "path"=path, "handle"=h])
        return h
    end
    func loadMusic(id, path)
        for m in musics if m["id"] = id return m["handle"] ok next
        if not fexists(path)
            see "[Audio] missing music: " + path + nl
            return NULL
        ok
        h = LoadMusicStream(path)
        add(musics, ["id"=id, "path"=path, "handle"=h])
        return h
    end
    func play(id)
        if muted return ok
        for s in sounds
            if s["id"] = id
                SetSoundVolume(s["handle"], masterVolume)
                PlaySound(s["handle"])
                return
            ok
        next
    end
    func playMusic(id)
        for m in musics
            if m["id"] = id
                SetMusicVolume(m["handle"], masterVolume)
                PlayMusicStream(m["handle"])
                return
            ok
        next
    end
    func setMute(v) muted = v end
    func toggleMute() muted = !muted end
    func setVolume(v) masterVolume = v end
    func unloadAll
        for s in sounds UnloadSound(s["handle"]) next
        for m in musics UnloadMusicStream(m["handle"]) next
        sounds = []; musics = []
    end
end
