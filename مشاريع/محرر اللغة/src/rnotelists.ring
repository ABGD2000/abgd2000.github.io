# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteLists 

	
	دالة أضف_عناصر aList,oList
		من  Item في aList
			oList.Append(Item)
		دور   


	دالة عرض_قائمة_الدول
		قائمة_الدول.clear()
		لو قائمة_حوض_الدول.هل_مرئي() = 0 مرر تم
		موقع_الدوال = []	
		لو اسم_الملف_النشط = فارغ مرر تم
		cTempActiveFile = اسم_الملف_النشط
		
			خط_ض.fromstring(الخط)
			قائمة_الدول.setfont(خط_ض)
		StatusMessage(T_RINGNOTEPAD_CREATEدالةTIONSLISTWAIT) 
		aFileContent = str2list(read(ترميز_اسم_الملف(اسم_الملف_النشط)))
		nLineNumber = 0
		من  cLine في aFileContent
			nLineNumber++
			cLine = تصغير(تقليم(cLine))
			لو ( يحتوي(cLine,"دالة ") > 0 ) || 
				( يحتوي(cLine,"الدالة ") > 0 ) || 
				( يحتوي(cLine,"دالةtion ") > 0 ) || 
				( يحتوي(cLine,"دالة ") > 0 )
				cLine = يحتوي(cLine,"("," (")
				aList = Split(cLine," ")
				لو طول(aList) >= 2
					cfuncName = تصغير(تقليم(aList[2]))
					cfuncNameWithoutSymbols    = cfuncName
					من  cChar في ["_","@","$"]
						cfuncNameWithoutSymbols    = يحتوي(cfuncNameWithoutSymbols   ,cChar,"")
					دور    
					لو  isalnum(cfuncNameWithoutSymbols   ) && 
						( (تصغير(تقليم(aList[1])) = "دالة") || 
						  (تصغير(تقليم(aList[1])) = "def") ||
						  (تصغير(تقليم(aList[1])) = "دالةtion") )  ||
						(تصغير(تقليم(aList[1])) = "دالة") 
						موقع_الدوال + [cfuncName+"()" , nLineNumber]
					تم
				تم
			تم
			لو nLineNumber % 100 = 0 
				nOldCount = قائمة_الدول.Count()
				تطبيق_ض.ProcessEvents()
				لو قائمة_الدول.Count() != nOldCount 
					مرر
				تم
				
				لو ! cTempActiveFile = اسم_الملف_النشط
					مرر 
				تم
			تم
		دور   
		موقع_الدوال = Sort(موقع_الدوال,1)
		من  cدالة في موقع_الدوال
			قائمة_الدول.addItem(cدالة[1])
		دور   
		قائمة_حوض_الدول.ضع_عنوان(T_RINGNOTEPAD_دالةTIONSDOCKWINDOWTITLE+" ("+قائمة_الدول.Count()+")")
		StatusMessage(T_RINGNOTEPAD_CREATEدالةTIONSLISTDONE) # "Creating دالةtions list ... Done!"

	دالة Selectدالةtion
		nIndex = قائمة_الدول.currentrow() + 1
		nLine = موقع_الدوال[nIndex][2]
		اذهب_الي_السطر(nLine)
		أداة_رسو_الكود_المصدري.Raise()

	دالة عرض_قائمة_الوحدات
		قائمة_الوحدات.clear()
		لو قائمة_الأحوض.هل_مرئي() = 0 مرر تم
		موقع_الوحدات = []	
		لو اسم_الملف_النشط = فارغ مرر تم
		cTempActiveFile = اسم_الملف_النشط
		# Set the font
			خط_ض.fromstring(الخط)
			قائمة_الوحدات.setfont(خط_ض)
		StatusMessage(T_RINGNOTEPAD_CREATEوحدةESLISTWAIT) # "Creating وحدةes list ... Please Wait!"
		aFileContent = str2list(read(ترميز_اسم_الملف(اسم_الملف_النشط)))
		nLineNumber = 0
		من  cLine في aFileContent
			nLineNumber++
			cLine = تصغير(تقليم(cLine))
			لو ( يحتوي(cLine,"وحدة ") > 0 ) || (يحتوي(cLine,"عنصر ") > 0)
				aList = Split(cLine," ")
				لو len(aList) >= 2
					cوحدةName = تصغير(تقليم(aList[2]))
					لو تصغير(تقليم(aList[1])) = "وحدة" || تصغير(تقليم(aList[1])) = "عنصر"
						موقع_الوحدات + [cوحدةName , nLineNumber]
					تم
				تم
			تم
			لو nLineNumber % 100 = 0 
				nOldCount = قائمة_الوحدات.Count()
				تطبيق_ض.ProcessEvents()
				لو قائمة_الوحدات.Count() != nOldCount 
					مرر 
				تم
				
				لو ! cTempActiveFile = اسم_الملف_النشط
					مرر 
				تم
			تم
		دور   
		موقع_الوحدات = Sort(موقع_الوحدات,1)
		من  cوحدة في موقع_الوحدات
			قائمة_الوحدات.addItem(cوحدة[1])
		دور   
		قائمة_الأحوض.ضع_عنوان(T_RINGNOTEPAD_وحدةESDOCKWINDOWTITLE+" ("+قائمة_الوحدات.Count()+")")
		StatusMessage(T_RINGNOTEPAD_CREATEوحدةESLISTDONE) 

	دالة Selectوحدة
		nIndex = قائمة_الوحدات.currentrow() + 1
		nLine = موقع_الوحدات[nIndex][2]
		اذهب_الي_السطر(nLine)
		أداة_رسو_الكود_المصدري.Raise()
