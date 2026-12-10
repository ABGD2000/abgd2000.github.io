load "freeglut.ring"
load "opengl21lib.ring"

WIN_W = 800
WIN_H = 600

mode = "2d"

# =========================
# تشغيل البرنامج
# =========================

glutInit()
glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB | GLUT_DEPTH)
glutInitWindowSize(WIN_W, WIN_H)
glutCreateWindow("نظام  4.2 - تدريب")

glEnable(GL_DEPTH_TEST)

glutDisplayFunc("عرض")
glutKeyboardFunc("مدخل_لوحة_المفاتيح")
glutIdleFunc("تحديث")

glutMainLoop()


# =========================
# العرض
# =========================

func عرض

    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT)

    if mode = "2d"
        عرض_2D()
    else
        عرض_3D()
    ok

    glutSwapBuffers()


# =========================
# الرسم ثنائي الأبعاد
# =========================

func عرض_2D

    glMatrixMode(GL_PROJECTION)
    glLoadIdentity()

    glOrtho(0, WIN_W, WIN_H, 0, -1, 1)

    glMatrixMode(GL_MODELVIEW)
    glLoadIdentity()

    # مربع بسيط
    glColor3f(0.1, 0.6, 1.0)

    glBegin(GL_QUADS)
        glVertex2f(100, 100)
        glVertex2f(400, 100)
        glVertex2f(400, 300)
        glVertex2f(100, 300)
    glEnd()


# =========================
# الرسم ثلاثي الأبعاد
# =========================

func عرض_3D

    glMatrixMode(GL_PROJECTION)
    glLoadIdentity()

    gluPerspective(45.0, WIN_W / WIN_H, 1.0, 100.0)

    glMatrixMode(GL_MODELVIEW)
    glLoadIdentity()

    glTranslatef(0.0, 0.0, -6.0)

    glColor3f(0.2, 0.8, 0.3)

    # مكعب
    glBegin(GL_QUADS)

        # الأمام
        glVertex3f(-1, -1,  1)
        glVertex3f( 1, -1,  1)
        glVertex3f( 1,  1,  1)
        glVertex3f(-1,  1,  1)

        # الخلف
        glVertex3f(-1, -1, -1)
        glVertex3f(-1,  1, -1)
        glVertex3f( 1,  1, -1)
        glVertex3f( 1, -1, -1)

        # اليمين
        glVertex3f(1, -1, -1)
        glVertex3f(1,  1, -1)
        glVertex3f(1,  1,  1)
        glVertex3f(1, -1,  1)

        # اليسار
        glVertex3f(-1, -1, -1)
        glVertex3f(-1, -1,  1)
        glVertex3f(-1,  1,  1)
        glVertex3f(-1,  1, -1)

        # الأعلى
        glVertex3f(-1, 1, -1)
        glVertex3f(-1, 1,  1)
        glVertex3f( 1, 1,  1)
        glVertex3f( 1,1, -1)

        # الأسفل
        glVertex3f(-1, -1, -1)
        glVertex3f( 1, -1, -1)
        glVertex3f( 1, -1,  1)
        glVertex3f(-1, -1,  1)

    glEnd()


# =========================
# لوحة المفاتيح
# =========================

func مدخل_لوحة_المفاتيح 
  key="3"
    # اضغط 2 للرسم ثنائي الأبعاد 
    if key = "2"
        mode = "2d"
        glutPostRedisplay()
    ok

    # اضغط 3 للرسم ثلاثي الأبعاد
    if key = "3"
        mode = "3d"
        glutPostRedisplay()
    ok

    # ESC للخروج
    if ascii(key) = 27
        exit
    ok


# =========================
# التحديث
# =========================

func تحديث

    glutPostRedisplay()
