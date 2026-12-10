# =====================================================================
# web_engine.ring - محرك رسومي متقدم لتوليد HTML/PixiJS (كامل الإمكانيات)
# إصدار مُصحَّح: يدعم القوالب أحادية السطر، ألوان صحيحة، ونظام تحريك مركزي
# =====================================================================

func لون_إلى_نص(لون)
    return "0x" + hex(لون)
end

func rgb(ر, غ, ب)
    return (ر*65536 + غ*256 + ب)
end

func writeFile(اسم, محتوى)
    fp = fopen(اسم, "w")
    if fp != NULL
        fwrite(fp, محتوى)
        fclose(fp)
        return true
    ok
    return false
end

# =============== الفئة الأساسية ===============

class كائن_رسومي

    func init(معرف)
        this.معرف = معرف
    end

    func ضبط_الموقع(س, ص)
        this.س = س
        this.ص = ص
    end

    func ضبط_الدوران(زاوية)
        this.دوران = زاوية
    end

    func ضبط_المقياس(س, ص)
        this.مقياس_س = س
        this.مقياس_ص = ص
    end

    func ضبط_الشفافية(شفافية)
        this.شفافية = شفافية
    end

    func ضبط_الطبقة(طبقة)
        this.طبقة = طبقة
    end

    func تفعيل_التفاعل(حالة)
        this.تفاعلي = حالة
    end

    func إضافة_ابن(ابن)
        this.أبناء + ابن
    end

    func جلب_المعرف()
        return this.معرف
    end

    func توليد_جافاسكريبت(متغير_الأب)
        return ""
    end

    func توليد_المعرفات()
        return "objectsById['" + this.معرف + "'] = obj_" + this.معرف + ";"
    end

    func توليد_التفاعل()
        if this.تفاعلي
            return "obj_" + this.معرف + ".interactive = true;"
        ok
        return ""
    end

    # دالة مساعدة لتوليد الخصائص المشتركة لكل الكائنات
    func توليد_الخصائص(متغير)
        c = ""
        c += متغير + ".position.set(" + string(this.س) + ", " + string(this.ص) + ");"
        c += متغير + ".rotation = " + string(this.دوران * 3.141592653589793 / 180) + ";"
        c += متغير + ".scale.set(" + string(this.مقياس_س) + ", " + string(this.مقياس_ص) + ");"
        c += متغير + ".alpha = " + string(this.شفافية) + ";"
        c += متغير + ".zIndex = " + string(this.طبقة) + ";"
        c += متغير + ".id = '" + this.معرف + "';"
        return c
    end

    private
        معرف = ""
        س = 0
        ص = 0
        دوران = 0
        مقياس_س = 1
        مقياس_ص = 1
        شفافية = 1
        طبقة = 0
        أبناء = []
        معلمات_خاصة = []
        تفاعلي = false
end

# =============== مستطيل ===============

class مستطيل from كائن_رسومي

    func init(معرف, عرض, ارتفاع, لون)
        super.init(معرف)
        this.معلمات_خاصة = [عرض, ارتفاع, لون]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        عرض = this.معلمات_خاصة[1]
        ارتفاع = this.معلمات_خاصة[2]
        لون = this.معلمات_خاصة[3]
        متغير = "obj_" + this.معرف
        code = "// مستطيل: " + this.معرف + "" + nl
        code += "const " + متغير + " = new PIXI.Graphics();"
        code += متغير + ".beginFill(" + لون_إلى_نص(لون) + ");"
        code += متغير + ".drawRect(" + string((0-عرض)/2) + ", " + string((0-ارتفاع)/2) + ", " + string(عرض) + ", " + string(ارتفاع) + ");"
        code += متغير + ".endFill();"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== دائرة ===============

class دائرة from كائن_رسومي

    func init(معرف, نصف_القطر, لون)
        super.init(معرف)
        this.معلمات_خاصة = [نصف_القطر, لون]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        نصف_قطر = this.معلمات_خاصة[1]
        لون = this.معلمات_خاصة[2]
        متغير = "obj_" + this.معرف
        code = "// دائرة: " + this.معرف + "" + nl
        code += "const " + متغير + " = new PIXI.Graphics();"
        code += متغير + ".beginFill(" + لون_إلى_نص(لون) + ");"
        code += متغير + ".drawCircle(0, 0, " + string(نصف_قطر) + ");"
        code += متغير + ".endFill();"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== نص ===============

class نص from كائن_رسومي

    func init(معرف, محتوى, حجم_الخط, لون)
        super.init(معرف)
        this.معلمات_خاصة = [محتوى, حجم_الخط, لون]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        محتوى = this.معلمات_خاصة[1]
        حجم_الخط = this.معلمات_خاصة[2]
        لون = this.معلمات_خاصة[3]
        متغير = "obj_" + this.معرف
        code = "// نص: " + this.معرف + "" + nl
        code += "const style_" + this.معرف + " = new PIXI.TextStyle({"
        code += "    fontFamily: 'Arial',"
        code += "    fontSize: " + string(حجم_الخط) + ","
        code += "    fill: " + لون_إلى_نص(لون) + ""
        code += "});"
        code += "const " + متغير + " = new PIXI.Text('" + محتوى + "', style_" + this.معرف + ");"
        code += متغير + ".anchor.set(0.5, 0.5);"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== صورة ===============

class صورة from كائن_رسومي

    func init(معرف, مسار, عرض, ارتفاع)
        super.init(معرف)
        this.معلمات_خاصة = [مسار, عرض, ارتفاع]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        مسار = this.معلمات_خاصة[1]
        عرض = this.معلمات_خاصة[2]
        ارتفاع = this.معلمات_خاصة[3]
        متغير = "obj_" + this.معرف
        code = "// صورة: " + this.معرف + "" + nl
        code += "const texture_" + this.معرف + " = PIXI.Texture.from('" + مسار + "');"
        code += "const " + متغير + " = new PIXI.Sprite(texture_" + this.معرف + ");"
        code += متغير + ".width = " + string(عرض) + ";"
        code += متغير + ".height = " + string(ارتفاع) + ";"
        code += متغير + ".anchor.set(0.5, 0.5);"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== مجموعة ===============

class مجموعة from كائن_رسومي

    func init(معرف)
        super.init(معرف)
    end

    func توليد_جافاسكريبت(متغير_الأب)
        متغير = "obj_" + this.معرف
        code = "// مجموعة: " + this.معرف + "" + nl
        code += "const " + متغير + " = new PIXI.Container();"
        code += متغير + ".sortableChildren = true;"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== خط ===============

class خط from كائن_رسومي

    func init(معرف, من_س, من_ص, إلى_س, إلى_ص, لون, سمك)
        super.init(معرف)
        this.معلمات_خاصة = [من_س, من_ص, إلى_س, إلى_ص, لون, سمك]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        من_س   = this.معلمات_خاصة[1]
        من_ص   = this.معلمات_خاصة[2]
        إلى_س  = this.معلمات_خاصة[3]
        إلى_ص  = this.معلمات_خاصة[4]
        لون    = this.معلمات_خاصة[5]
        سمك    = this.معلمات_خاصة[6]
        متغير = "obj_" + this.معرف
        code = "// خط: " + this.معرف + "" + nl
        code += "const " + متغير + " = new PIXI.Graphics();"
        code += متغير + ".lineStyle(" + string(سمك) + ", " + لون_إلى_نص(لون) + ");"
        code += متغير + ".moveTo(" + string(من_س) + ", " + string(من_ص) + ");"
        code += متغير + ".lineTo(" + string(إلى_س) + ", " + string(إلى_ص) + ");"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== مضلع ===============

class مضلع from كائن_رسومي

    func init(معرف, نقاط, لون)
        super.init(معرف)
        this.معلمات_خاصة = [نقاط, لون]
    end

    func توليد_جافاسكريبت(متغير_الأب)
        نقاط = this.معلمات_خاصة[1]
        لون = this.معلمات_خاصة[2]
        متغير = "obj_" + this.معرف

        نقاط_نص = "["
        for i = 1 to len(نقاط)
            نقاط_نص += string(نقاط[i])
            if i < len(نقاط)
                نقاط_نص += ", "
            ok
        end
        نقاط_نص += "]"

        code = "// مضلع: " + this.معرف + "" + nl
        code += "const " + متغير + " = new PIXI.Graphics();"
        code += متغير + ".beginFill(" + لون_إلى_نص(لون) + ");"
        code += متغير + ".drawPolygon(" + نقاط_نص + ");"
        code += متغير + ".endFill();"
        code += this.توليد_الخصائص(متغير)
        code += متغير_الأب + ".addChild(" + متغير + ");"
        code += this.توليد_التفاعل()
        for ابن in this.أبناء
            code += ابن.توليد_جافاسكريبت(متغير)
        end
        return code
    end

end

# =============== نظام الأحداث ===============

class حدث_النقر

    func init(الكائن, الدالة)
        this.الكائن = الكائن
        this.الدالة = الدالة
        this.الكائن.تفعيل_التفاعل(true)
    end

    func توليد_جافاسكريبت()
        معرف = this.الكائن.جلب_المعرف()
        c = ""
        c += "obj_" + معرف + ".on('click', function(event){ " + this.الدالة + " });"
        c += "obj_" + معرف + ".on('tap', function(event){ " + this.الدالة + " });"
        return c
    end

    private
        الكائن = NULL
        الدالة = ""
end

class حدث_التحريك

    func init(الكائن, الدالة)
        this.الكائن = الكائن
        this.الدالة = الدالة
        this.الكائن.تفعيل_التفاعل(true)
    end

    func توليد_جافاسكريبت()
        معرف = this.الكائن.جلب_المعرف()
        return "obj_" + معرف + ".on('mousemove', function(event){ " + this.الدالة + " });"
    end

    private
        الكائن = NULL
        الدالة = ""
end

class حدث_السحب

    func init(الكائن, بدء, سحب, انتهاء)
        this.الكائن = الكائن
        this.دالة_بدء = بدء
        this.دالة_سحب = سحب
        this.دالة_انتهاء = انتهاء
        this.الكائن.تفعيل_التفاعل(true)
    end

    func توليد_جافاسكريبت()
        معرف = this.الكائن.جلب_المعرف()
        c = ""
        c += "let dragging_" + معرف + " = false;"
        c += "obj_" + معرف + ".on('pointerdown', function(event){ " + this.دالة_بدء + "; dragging_" + معرف + " = true; event.stopPropagation(); });"
        c += "window.addEventListener('pointermove', function(event){ if(dragging_" + معرف + "){ " + this.دالة_سحب + "; } });"
        c += "window.addEventListener('pointerup', function(event){ if(dragging_" + معرف + "){ " + this.دالة_انتهاء + "; dragging_" + معرف + " = false; } });"
        return c
    end

    private
        الكائن = NULL
        دالة_بدء = ""
        دالة_سحب = ""
        دالة_انتهاء = ""
end

# =============== نظام التحريك المتقدم ===============
# هذه الفئة الآن تولّد سطراً واحداً فقط يسجل المؤثر في نظام مركزي
# يستخدم app.ticker بدلاً من requestAnimationFrame متعددة

class مؤثر

    func init(الكائن, الخاصية, المدة)
        this.الكائن = الكائن
        this.الخاصية = الخاصية
        this.المدة = المدة
    end

    func ضبط_القيمة_الابتدائية(قيمة)
        this.من_قيمة = قيمة
    end

    func ضبط_القيمة_النهائية(قيمة)
        this.إلى_قيمة = قيمة
    end

    func ضبط_الحلقة(حالة)
        this.تكرار = حالة
    end

    func ضبط_التسارع(نوع)
        this.التسارع = نوع
    end

    func توليد_جافاسكريبت()
        معرف = this.الكائن.جلب_المعرف()
        متغير = "obj_" + معرف

        if this.الخاصية = "position" or this.الخاصية = "scale"
            من_نص = "[" + string(this.من_قيمة[1]) + ", " + string(this.من_قيمة[2]) + "]"
            إلى_نص = "[" + string(this.إلى_قيمة[1]) + ", " + string(this.إلى_قيمة[2]) + "]"
        else
            من_نص = string(this.من_قيمة)
            إلى_نص = string(this.إلى_قيمة)
        ok

        حلقة = "false"
        if this.تكرار
            حلقة = "true"
        ok

        code = "__registerAnim(" + متغير + ", '" + this.الخاصية + "', "
        code += من_نص + ", " + إلى_نص + ", "
        code += string(this.المدة) + ", '" + this.التسارع + "', " + حلقة + ");"
        return code
    end

    private
        الكائن = NULL
        الخاصية = ""
        المدة = 0
        من_قيمة = 0
        إلى_قيمة = 0
        تكرار = false
        التسارع = "linear"
end

# =============== الشاشة الرئيسية ===============

class الشاشة_الرئيسية

    func init
    end

    func ضبط_العنوان(نص)
        this.العنوان = نص
    end

    func ضبط_الحجم(عرض, ارتفاع)
        this.العرض = عرض
        this.الارتفاع = ارتفاع
    end

    func ضبط_الخلفية(لون)
        this.الخلفية = لون
    end

    func إضافة_كائن(كائن)
        this.الكائنات + كائن
    end

    func إضافة_مؤثر(مؤثر)
        this.المؤثرات + مؤثر
    end

    func إضافة_حدث(حدث)
        this.الأحداث + حدث
    end

    func إضافة_نص_برمجي(نص)
        this.نصوص_برمجية + نص
    end

    func توليد_HTML()
        خلفية_hex = "0x" + hex(this.الخلفية)

        html = ""
        html += "<!DOCTYPE html>"
        html += "<html>"
        html += "<head>"
        html += "<meta charset='UTF-8'>"
        html += "<title>" + this.العنوان + "</title>"
        html += "<style>body { margin: 0; overflow: hidden; background: #000; }</style>"
        html += "<script src='https://cdnjs.cloudflare.com/ajax/libs/pixi.js/7.2.4/pixi.min.js'></script>"
        html += "</head>"
        html += "<body>"
        html += "<script>"

        # ===== إنشاء تطبيق PixiJS =====
        html += "// ===== إنشاء تطبيق PixiJS =====" + nl
        html += "const app = new PIXI.Application({"
        html += "    background: " + خلفية_hex + ","
        html += "    width: " + string(this.العرض) + ","
        html += "    height: " + string(this.الارتفاع) + ","
        html += "    resizeTo: window,"
        html += "    antialias: true,"
        html += "    resolution: window.devicePixelRatio || 1,"
        html += "    autoDensity: true"
        html += "});"
        html += "document.body.appendChild(app.view);"

        html += "// ===== الحاوية الجذر =====" +nl
        html += "const root = new PIXI.Container();"
        html += "app.stage.sortableChildren = true;"
        html += "root.sortableChildren = true;"
        html += "app.stage.addChild(root);"
        html += "const objectsById = {};"

        # ===== نظام التحريك المركزي =====
        html += "// ===== نظام التحريك المركزي =====" + nl
        html += "const __anims = [];"
        html += "const __easings = {"
        html += "    linear: t => t,"
        html += "    easeInQuad: t => t*t,"
        html += "    easeOutQuad: t => t*(2-t),"
        html += "    easeInOutQuad: t => t<0.5 ? 2*t*t : -1+(4-2*t)*t,"
        html += "    easeInCubic: t => t*t*t,"
        html += "    easeOutCubic: t => (--t)*t*t+1,"
        html += "    easeInOutCubic: t => t<0.5 ? 4*t*t*t : (t-1)*(2*t-2)*(2*t-2)+1"
        html += "};"
        html += "function __registerAnim(target, prop, from, to, duration, easingName, loop) {"
        html += "    __anims.push({ target, prop, from, to, duration, easing: __easings[easingName] || __easings.linear, loop: !!loop, startTime: performance.now() });"
        html += "}"
        html += "app.ticker.add(() => {"
        html += "    const now = performance.now();"
        html += "    for (let i = __anims.length - 1; i >= 0; i--) {"
        html += "        const a = __anims[i];"
        html += "        const t = Math.min(1, (now - a.startTime) / a.duration);"
        html += "        const e = a.easing(t);"
        html += "        if (a.prop === 'position') {"
        html += "            a.target.x = a.from[0] + (a.to[0]-a.from[0]) * e;"
        html += "            a.target.y = a.from[1] + (a.to[1]-a.from[1]) * e;"
        html += "        } else if (a.prop === 'rotation') {"
        html += "            a.target.rotation = (a.from + (a.to-a.from) * e) * Math.PI / 180;"
        html += "        } else if (a.prop === 'alpha') {"
        html += "            a.target.alpha = a.from + (a.to-a.from) * e;"
        html += "        } else if (a.prop === 'scale') {"
        html += "            a.target.scale.x = a.from[0] + (a.to[0]-a.from[0]) * e;"
        html += "            a.target.scale.y = a.from[1] + (a.to[1]-a.from[1]) * e;"
        html += "        }"
        html += "        if (t >= 1) {"
        html += "            if (a.loop) a.startTime = now;"
        html += "            else __anims.splice(i, 1);"
        html += "        }"
        html += "    }"
        html += "});"

        # ===== توليد الكائنات =====
        html += "// ===== الكائنات =====" + nl
        for كائن in this.الكائنات
            html += كائن.توليد_جافاسكريبت("root")
        end

        # ===== قاموس المعرفات =====
        html += "// ===== قاموس المعرفات =====" + nl
        for كائن in this.الكائنات
            html += كائن.توليد_المعرفات()
        end

        # ===== المؤثرات =====
        html += "// ===== المؤثرات =====" + nl
        for مؤثر in this.المؤثرات
            html += مؤثر.توليد_جافاسكريبت()
        end

        # ===== الأحداث =====
        html += "// ===== الأحداث =====" + nl
        for حدث in this.الأحداث
            html += حدث.توليد_جافاسكريبت()
        end

        # ===== نصوص برمجية إضافية =====
        if len(this.نصوص_برمجية) > 0
            html += "// ===== نصوص برمجية إضافية =====" + nl
            for نص in this.نصوص_برمجية
                html += نص + ""
            end
        ok

        html += "console.log('تم إنشاء الكائنات:', Object.keys(objectsById));"
        html += "</script>"
        html += "</body>"
        html += "</html>"

        return html
    end

    func حفظ_إلى_ملف(اسم_الملف)
        writeFile(اسم_الملف, this.توليد_HTML())
        see "تم حفظ الملف: " + اسم_الملف + nl
    end

    func عرض()
        اسم_الملف = "output_web.html"
        this.حفظ_إلى_ملف(اسم_الملف)
        system("start " + اسم_الملف)   # Windows
        # system("open " + اسم_الملف)  # macOS
        # system("xdg-open " + اسم_الملف) # Linux
    end

    private
        العنوان = "تطبيق PixiJS"
        العرض = 800
        الارتفاع = 600
        الخلفية = 0x1099bb
        الكائنات = []
        المؤثرات = []
        الأحداث = []
        نصوص_برمجية = []
end
