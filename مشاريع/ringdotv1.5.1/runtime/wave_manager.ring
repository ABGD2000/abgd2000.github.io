class WaveManager
    currentWave = 1
    maxWaves    = 10
    waveDelay   = 2.5
    timer       = 0.0
    waveActive  = false
    spawnFn     = NULL

    func init(max, delay)
        maxWaves = max; waveDelay = delay
        return self
    end
    func onSpawn(fn) spawnFn = fn end
    func startNextWave()
        waveActive = true
        timer = 0.0
        if spawnFn != NULL spawnFn(currentWave) ok
    end
    func update dt, enemiesRemaining
        if waveActive
            if enemiesRemaining = 0
                waveActive = false
                timer = 0.0
                currentWave++
            ok
        else
            timer += dt
            if timer >= waveDelay
                if currentWave <= maxWaves
                    startNextWave()
                ok
            ok
        end
    end
    func finished() return currentWave > maxWaves and not waveActive end
end
