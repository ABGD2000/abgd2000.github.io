# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة وحدة_الإكمال_التلقائي

	دالة جهز_الإكمال_التلقائي
		قائمة_الأقتراحات_التلقائية = أعمل قائمة_نصوص()
		# Add Ring Keywords
			aKeywords = ["again","and","but","bye","call","case","catch",
				"changeringkeyword","changeringoperator","وحدة",
				"def","disablehashcomments","do","done","لا","إذا","end","exit","من","from",
				"دالة","get","give","لو","import","in","تحميل","loadsyntax",
				"loop","new","دور","not","off","تم","on","or","other",
				"package","private","put","مرر","شوف","كل","switch",
				"to","حل","while","enablehashcomments","endدالة","endوحدة","endpackage",
				"endلو","endمن","endwhile","endswitch","endtry",
				"دالةtion","endدالةtion","break","continue"]
			أضف_عناصر(aKeywords,قائمة_الأقتراحات_التلقائية)
		# Add Ring دالةtions
			أقتراح_الدول = cfunctions()
			من _الدالة في  أقتراح_الدول
				_الدالة += "()"
			دور
			أضف_عناصر(أقتراح_الدول,قائمة_الأقتراحات_التلقائية)
		# Add Ring Methods
			aCMethodsList = أقتراح_الدول
			من س = len(aCMethodsList) إلى 1 كل -1
				cMethod = aCMethodsList[س]
				nPos = substr(cMethod,"_")
				لو nPos
					aCMethodsList[س] = substr(aCMethodsList[س],nPos+1)
				لا
					del(aCMethodsList,س)
				تم
			دور
			أضف_عناصر(aCMethodsList,قائمة_الأقتراحات_التلقائية)
			قائمة_الأقتراحات_التلقائية.RemoveDuplicates()
		# Add Ring classes
			aclassesList = classes()
			aclassesNoغرة = ["qapp"]
			من _وحدة في  aclassesList
				لو find(aclassesNoغرة,_وحدة) = 0
					_وحدة = _وحدة + "() {" + سطر   + "}"
				لا
					_وحدة = _وحدة + " {" + سطر   + "}"
				تم
			دور
			أضف_عناصر(aclassesList,قائمة_الأقتراحات_التلقائية)
		# Add Ring Libraries
			aLibsList = [   'تحميل    "stdlib.ring"' ,
					'تحميل    "stdlibcore.ring"',
					'تحميل    "stdlibclasses.ring"',
					'تحميل    "lightguilib.ring"',
					'تحميل    "guilib.ring"',
					'تحميل    "consolecolors.ring"',
					'تحميل    "rogueutil.ring"',
					'تحميل    "csvlib.ring"',
					'تحميل    "jsonlib.ring"',
					'تحميل    "fastpro.ring"',
					'تحميل    "gamelib.ring"',
					'تحميل    "raylib.ring"',
					'تحميل    "gameengine.ring"',
					'تحميل    "libcurl.ring"',
					'تحميل    "internetlib.ring"',
					'تحميل    "httplib.ring"',
					'تحميل    "openssllib.ring"',
					'تحميل    "sqlitelib.ring"',
					'تحميل    "mysqllib.ring"',
					'تحميل    "postgresqllib.ring"',
					'تحميل    "odbclib.ring"',
					'تحميل    "libsdl.ring"',
					'تحميل    "libui.ring"',
					'تحميل    "libuv.ring"',
					'تحميل    "matrixlib.ring"',
					'تحميل    "murmurhashlib.ring"',
					'تحميل    "naturallib.ring"',
					'تحميل    "objectslib.ring"',
					'تحميل    "freeglut.ring"',
					'تحميل    "opengl21lib.ring"',
					'تحميل    "stbimage.ring"',
					'تحميل    "threads.ring"',
					'تحميل    "tilengine.ring"',
					'تحميل    "tتمenslib.ring"',
					'تحميل    "typehints.ring"',
					'تحميل    "bignumber.ring"',
					'تحميل    "zerolib.ring"',
					'تحميل    "ziplib.ring"',
					'تحميل    "winapi.ring"',
					'تحميل    "wincreg.ring"',
					'تحميل    "tracelib.ring"',
					'تحميل    "weblib.ring"']
			أضف_عناصر(aLibsList,قائمة_الأقتراحات_التلقائية)
		# احفظ the List Size
			حجم_قائمة_الأقتراحات_التلقائية = قائمة_الأقتراحات_التلقائية.Count()  //عد()

	دالة مؤقت_الإكمال_التلقائي
 		cFileContent = محرر_النصوص.toplaintext() # read(اسم_الملف_النشط)
		لو len(cFileContent) > 3 &&     len(cFileContent) < 1024 # 1KByte
			استدعاء_الإكمال_التلقائي()
		لا
			لو len(cFileContent) > 3
				استدعاء_الإكمال_التلقائي()
				oACTimer.stop()
			تم
		تم

	دالة استدعاء_الإكمال_التلقائي
		لو isObject(المقترح)
			لو المقترح.popup().isvisible() = false
				الإكمال_التلقائي()
			تم
		تم


	دالة الإكمال_التلقائي
		lEditorHasFocus = محرر_النصوص.hasfocus()
		StatusMessage(نص_حالة_مقترح_WAIT) # "Prepare Auto-Complete ... Please Wait!")
		# Add words في  the current file
			cFileContent = محرر_النصوص.toplaintext() # read(اسم_الملف_النشط)
			لو len(cFileContent) < 102400	# 100 KByte
				StatusMessage(نص_حالة_مقترح_PREPARE) # "Prepare Auto-Complete ... Get File Words!")
				aList = Split(cFileContent," ")
				StatusMessage(نص_حالة_مقترح_FILTER) # "Prepare Auto-Complete ... Filter!")
				nMax = len(aList)
				من س = nMax إلى 1 كل -1
					لو not isalnum(aList[س])
						del(aList,س)
					تم
				دور
				أضف_عناصر(aList,قائمة_الأقتراحات_التلقائية)
			تم
		StatusMessage(نص_حالة_مقترح_REMOVE) # "Prepare Auto-Complete ... Remove Duplicates!")
		قائمة_الأقتراحات_التلقائية.RemoveDuplicates()
		StatusMessage(نص_حالة_مقترح_SORT) # "Prepare Auto-Complete ... Sort!")
		قائمة_الأقتراحات_التلقائية.Sort()
		المقترح = أعمل مقترح(قائمة_الأقتراحات_التلقائية,محرر_النصوص)
		المقترح.setCaseSensitivity(Qt_CaseInsensitive)
		المقترح.setCompletionMode(QCompleter_PopupCompletion)
		خط_ض.fromstring(الخط)
		المقترح.popup().setfont(خط_ض)
		محرر_النصوص.setCompleter(المقترح)
		StatusMessage(نص_حالة_مقترح_DONE)  # "Prepare Auto-Complete ... Done!")
		StatusMessage(نص_حالة_مقترح_READY) # "Ready...")
		لو isObject(oACTimer)
			oACTimer.start()
		تم
		لو lEditorHasFocus
			محرر_النصوص.setfocus(0)
		تم
