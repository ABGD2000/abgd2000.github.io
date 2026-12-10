# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>
# ابحث_عن_القيمة_السابقة() Added by Gal Zsolt 

وحدة RNoteFind

	دالة افتحFindWindow

		لو isobject(oSearch)
			oSearch.activatewindow()
			مرر
		تم

		oSearch =  أعمل qWidget()
		{
			oLblFindWhat =  أعمل qLabel(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWFINDWHAT) # "Find What : "
			}
			هذا.oSearchValue =  أعمل qlineedit(هذا.oSearch)
			{
				setText(هذا.نص_البحث)
				setمررPressedEvent(Method(:ابحث_عن_القيمة))
			}
			oLayout1 =  أعمل qHBoxLayout()
			{
				addWidget(oLblFindWhat)
				addWidget(هذا.oSearchValue)
			}
			oLblاستبدلWith =  أعمل qLabel(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWREPLACEWITH) # "استبدل with "
			}
			هذا.oاستبدلValue =  أعمل qlineedit(هذا.oSearch)
			{
				setText(هذا.cاستبدلText)
			}

			oLayout2 =  أعمل qHBoxLayout()
			{
				addWidget(oLblاستبدلWith)
				addWidget(هذا.oاستبدلValue)
			}
			هذا.oSearchCase =  أعمل qCheckbox(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWCASESENSITIVE) # "Case Sensitive"
			}
			oLayout3 =  أعمل qHBoxLayout()
			{
				addWidget(هذا.oSearchCase)
			}
			oBtnFind =  أعمل qPushButton(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWFINDFINDNEXT) # "Find/Find Next"
				setclickEvent(Method(:ابحث_عن_القيمة))
			}
			oBtnFindPrev =  أعمل qPushButton(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWFINDFINDPREV) # "Find/Find Prev"
				setclickEvent(Method(:ابحث_عن_القيمة_السابقة))
			}
			oBtnاستبدل =  أعمل qPushButton(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWREPLACE) # "استبدل"
				setclickEvent(Method(:استبدل))
			}
			oBtnاستبدلAll =  أعمل qPushButton(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWREPLACEALL) # "استبدل All"
				setclickEvent(Method(:استبدلAll))
			}
			oBtnClose =  أعمل qPushButton(هذا.oSearch)
			{
				setText(T_RINGNOTEPAD_FINDWINDOWCLOSE) # "Close"
				setclickEvent(Method(:أغلق_البحث))
			}
			oLayout4 =  أعمل qHBoxLayout()
			{
				addWidget(oBtnFind)
				addWidget(oBtnFindPrev)
				addWidget(oBtnاستبدل)
				addWidget(oBtnاستبدلAll)
				addWidget(oBtnClose)
			}
			oLayout5 =  أعمل qVBoxLayout()
			{
				AddLayout(oLayout1)
				AddLayout(oLayout2)
				AddLayout(oLayout3)
				AddLayout(oLayout4)
			}
			setLayout(oLayout5)
			setwinicon(هذا.oSearch,"image/notepad.png")
			setWindowTitle(T_RINGNOTEPAD_FINDWINDOWFINDREPLACE) # "Find/استبدل"
			setFixedsize(550,160)
			setwindowflags(Qt_CustomizeWindowHint | Qt_WindowTitleHint) 
			هذا.oSearchFilter =  أعمل qallevents(هذا.oSearch)
			هذا.oSearchFilter.setKeyPressEvent(Method(:الضغط_على_مفتاح_البحث))
			installeventfilter(هذا.oSearchFilter)
			show()
		}

	دالة ابحث_عن_القيمة

		# Check the content and the search value
			cStr = محرر_النصوص.toplaintext()
			cValue = oSearchValue.text()
			لو len(cStr) < 1 || len(cValue) < 1 مرر تم

		# Get the cursor position 
			nPosStart = موضع_المؤشر()

		# Find the sub string 
			oContent = تحويل_إلى_سلسلة_Q(cStr)
			nPos = oContent.indexof(cValue,nPosStart,ليس_حساس_لحالة_الأحرف())		

		مرر اختر_نتيجة_البحث(cValue,nPos)

	دالة ابحث_عن_القيمة_السابقة

		# Check the content and the search value
			cStr = محرر_النصوص.toplaintext()
			cValue = oSearchValue.text()
			لو len(cStr) < 1 || len(cValue) < 1 مرر تم

		# Get the cursor position 
			oCursor = محرر_النصوص.textcursor()
			nPosStart = oCursor.Position()
			لو oCursor.HasSelection()
				nPosStart = oCursor.SelectionStart()
			تم
			nPosStart--
			nPosStart = max(nPosStart,0)

		# Find the sub string 
			oContent = تحويل_إلى_سلسلة_Q(cStr)
			nPos = oContent.lastindexof(cValue,nPosStart,ليس_حساس_لحالة_الأحرف())		

		مرر اختر_نتيجة_البحث(cValue,nPos)

	دالة ليس_حساس_لحالة_الأحرف
			مرر ! (oSearchCase.checkState() = Qt_Unchecked)

	دالة اختر_نتيجة_البحث cValue,nPos

		# Get the substring size 
			nSize = حجم_UTF8(cValue)

		# لو we have the substring then select it 		
			لو nPos >= 0
				اختر_من_إلى(nPos,nPos+nSize)
				مرر true
			تم

		مرر nooutput(cValue)

	دالة استبدل

		oCursor = محرر_النصوص.textCursor()

		لو oCursor.HasSelection() = false
			رسالة_البحث(T_RINGNOTEPAD_FINDWINDOWREPLACE,
							T_RINGNOTEPAD_FINDWINDOWNOSELECTION)
			مرر false
		تم

		cValue = oSearchValue.text()
		لو len(cValue) < 1 مرر تم
		cSelected = oCursor.SelectedText()
		لو oSearchCase.checkState() = Qt_Unchecked
			cValue = lower(cValue)
			cSelected = lower(cSelected)
		تم
		لو cSelected != cValue
			رسالة_البحث(T_RINGNOTEPAD_FINDWINDOWREPLACE,
							T_RINGNOTEPAD_FINDWINDOWNOMATCH)
			مرر false
		تم

		cValue = oاستبدلValue.text()
		nStart = oCursor.SelectionStart()
		nEnd = oCursor.SelectionEnd()
		cStr = محرر_النصوص.toPlainText()

		oString = تحويل_إلى_سلسلة_Q(cStr)

		cStr = oString.mid(0,nStart) + cValue + oString.mid(nEnd,-1)

		setTextAllowتراجع(cStr)
		oCursor.setposition(nEnd+1,1)
		محرر_النصوص.settextcursor(oCursor)
		مرر ابحث_عن_القيمة()

	دالة استبدلAll

		cStr = محرر_النصوص.toPlainText()
		cOldValue = oSearchValue.text()
		cNewValue = oاستبدلValue.text()
		cnt = count(cStr,cOldValue)
		لو len(cStr) < 1 || len(cOldValue) < 1 مرر تم

		لو oSearchCase.checkState() = Qt_Unchecked
			# Not Case Sensitive
			cStr = SubStr(cStr,cOldValue,cNewValue,true)
		لا
			# Case Sensitive
			cStr = SubStr(cStr,cOldValue,cNewValue)
		تم

		لو cStr != محرر_النصوص.toPlainText()
			setTextAllowتراجع(cStr)
			cMsg = T_RINGNOTEPAD_FINDWINDOWOPERATIONDONE # "Operation Done"
			cMsg = cMsg + T_RINGNOTEPAD_FINDWINDOWREPLACED + cnt
		لا 
			cMsg = T_RINGNOTEPAD_FINDWINDOWNOTHINGTOREPLACE # "Nothing to replace!"
		تم

		رسالة_البحث(T_RINGNOTEPAD_FINDWINDOWREPLACEALL,cMsg)

	دالة setTextAllowتراجع cText 

		# Get the Text Size 
			nTextSize = حجم_UTF8(محرر_النصوص.toplaintext())

		# Select All of the Text 
			# احفظ the current position 
				nPosStart = موضع_المؤشر()

			Setموضع_المؤشر(0,0)
			Setموضع_المؤشر(nTextSize,1)

		# Set the  أعمل text using InsertPlainText() that support the تراجع process 
			محرر_النصوص.InsertPlainText(cText)

		# Restore the Cursor Position
			Setموضع_المؤشر(nPosStart,0)

	دالة تحويل_إلى_سلسلة_Q cStr 
			oString =  أعمل QString2()
			oString.append(cStr)
			مرر oString

	دالة حجم_UTF8 cStr 
			oString = تحويل_إلى_سلسلة_Q(cStr)
			مرر oString.count()

	دالة اختر_من_إلى nFrom,nTo
			Setموضع_المؤشر(nFrom,0)
			Setموضع_المؤشر(nTo,1)

	دالة موضع_المؤشر 
			oCursor = محرر_النصوص.textcursor()
			مرر oCursor.Position()

	دالة Setموضع_المؤشر nIndex,lFlag
			oCursor = محرر_النصوص.textcursor()
			oCursor.setposition(nIndex,lFlag)
			محرر_النصوص.settextcursor(oCursor)

	دالة بلا_إخراج cValue
		رسالة_البحث(T_RINGNOTEPAD_FINDWINDOWSEARCH,
						T_RINGNOTEPAD_FINDWINDOWCANNOTFIND + cValue)
		مرر false

	دالة رسالة_البحث cTitle,cContent
		 أعمل qMessagebox(oSearch)
		{
			SetWindowTitle(cTitle)
			SetText(cContent)
			show()
		}

	دالة عد cString,dString
		sum = 0
		while substr(cString,dString) > 0
			sum++
			cString = substr(cString,substr(cString,dString)+len(dString))
		end
		مرر sum

	دالة الضغط_على_مفتاح_البحث
		لو oSearchFilter.getKeyCode() = Qt_Key_Escape
			أغلق_البحث()
		تم

	دالة أغلق_البحث
		oSearch.close()
		oSearch = NULL
		نص_البحث = oSearchValue.text()
		cاستبدلText = oاستبدلValue.text()
