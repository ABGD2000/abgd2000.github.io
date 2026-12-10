load "../runtime/ringdot_core.ring"
func main()
app = new GameApp("RingDot — Arabic Demo", 1000, 700)
GlobalObj.setEngine(app)
scene = new Scene("Main")
	
lines = [
    ["مرحبا بالعالم",               48, [255, 210, 90, 255],  [140, 30]],
    ["لغة البرمجة رينج",             34, [255, 255, 255, 255], [80, 140]],
    ["بسم الله الرحمن الرحيم",       36, [140, 220, 180, 255], [60, 220]],
    ["Ring لغة رائعة language",      32, [200, 180, 255, 255], [60, 300]],
    ["أهلا وسهلا بكم",               34, [255, 180, 140, 255], [100, 380]]
]

i = 0
	
for ln in lines
    lbl = new Label("L" + i)
    lbl.setText(ln[1])
    lbl.setFont("Cairo-Regular.ttf", ln[2])
    lbl.setPosition(ln[4][1],ln[4][2]) 
    lbl.color = ln[3]
    scene.addChild(lbl)
    i++
next

app.setScene(scene)
app.run()
