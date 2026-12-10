# ============================================================
# ERP Game - Multi-Environment (School, Factory, Store, ...)
# Ring + OpenGL Interactive Menu System
# Controls: Up/Down navigate, Enter select, Esc back
#           F1/F3 save, F2/F4 load
# ============================================================

load "opengl.ring"

# ================== الثوابت ==================
WIN_W = 1024
WIN_H = 768
MENU_ITEM_HEIGHT = 30

# ================== كلاس المنتج ==================
class Product
    id
    name
    category      # "raw", "finished", "service"
    price
    cost
    quantity
    minStock

    func init id, name, category, price, cost, qty, min
        this.id = id
        this.name = name
        this.category = category
        this.price = price
        this.cost = cost
        this.quantity = qty
        this.minStock = min
    ok
end

# ================== كلاس المستخدم ==================
class User
    id
    name
    role          # "admin", "manager", "employee", "customer"
    department
    active = true

    func init id, name, role, dept
        this.id = id
        this.name = name
        this.role = role
        this.department = dept
    ok
end

# ================== كلاس المخزون ==================
class Inventory
    products = []   # قائمة بـ Product

    func addProduct product
        add(this.products, product)
    ok

    func findProduct id
        for p in this.products
            if p.id = id return p ok
        next
        return nil
    ok

    func updateStock id, qtyChange
        p = this.findProduct(id)
        if p != nil
            p.quantity += qtyChange
            if p.quantity < 0 p.quantity = 0 ok
            return true
        ok
        return false
    ok

    func getLowStock
        low = []
        for p in this.products
            if p.quantity < p.minStock
                add(low, p)
            ok
        next
        return low
    ok
end

# ================== كلاس المعاملة (فاتورة) ==================
class Transaction
    id
    type          # "sale", "purchase"
    userId
    items = []    # قائمة [productId, quantity, unitPrice]
    total
    date
    status        # "pending", "completed", "cancelled"

    func init id, type, userId
        this.id = id
        this.type = type
        this.userId = userId
        this.date = time()
        this.status = "pending"
    ok

    func addItem productId, qty, price
        add(this.items, [productId, qty, price])
        this.total += qty * price
    ok

    func complete
        this.status = "completed"
    ok
end

# ================== كلاس الحضور ==================
class Attendance
    userId
    date
    checkIn
    checkOut
    status        # "present", "absent", "late"

    func init userId
        this.userId = userId
        this.date = time()
        this.status = "present"
    ok

    func setCheckOut
        this.checkOut = time()
    ok
end

# ================== كلاس المهمة ==================
class Task
    id
    title
    description
    assignedTo
    status        # "todo", "inprogress", "done"
    dueDate
    projectId

    func init id, title, desc, projectId
        this.id = id
        this.title = title
        this.description = desc
        this.projectId = projectId
        this.status = "todo"
    ok
end

# ================== كلاس المشروع ==================
class Project
    id
    name
    description
    startDate
    endDate
    tasks = []     # قائمة بـ Task
    status         # "planning", "active", "completed"

    func init id, name, desc
        this.id = id
        this.name = name
        this.description = desc
        this.status = "planning"
    ok

    func addTask task
        add(this.tasks, task)
    ok

    func getProgress
        if len(this.tasks) = 0 return 0 ok
        done = 0
        for t in this.tasks
            if t.status = "done" done += 1 ok
        next
        return floor(done / len(this.tasks) * 100)
    ok
end

# ================== كلاس البيئة (مدرسة، مصنع، ...) ==================
class Environment
    name
    description
    icon
    modules = []   # قائمة بالوحدات المتاحة (مثل "inventory", "pos", "projects", "attendance", "reports")

    func init name, desc, icon
        this.name = name
        this.description = desc
        this.icon = icon
        # الوحدات الافتراضية
        this.modules = ["Dashboard", "Inventory", "POS", "Projects", "Attendance", "Reports"]
    ok
end

# ================== كلاس اللعبة الرئيسي ==================
class ERPGame
    # النافذة
    winW = WIN_W
    winH = WIN_H

    # البيئات
    environments = []
    currentEnvIndex = 0

    # البيانات
    users = []
    inventory = Inventory()
    transactions = []
    projects = []
    attendances = []
    workflows = []   # سير العمل (قائمة خطوات)

    # المستخدم الحالي
    currentUser = nil

    # التنقل في القائمة
    menuStack = []          # قائمة القوائم المفتوحة
    currentMenu = []        # القائمة الحالية (عناوين)
    selectedIndex = 0

    # رسائل النظام
    message = ""
    messageTimer = 0

    # نظام الحفظ
    activeSlot = 1
    slotMessage = ""
    slotMessageTimer = 0

    func init
        random()
        this.initEnvironments()
        this.initDemoData()
        this.initMainMenu()
    ok

    func initEnvironments
        add(this.environments, Environment("School", "Manage students, classes, exams", "🏫"))
        add(this.environments, Environment("Factory", "Production lines, materials, machines", "🏭"))
        add(this.environments, Environment("Store", "Retail, sales, customers", "🏪"))
        add(this.environments, Environment("Stadium", "Events, tickets, teams", "🏟️"))
        add(this.environments, Environment("TV Channel", "Broadcasts, shows, crew", "📺"))
        add(this.environments, Environment("Theater", "Performances, actors, tickets", "🎭"))
        add(this.environments, Environment("Kitchen", "Recipes, ingredients, orders", "🍳"))
    ok

    func initDemoData
        # مستخدمين
        add(this.users, User(1, "Admin", "admin", "Management"))
        add(this.users, User(2, "Ahmed", "manager", "Sales"))
        add(this.users, User(3, "Sara", "employee", "Production"))

        # منتجات
        this.inventory.addProduct(Product(101, "Laptop", "finished", 800, 600, 10, 3))
        this.inventory.addProduct(Product(102, "Mouse", "finished", 20, 10, 50, 10))
        this.inventory.addProduct(Product(103, "Steel", "raw", 0, 5, 200, 50))
        this.inventory.addProduct(Product(104, "Flour", "raw", 0, 2, 100, 20))

        # مشروع
        p = Project(1, "New Website", "Develop company website")
        t1 = Task(1, "Design UI", "Create mockups", p.id)
        t2 = Task(2, "Backend", "Setup server", p.id)
        p.addTask(t1)
        p.addTask(t2)
        add(this.projects, p)

        # تعيين المستخدم الحالي
        this.currentUser = this.users[1]   # Admin
    ok

    func initMainMenu
        this.currentMenu = ["Environments", "Users", "Inventory", "POS", "Projects", "Attendance", "Reports", "Switch User", "Exit"]
        this.selectedIndex = 0
        this.menuStack = [["Main Menu", this.currentMenu]]
    ok

    # ================== دوال القوائم التفاعلية ==================
    func getCurrentMenuItems
        return this.currentMenu
    ok

    func selectCurrentItem
        item = this.currentMenu[this.selectedIndex]
        switch item
        case "Environments"
            this.showEnvironments()
        case "Users"
            this.showUsers()
        case "Inventory"
            this.showInventory()
        case "POS"
            this.showPOS()
        case "Projects"
            this.showProjects()
        case "Attendance"
            this.showAttendance()
        case "Reports"
            this.showReports()
        case "Switch User"
            this.switchUser()
        case "Exit"
            exit()
        else
            # يمكن أن تكون بيئة
            env = this.findEnvironment(item)
            if env != nil
                this.currentEnvIndex = this.getEnvironmentIndex(env)
                this.showEnvironmentModules(env)
            ok
        end
    ok

    func findEnvironment name
        for env in this.environments
            if env.name = name return env ok
        next
        return nil
    ok

    func getEnvironmentIndex env
        for i = 1 to len(this.environments)
            if this.environments[i] = env return i ok
        next
        return 1
    ok

    func showEnvironments
        items = []
        for env in this.environments
            add(items, env.icon + " " + env.name)
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Environments", this.currentMenu])
    ok

    func showEnvironmentModules env
        items = []
        for mod in env.modules
            add(items, mod)
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, [env.name, this.currentMenu])
    ok

    func showUsers
        items = []
        for u in this.users
            items += [u.name + " (" + u.role + ")"]
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Users", this.currentMenu])
    ok

    func showInventory
        items = []
        items += ["ID  Name          Qty  Price"]
        for p in this.inventory.products
            items += [sprintf("%3d %-12s %4d  %6.2f", p.id, p.name, p.quantity, p.price)]
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Inventory", this.currentMenu])
    ok

    func showPOS
        items = []
        items += ["=== POINT OF SALE ==="]
        items += ["1. New Sale"]
        items += ["2. View Transactions"]
        items += ["3. Low Stock Alert"]
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["POS", this.currentMenu])
    ok

    func showProjects
        items = []
        for p in this.projects
            items += [p.name + " (" + p.status + ") - " + p.getProgress() + "%"]
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Projects", this.currentMenu])
    ok

    func showAttendance
        items = []
        items += ["Today's Attendance:"]
        for u in this.users
            # البحث عن تسجيل حضور اليوم
            found = false
            for a in this.attendances
                if a.userId = u.id
                    items += [u.name + " - " + a.status]
                    found = true
                    exit
                ok
            next
            if not found
                items += [u.name + " - absent"]
            ok
        next
        items += ["[Check-in] [Check-out] [Back]"]
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Attendance", this.currentMenu])
    ok

    func showReports
        items = []
        items += ["=== REPORTS ==="]
        # إحصائيات بسيطة
        totalProducts = len(this.inventory.products)
        totalValue = 0
        for p in this.inventory.products
            totalValue += p.quantity * p.price
        next
        items += ["Total Products: " + totalProducts]
        items += ["Inventory Value: " + totalValue]
        items += ["Projects: " + len(this.projects)]
        items += ["Users: " + len(this.users)]
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Reports", this.currentMenu])
    ok

    func switchUser
        # قائمة بسيطة لاختيار مستخدم
        items = []
        for u in this.users
            add(items, u.name + " (" + u.role + ")")
        next
        add(items, "[Back]")
        this.currentMenu = items
        this.selectedIndex = 0
        push(this.menuStack, ["Switch User", this.currentMenu])
    ok

    # ================== الرسم ==================
    func drawText x, y, text
        glRasterPos2f(x, y)
        for i = 1 to len(text)
            glutBitmapCharacter(GLUT_BITMAP_HELVETICA_18, char(text[i]))
        next
    ok

    func display
        glClearColor(0.1, 0.15, 0.2, 1)
        glClear(GL_COLOR_BUFFER_BIT)

        # إعداد إسقاط 2D
        glMatrixMode(GL_PROJECTION)
        glLoadIdentity()
        gluOrtho2D(0, this.winW, 0, this.winH)
        glMatrixMode(GL_MODELVIEW)
        glLoadIdentity()

        # رسم الخلفية (عنوان البيئة)
        glColor3f(0.3, 0.6, 0.9)
        this.drawText(20, this.winH-40, "ERP Game - " + this.environments[this.currentEnvIndex].name)
        glColor3f(0.7, 0.7, 0.7)
        this.drawText(20, this.winH-70, this.environments[this.currentEnvIndex].description)

        # عرض مسار القوائم (breadcrumb)
        glColor3f(0.5, 0.5, 0.5)
        path = ""
        for i = 1 to len(this.menuStack)
            path += this.menuStack[i][1]
            if i < len(this.menuStack) path += " > "
        ok
        this.drawText(20, this.winH-100, path)

        # عرض القائمة الحالية
        yPos = this.winH - 160
        items = this.currentMenu
        for i = 1 to len(items)
            if i = this.selectedIndex + 1
                glColor3f(1, 1, 0)   # تحديد
            else
                glColor3f(0.9, 0.9, 0.9)
            ok
            this.drawText(40, yPos, items[i])
            yPos -= MENU_ITEM_HEIGHT
            if yPos < 40
                break
            ok
        next

        # عرض رسالة النظام
        if this.messageTimer > 0
            glColor3f(1, 1, 0)
            this.drawText(this.winW/2-100, this.winH/2, this.message)
            this.messageTimer -= 1
        ok

        # رسالة الحفظ
        if this.slotMessageTimer > 0
            glColor3f(0, 1, 0)
            this.drawText(this.winW/2-100, this.winH/2 - 40, this.slotMessage)
            this.slotMessageTimer -= 1
        ok

        # معلومات المستخدم
        glColor3f(0.6, 0.6, 0.6)
        this.drawText(20, 20, "User: " + this.currentUser.name + " (" + this.currentUser.role + ")")
        this.drawText(this.winW-200, 20, "Slot: " + this.activeSlot)

        glutSwapBuffers()
    ok

    # ================== الإدخال ==================
    func keyboard key, x, y
        if key = 27   # ESC
            # الرجوع للقائمة السابقة
            if len(this.menuStack) > 1
                pop(this.menuStack)
                this.currentMenu = this.menuStack[-1][2]
                this.selectedIndex = 0
            ok
        ok
        if key = 13   # Enter
            # تنفيذ الخيار المحدد
            this.selectCurrentItem()
        ok
        # مفاتيح الأسهم (باستخدام special)
        # سيتم التعامل معها في specialKey
    ok

    func specialKey key, x, y
        if key = GLUT_KEY_UP
            if this.selectedIndex > 0
                this.selectedIndex -= 1
            ok
        ok
        if key = GLUT_KEY_DOWN
            if this.selectedIndex < len(this.currentMenu) - 1
                this.selectedIndex += 1
            ok
        ok
        if key = GLUT_KEY_F1
            this.saveGame(1)
        ok
        if key = GLUT_KEY_F2
            this.loadGame(1)
        ok
        if key = GLUT_KEY_F3
            this.saveGame(2)
        ok
        if key = GLUT_KEY_F4
            this.loadGame(2)
        ok
    ok

    # ================== الحفظ والتحميل ==================
    func saveGame slot
        filename = "erp_save" + slot + ".dat"
        fp = fopen(filename, "w")
        if fp = NULL
            this.slotMessage = "Save failed"
            this.slotMessageTimer = 30
            return
        ok
        # حفظ البيانات الأساسية
        fwrite(fp, "env=" + this.currentEnvIndex + "\n")
        fwrite(fp, "user=" + this.currentUser.id + "\n")
        # حفظ المنتجات
        for p in this.inventory.products
            fwrite(fp, "prod=" + p.id + "," + p.name + "," + p.category + "," + p.price + "," + p.cost + "," + p.quantity + "," + p.minStock + "\n")
        next
        fclose(fp)
        this.slotMessage = "Saved to slot " + slot
        this.slotMessageTimer = 50
    ok

    func loadGame slot
        filename = "erp_save" + slot + ".dat"
        fp = fopen(filename, "r")
        if fp = NULL
            this.slotMessage = "No save"
            this.slotMessageTimer = 30
            return
        ok
        # قراءة البيانات
        line = freadline(fp)
        while line != NULL
            if substr(line,1,4) = "env="
                this.currentEnvIndex = number(substr(line,5))
            elif substr(line,1,5) = "user="
                uid = number(substr(line,6))
                for u in this.users
                    if u.id = uid
                        this.currentUser = u
                        exit
                    ok
                next
            elif substr(line,1,5) = "prod="
                parts = split(substr(line,6), ",")
                p = Product(number(parts[1]), parts[2], parts[3], number(parts[4]), number(parts[5]), number(parts[6]), number(parts[7]))
                this.inventory.addProduct(p)
            ok
            line = freadline(fp)
        ok
        fclose(fp)
        this.slotMessage = "Loaded slot " + slot
        this.slotMessageTimer = 50
    ok
end

# ================== الكائن العام ==================
game = ERPGame()

# ================== دوال GLUT ==================
func display
    game.display()
ok

func keyboard key, x, y
    game.keyboard(key, x, y)
ok

func specialKey key, x, y
    game.specialKey(key, x, y)
ok

func main
    glutInit()
    glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB)
    glutInitWindowSize(WIN_W, WIN_H)
    glutCreateWindow("ERP Game - Multi-Environment")

    glutDisplayFunc("display")
    glutKeyboardFunc("keyboard")
    glutSpecialFunc("specialKey")

    glutMainLoop()
ok