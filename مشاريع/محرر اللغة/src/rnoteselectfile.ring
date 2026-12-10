oSelectFile       = NULL
oSelectFileList   = NULL
oSelectFileFilter = NULL

وحدة RNoteSelectFile

	دالة افتح_نافذة_اختيار_الملف

		لو len(مصفوفة_سطور_الملفات) < 2
			msginfo(T_RINGNOTEPAD_SELECTFILESORRY,T_RINGNOTEPAD_SELECTFILEMSG)
			مرر 
		تم

		oSelectFile = أعمل QWidget() {
			setwindowtitle(T_RINGNOTEPAD_SELECTFILETEXT) # "Select File"
			resize(600,400)
			setwindowflags(Qt_WindowStaysOnTopHint)

			oLabel = أعمل QLabel(oSelectFile) {
				setGeometry(50,30,100,20)
				settext(T_RINGNOTEPAD_SELECTFILETEXTCOLON) # "Select File: "
			}
          
			oSelectFileList = أعمل قائمة_العناصر(oSelectFile) {
				setGeometry(150,30,200,200)
				oSelectFileList.setitemactivatedEvent(Method(:SelectFileتمAction))
				for اسم_الملف in هذا.مصفوفة_سطور_الملفات
					additem(اسم_الملف[1])
				next 
			}
 
			Btntnتم = أعمل qpushbutton(oSelectFile) {
				setgeometry(180,250,50,50)
				setText(T_RINGNOTEPAD_SELECTFILEتم)
				setClickEvent(Method(:SelectFileتمAction))
			}

			BtnCancel = أعمل qpushbutton(oSelectFile) {
				setgeometry(250,250,50,50)
				setText(T_RINGNOTEPAD_SELECTFILECANCEL)
				setClickEvent(Method(:إجراء_إلغاء_اختيار_الملف))
			}

			oSelectFileLayout1 = أعمل qVBoxlayout() {
				AddWidget(oLabel)
				AddWidget(oSelectFileList)
			}

			oSelectFileLayout2 = أعمل qVBoxlayout() {
				AddWidget(Btntnتم)
				AddWidget(BtnCancel)
			}

			LayoutButtonMain = أعمل QHBoxLayout()			
			LayoutButtonMain.AddLayout(oSelectFileLayout1)
			LayoutButtonMain.AddLayout(oSelectFileLayout2)

			setLayout(LayoutButtonMain)
			setwindowflags(Qt_CustomizeWindowHint | Qt_WindowTitleHint) 

			oSelectFileFilter = أعمل qallevents(oSelectFile)
			oSelectFileFilter.setKeyPressEvent(Method(:الضغط_على_مفتاح_اختيار_الملف))
			installeventfilter(oSelectFileFilter)

			show()

		}

	دالة SelectFileتمAction

		nIndex = oSelectFileList.currentRow()+1
		لو (nIndex > 0) and (nIndex <= len(مصفوفة_سطور_الملفات))
			اسم_الملف = مصفوفة_سطور_الملفات[nIndex][1]
			رقم_السطر  = مصفوفة_سطور_الملفات[nIndex][2]		
			أفحص_الحفظ_فبل_التغيير()	# لطلب حفظ ملف
			اسم_الملف_النشط = اسم_الملف 
			openFile(اسم_الملف)
			اذهب_الي_السطر(رقم_السطر)		
			عرض_قائمة_الدول()
			عرض_قائمة_الوحدات()
			السؤال_عن_الحفظ = False
			بصمة_النص_المشفرة  = sha256(محرر_النصوص.toplaintext())
			أداة_رسو_الكود_المصدري.raise()
			إجراء_إلغاء_اختيار_الملف()
		تم

	دالة لغي_اختيار_الملف
		oSelectFile.close()

	دالة استقبل_لمسة_مفاتيح_اختيار_الملف
		لو oSelectFileFilter.getKeyCode() = Qt_Key_Escape
			إجراء_إلغاء_اختيار_الملف()
		تم
