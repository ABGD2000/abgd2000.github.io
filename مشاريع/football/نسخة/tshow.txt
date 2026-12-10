load "freeglut.ring"
load "opengl21lib.ring"

WIN_W = 800
WIN_H = 600


# =========================
# تشغيل البرنامج
# =========================

glutInit()
glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB | GLUT_DEPTH)
glutInitWindowSize(WIN_W, WIN_H)
glutCreateWindow("ERP 4.2 - تدريب")

glEnable(GL_DEPTH_TEST)

glutDisplayFunc("عرض")
glutKeyboardFunc("مدخل_لوحة_المفاتيح")
glutIdleFunc("تحديث")

glutMainLoop()


# =========================
# العرض
# =========================

func عرض

    # تنظيف الشاشة أولا
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT)

    # إعداد 2D
    glMatrixMode(GL_PROJECTION)
    glLoadIdentity()
    glOrtho(0, WIN_W, WIN_H, 0, -1, 1)

    glMatrixMode(GL_MODELVIEW)
    glLoadIdentity()


    # =========================
    # الخلفية
    # =========================

    glColor3f(0.15, 0.15, 0.25)

    glBegin(GL_QUADS)
        glVertex2f(0, 0)
        glVertex2f(WIN_W, 0)
        glVertex2f(WIN_W, WIN_H)
        glVertex2f(0, WIN_H)
    glEnd()


    # =========================
    # النص العربي
    # =========================

    glColor3f(1.0, 1.0, 0.5)

    النص_العربي = "نظام ERP 4.2 - تدريب"

    عرض_نص_عربي(100, 100, النص_العربي)


    # =========================
    # النص الإنجليزي
    # =========================

    glColor3f(0.5, 1.0, 1.0)

    النص_الانجليزي = "ERP System 4.2 - Training"

    عرض_نص_انجليزي(100, 150, النص_الانجليزي)


    glutSwapBuffers()


# =========================
# النص الإنجليزي
# =========================

func عرض_نص_انجليزي x, y, النص

    glRasterPos2f(x, y)

    for i = 1 to len(النص)

        الحرف = substr(النص, i, 1)

        glutBitmapCharacter(
            GLUT_BITMAP_HELVETICA_18,
            ascii(الحرف)
        )

    next


# =========================
# النص العربي
# =========================

func عرض_نص_عربي x, y, النص

    glRasterPos2f(x, y)

    # ملاحظة:
    # glutBitmapCharacter لا يدعم Unicode العربي
    # مباشرة.
    #
    # لذلك هذا الجزء يعتمد على دعم Ring/GLUT
    # للترميز المستخدم.

    for i = 1 to len(النص)

        الحرف = substr(النص, i, 1)

        glutBitmapCharacter(
            GLUT_BITMAP_HELVETICA_18,
            ascii(الحرف)
        )

    next


# =========================
# لوحة المفاتيح
# =========================

func مدخل_لوحة_المفاتيح key

    # 2D
    if key = "2"
        glutPostRedisplay()
    ok

    # 3D
    if key = "3"
        glutPostRedisplay()
    ok

    # ESC
    if ascii(key) = 27
        exit
    ok


# =========================
# التحديث
# =========================

func تحديث

    glutPostRedisplay()
