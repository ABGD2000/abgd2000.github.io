load "libui.ring"

new uiWindow("Company Departments",600,500,1) {

    area = new uiArea()

    area.onDraw = func(area,p) {

        p.setColor(1,0,0,1)
        p.fillPie(200,200,150,0,72)

        p.setColor(0,0,1,1)
        p.fillPie(200,200,150,72,126)

        p.setColor(0,1,0,1)
        p.fillPie(200,200,150,198,90)

        p.setColor(1,0.5,0,1)
        p.fillPie(200,200,150,288,72)
    }

    show()
}

uiMain()
