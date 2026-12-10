# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>
# Author : Gal Zsolt 
# Author : Marino Esteban

وحدة RNoteEditMenu

	دالة تراجع
		محرر_النصوص.تراجع()
		StatusMessage(T_RINGNOTEPAD_STATUSUNDO) 

	دالة قص
		محرر_النصوص.قص()
		StatusMessage(T_RINGNOTEPAD_STATUSCUT) 

	دالة نسخ_النص
		محرر_النصوص.نسخ()
		StatusMessage(T_RINGNOTEPAD_STATUSCOPY)

	دالة لصق
		محرر_النصوص.paste()
		StatusMessage(T_RINGNOTEPAD_STATUSPASTE) 

	دالة الخط
		oالخطDialog = أعمل خط_الحوار() {
			هذا.خط_ض.fromstring(هذا.الخط)
			setcurrentfont(هذا.خط_ض)
			setfontSelectedEvent(هذا.Method(:الخطAction))
			عرض()
		}

	دالة الخطAction	
		الخط = oالخطDialog.selectedfont().tostring()
		setfont()	# set the أعمل font

	دالة setfont
		خط_ض.fromstring(الخط)
		موشر_الكتابة = محرر_النصوص.موشر_الكتابة()
		موشر_الكتابة.clearselection()
		محرر_النصوص.ضع_موشر_الكتابة(موشر_الكتابة)
		محرر_النصوص.ضع_خط(خط_ض)
		لو lSetProjectFilesالخط 
			خط_ض.setFamily(احصل_على_اسم_عائلة_الخط(:Roboto))
			خط_ض.setStrikeout(False)
			خط_ض.setbold(False)
			خط_ض.setpointsize(max(خط_ض.pointsize()-2,8))
			شجرة1.ضع_خط(خط_ض)
		تم

	دالة اختر_اللون
		أعمل qcolordialog() {
			r = exec()
			لو r = 0 مرر تم
			oColor = currentcolor()
			r = oColor.red()
			g = oColor.green()
			b = oColor.blue()
		}
		هذا.لون_النص_مصفوفة = [r,g,b]
		اضبط_الألوان()

	دالة اختر_اللون2
		أعمل qcolordialog() {
			r = exec()
			لو r = 0 مرر تم
			oColor = currentcolor()
			r = oColor.red()
			g = oColor.green()
			b = oColor.blue()
		}
		هذا.لون_الخلفية_مصفوفة = [r,g,b]
		اضبط_الألوان()

	دالة اضبط_الألوان
		هذا.محرر_النصوص.ضع_النمط("QPlainTextEdit { color: rgb(" + لون_النص_مصفوفة[1] + "," + لون_النص_مصفوفة[2] +
					"," + لون_النص_مصفوفة[3] + ");" + "background-color: rgb(" +
					لون_الخلفية_مصفوفة[1] + "," + لون_الخلفية_مصفوفة[2] + "," +
					لون_الخلفية_مصفوفة[3] + ") }")

	دالة حالة_سفلى
		حدّث_النص_المحدد(دالة cData {
			مرر Lower(cData)
		})
	
	دالة حالة_عليا
		حدّث_النص_المحدد(دالة cData {
			مرر Upper(cData)
		})
	
	دالة رسملة
		حدّث_النص_المحدد(دالة cData {
			lCap = True 
			cNewStr = ""
			من nChar = 1 إلى  len(cData)
				لو lCap 
					cNewStr += Upper(cData[nChar])
					lCap = False
				لا 
					cNewStr += cData[nChar]
					لو cData[nChar] = " " || cData[nChar] = Char(13) || cData[nChar] = Char(10) 
						lCap = True 
					تم
				تم
			دور  
			مرر cNewStr
		})

	دالة ضع_تعليقات_على_الأسطر
		حدّث_النص_المحدد(دالة cData {
			aList = str2list(cData)
		لو cData[len(cData)] = char(10)
			aList + ""      # هذا check إلى  overcome trimming of EOL by str2list() دالةtion
		تم
		من cItem في   aList
			لو len(cItem) > 1
				لو cItem[1] = '/' and cItem[2] = '/'
					cItem = substr(cItem, 3)
					درج
				تم
			تم
			cItem = "//" + cItem
		دور 
			مرر list2str(aList)
		})

	دالة ضع_تعليقات_على_كتلة_من_الأسطر
		حدّث_النص_المحدد(دالة cData {
			مرر "/*" + nl + cData + nl + "*/" 
		})

	دالة حدّث_النص_المحدد _دالة
		_نص = محرر_النصوص.textCursor().selectedtext()
		_نص = substr(_نص, char(226) + char(128) + char(169), char(10))      # هذا line corrects chars of EOL caused by selectedtext()
		لو len(_نص) > 0
			محرر_النصوص.textcursor().أدرج_النص(ظل _دالة(_نص))
		تم
		
