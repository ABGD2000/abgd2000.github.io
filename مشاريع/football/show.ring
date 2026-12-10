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
     glMatrixMode(GL_PROJECTION)
        glLoadIdentity()
        gluOrtho2D(0, WIN_W, 0, WIN_H)
        glMatrixMode(GL_MODELVIEW)
        glLoadIdentity()
        glColor3f(0.15, 0.15, 0.25)
        glBegin(GL_QUADS)
            glVertex2f(0, 0)
            glVertex2f(WIN_W, 0)
            glVertex2f(WIN_W, WIN_H)
            glVertex2f(0, WIN_H)
        glEnd()
        glColor3f(1, 1, 0.5)
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT)

    glMatrixMode(GL_PROJECTION)
    glLoadIdentity()
    glOrtho(0, WIN_W, WIN_H, 0, -1, 1)

    glMatrixMode(GL_MODELVIEW)
    glLoadIdentity()

    # لون النص: أبيض
    glColor3f(1.0, 1.0, 1.0)

    # النص العربي
    النص = " نظام  4.2 - تدريب"

    # عرض النص
    عرض_نص_عربي(100, 100, النص)
    

    glutSwapBuffers()


func عرض_نص_عربي x,y,النص
    glRasterPos2f(س, ص)
    # تجربة عرض كل حرف
    for i = 1 to len(النص)

        الحرف = substr(النص, i, 1)

        # GLUT Bitmap يحتاج قيمة character
        glutBitmapCharacter(GLUT_BITMAP_HELVETICA_12, ascii(الحرف))

    next




# =========================

func مدخل_لوحة_المفاتيح 
  key="3"
   
    if key = "2"
       
        glutPostRedisplay()
    ok

 
    if key = "3"
        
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
