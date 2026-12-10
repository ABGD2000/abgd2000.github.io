# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteتوزيع

	دالة توزيع رقم_الأختار
		لو اسم_الملف_النشط = فارغ مرر لم_يفتح_ملف() تم
		احفظ()
		cAppToشغّل = exefolder()+"/ring2exe"
		cPara = اسم_الملف_النشط
		بدل رقم_الأختار
			عند 1	
			# ringo
				cAppToشغّل = exefolder()+"/ring"
				cPara += ",-go,-norun"
			عند 2	
			# exe 
				cPara += ",-static"
			عند 3	
			# dist allruntime
				cPara += ",-dist,-allruntime"
			عند 4	
			# dist allruntime gui
				cPara += ",-dist,-allruntime,-gui"
			عند 5	
			# ringqt
				cPara += ",-dist,-qt,-gui"
			عند 6	
			# ringallegro 
				cPara += ",-dist,-allegro,-freeglut,-opengl,-gui"
			عند 7	
			# qt project (mobile)
				cPara += ",-dist,-allruntime,-gui,-mobileqt"
			عند 8	
			# qt project (WebAssembly)
				cPara += ",-dist,-allruntime,-gui,-webassemblyqt"
			عند 9	
			# light guilib (QtCore, QtGui & QtWidgets)
				cPara += ",-dist,-gui,-lightguilib"
			عند 10	
			# exe gui
				cPara += ",-static,-gui"
		قف
		أداة_رسو_نافذة_الإخراج { show() raise() }		
		oProcessEditbox.setplaintext("")
		chdir(JustFilePath(اسم_الملف_النشط))
		oProcess = عملية_التشغيل(cAppToشغّل,cPara,cاحصل_على_بيانات_العملية)
		مدير_ملفات_النظام()
		chdir(exefolder())

