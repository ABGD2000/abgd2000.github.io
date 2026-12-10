
# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteFileMenu

	دالة ملف_جديد
		أعمل qfiledialog(هذا.شاشتي) {
			هذا.احفظ_المجلد_الحالي()
			اسم_الملف = getsavefilename(هذا.شاشتي,T_RINGNOTEPAD_FILEMENUNEWFILE,هذا.مجلد_البداية,T_RINGNOTEPAD_FILEMENUFILETYPE)
			لو اسم_الملف != فارغ
				# Check removing .ring لو we have another extension 
					اسم_الملف = هذا.امتداد_واحد(اسم_الملف)
				write(هذا.ترميز_اسم_الملف(اسم_الملف),"")
				هذا.اسم_الملف_النشط = اسم_الملف
				هذا.محرر_النصوص.setPlaintext(read(هذا.ترميز_اسم_الملف(هذا.اسم_الملف_النشط)))
				هذا.ضبط_الملف_النشط()
				هذا.أداة_رسو_الكود_المصدري.raise()
			تم
		}

	دالة امتداد_واحد اسم_الملف
		cFolder = JustFilePath(اسم_الملف)
		اسم_الملف = JustFileName(اسم_الملف)
		# Check removing .ring لو we have another extension
			مكان_الكلمة = substr(اسم_الملف,".")
			لو مكان_الكلمة > 0 &&     مكان_الكلمة < طول(اسم_الملف)-4
				اسم_الملف = يسار(اسم_الملف,طول(اسم_الملف)-5)
			لا 
				لو مكان_الكلمة = 0
					اسم_الملف += ".ring"
				تم
			تم
		اسم_الملف = cFolder + اسم_الملف
		مرر اسم_الملف

	دالة افتح
			أفحص_الحفظ_فبل_التغيير()	# لطلب حفظ ملف
		أعمل qfiledialog(هذا.شاشتي) {
			هذا.احفظ_المجلد_الحالي()
			اسم_الملف = getopenfilename(هذا.شاشتي,T_RINGNOTEPAD_FILEMENUOPENFILE,هذا.مجلد_البداية,T_RINGNOTEPAD_FILEMENUFILETYPE)
			لو اسم_الملف != فارغ
				هذا.افتح_الملف(اسم_الملف)
				هذا.أداة_رسو_الكود_المصدري.raise()
			تم
		}

	دالة افتح_الملف اسم_الملف

		
		حل
			محرر_النصوص.setPlaintext(read(ترميز_اسم_الملف(اسم_الملف)))
			اسم_الملف_النشط = اسم_الملف
			هذا.مصفوفة_سطور_الملفات[هذا.اسم_الملف_النشط] = 1
			ضبط_الملف_النشط()
			السؤال_عن_الحفظ = 0
			بصمة_النص_المشفرة  = sha256(محرر_النصوص.toplaintext())
			عرض_الدول_والوحدات()		
		فشل 
			msginfo(T_RINGNOTEPAD_FILEMENUSORRY,T_RINGNOTEPAD_FILEMENUCANTOPEN + اسم_الملف)
		فل

	دالة حدّث_معلومات_الملف
 		السؤال_عن_الحفظ = 0
		بصمة_النص_المشفرة  = sha256(محرر_النصوص.toplaintext())
		الإكمال_التلقائي()
		عرض_قائمة_الدول()
		عرض_قائمة_الوحدات()

	دالة احفظ
		لو اسم_الملف_النشط = فارغ مرر احفظAs() تم
		writefile(اسم_الملف_النشط,محرر_النصوص.toplaintext())
		StatusMessage(T_RINGNOTEPAD_FILEMENUFILE + اسم_الملف_النشط + T_RINGNOTEPAD_FILEMENUSAVE)
		حدّث_معلومات_الملف()
		# احفظ Active Form في   the Form Designer
			لو isFormDesigner()
				FormDesigner().احفظifOnlyFileIsافتحed()
			تم
			StatusMessage(T_RINGNOTEPAD_FILEMENUREADY)

	دالة احفظAs
		أعمل qfiledialog(شاشتي) {
			هذا.احفظ_المجلد_الحالي()
			اسم_الملف = getsavefilename(هذا.شاشتي,T_RINGNOTEPAD_FILEMENUSAVEAS,هذا.مجلد_البداية,T_RINGNOTEPAD_FILEMENUFILETYPE)
			لو اسم_الملف != فارغ
				# Check removing .ring لو we have another extension 
					اسم_الملف = هذا.امتداد_واحد(اسم_الملف)
				هذا.اسم_الملف_النشط = اسم_الملف
				هذا.writefile(هذا.اسم_الملف_النشط,هذا.محرر_النصوص.toplaintext())
				هذا.StatusMessage(T_RINGNOTEPAD_FILEMENUFILE + هذا.اسم_الملف_النشط + T_RINGNOTEPAD_FILEMENUSAVE)
				هذا.مصفوفة_سطور_الملفات[هذا.اسم_الملف_النشط] = 1
				هذا.ضبط_الملف_النشط()
				هذا.حدّث_معلومات_الملف()
			تم
		}

	دالة اكتب_الملف cFileName,cCode
		aCode = str2list(cCode)
		cFileName = ترميز_اسم_الملف(cFileName)
		fp = fopen(cFileName,"wb")
		لو isWindows()
			aLineFeed = char(13)+char(10)
		لا
			aLineFeed = char(10)
		تم
		من  cLine في   aCode
			fwrite(fp,cLine+aLineFeed)
		دور   
		fclose(fp)

	دالة ترميز_اسم_الملف cFileName
	    
		لو number(version()) <= 1.15
			لو isWindows()
				oString = أعمل qString2()
				oString.Append(cFileName)
				مرر oString.tolocal8bit().data()
			تم
		تم
			
		مرر cFileName

	دالة طباعة
		StatusMessage(T_RINGNOTEPAD_FILEMENUPRINTING)
		printer1 = أعمل qطباعةer(0) {
			setoutputformat(1)	# 1 = pdf
			setoutputfilename(هذا.مسار_البرنامج+T_RINGNOTEPAD_FILEMENUOUTFILE)
			هذا.محرر_النصوص.print(printer1)
		}
		StatusMessage(T_RINGNOTEPAD_FILEMENUDONE)
		أعمل خدمات_سطح_المكتب {
			فتح_الرابط(أعمل رابط(عنوان_ملف+substr(هذا.مسار_البرنامج,"\","/")+T_RINGNOTEPAD_FILEMENUOUTFILE)) 
		}

	دالة خروج
		الإعلاق()
