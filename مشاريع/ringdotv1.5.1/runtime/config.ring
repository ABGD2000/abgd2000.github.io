SCREEN_WIDTH  = 1024
SCREEN_HEIGHT = 650

STATE_STORY    = 0
STATE_HANGAR   = 1
STATE_PLAYING  = 2
STATE_PAUSED   = 3
STATE_GAMEOVER = 4
STATE_VICTORY  = 5
STATE_MENU     = STATE_HANGAR
SKYBLUE = 200
PI      = 3.141592653589793
DEG2RAD = PI / 180.0
RAD2DEG = 180.0 / PI
CYAN    = SKYBLUE

MATERIAL_MAP_DIFFUSE = 0
MAP_DIFFUSE          = 0

func getDistance3D v1, v2
    dx = v1.x - v2.x
    dy = v1.y - v2.y
    dz = v1.z - v2.z
    return sqrt(dx*dx + dy*dy + dz*dz)

func normalizeVector3 v
    lenSq = v.x*v.x + v.y*v.y + v.z*v.z
    if lenSq > 0.0001
        invL = 1.0 / sqrt(lenSq)
        return Vector3(v.x * invL, v.y * invL, v.z * invL)
    ok
    return Vector3(0.0, 0.0, -1.0)

func lerp a, b, t
    return a + (b - a) * t

func clampf v, lo, hi
    if v < lo return lo ok
    if v > hi return hi ok
    return v

func vec3Len v
    return sqrt(v.x*v.x + v.y*v.y + v.z*v.z)

func aabbOverlap aPos, aSize, bPos, bSize
    return (aPos[1] < bPos[1] + bSize[1]) and (aPos[1] + aSize[1] > bPos[1]) and
           (aPos[2] < bPos[2] + bSize[2]) and (aPos[2] + aSize[2] > bPos[2])

func spheresCollide p1, r1, p2, r2
    dx = p1[1] - p2[1]; dy = p1[2] - p2[2]; dz = p1[3] - p2[3]
    rr = r1 + r2
    return (dx*dx + dy*dy + dz*dz) <= (rr*rr)
