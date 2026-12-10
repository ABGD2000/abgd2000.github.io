# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteMainFileToolbar

	دالة اضبط_الملف_الرئيسي
		oTxtMainFile.setText(اسم_الملف_النشط)

	دالة احصل_على_الملف_الرئيسي
		cMainFileName = trim(oTxtMainFile.text())
		لو cMainFileName = NULL 
			اضبط_الملف_الرئيسي() 
			cMainFileName = trim(oTxtMainFile.text())
		تم
		مرر cMainFileName

	دالة تصحيح_الملف_الرئيسي
		cMainFileName = احصل_على_الملف_الرئيسي()
		لو cMainFileName = Null مرر لم_يفتح_ملف() تم
		لو not fexists(ترميز_اسم_الملف(cMainFileName)) مرر تم
		احفظ()
		تصحيحOperation(cMainFileName)

	دالة شغّل_الملف_الرئيسي
		cMainFileName = احصل_على_الملف_الرئيسي()
		لو cMainFileName = Null مرر لم_يفتح_ملف() تم
		لو not fexists(ترميز_اسم_الملف(cMainFileName)) مرر تم
		احفظ()
		شغّلOperation(cMainFileName)

	دالة شغّلواجهة_الرسومياتMainFile
		cMainFileName = احصل_على_الملف_الرئيسي()
		لو cMainFileName = Null مرر لم_يفتح_ملف() تم
		لو not fexists(ترميز_اسم_الملف(cMainFileName)) مرر تم
		أداة_رسو_نافذة_الإخراج { show() raise() }		
		احفظ()
		شغّلواجهة_الرسومياتOperation(cMainFileName)

	دالة شغّل_الملف_الرئيسي_في_المتصفح
		cMainFileName = احصل_على_الملف_الرئيسي()
		لو cMainFileName = Null مرر لم_يفتح_ملف() تم
		لو not fexists(ترميز_اسم_الملف(cMainFileName)) مرر تم
		احفظ()
		لو ! تحقق_من_تطبيق_الويب(cMainFileName) مرر تم
		شغّلWebApplication(cMainFileName)

