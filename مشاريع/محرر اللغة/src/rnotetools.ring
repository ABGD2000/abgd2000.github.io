# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteTools

	دالة بث_أداة cFileName
		oProcessEditbox.setplaintext("")
		oProcessText.setFocus(0)
		chdir(JustFilePath(cFileName))
		oProcess = عملية_التشغيل(ملف_ض_التنفيذي,cFileName,cاحصل_على_بيانات_العملية)
		chdir(exefolder())

	دالة بث_أداة_بطرمينال cFileName
		لو iswindows()
			System('start '+exefolder()+'ring "' + cFileName + '"' + nl)
		لا
			cCode = 'cd $(dirname "'+cFileName+'") ; ' + ' ring "' + cFileName + '"' + nl
			system(cCode)
		تم

	دالة افتح_ملب_تصميم_الأشكال		
		cFormFileName = مسار_البرنامج + "../formdesigner/formdesigner.ring"
		شغّلTool(cFormFileName)

	دالة طرمينال_REPL
		cAppFileName = مسار_البرنامج + "../ringrepl/ringrepl.ring"
		شغّلToolConsole(cAppFileName)

	دالة REPL_رسومية
		cAppFileName = مسار_البرنامج + "../ringrepl/ringreplw.ring"
		# شغّلTool will split parameters using "," as separator 
		لو الأسلوب_الافتراضي <= 3 || الأسلوب_الافتراضي = STYLECOLOR_IMAGE2
			cAppFileName += ",1"	# Style Fusion White
		لا
			cAppFileName += ",2"	# Style Fusion Black
		تم
		شغّلTool(cAppFileName)

	دالة محطة_النظام
		لو isWindows()
			cCommand = 'start cmd /K "cd ' + مجلد_البداية + '"'
		إذا    isLinux()
			cCommand = "gnome-terminal"
		إذا    isMacOSX()
			cCommand = "open /Applications/Utilities/Terminal.app"
		لا 
			مرر
		تم
		system(cCommand)

	دالة مدير_ملفات_النظام 
		لو اسم_الملف_النشط != Null
			مجلد_البداية = justfilepath(اسم_الملف_النشط)
		تم
		أعمل خدمات_سطح_المكتب {
			فتح_الرابط(أعمل رابط(عنوان_ملف+هذا.مجلد_البداية))
		}


