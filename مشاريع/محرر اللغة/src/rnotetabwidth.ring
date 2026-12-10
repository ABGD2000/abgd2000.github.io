# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteعرض_التبويب

	دالة عرض_علامة_التبويب
		oInput = أعمل QInputDialog(شاشتي)
		{
			setwindowtitle(T_RINGNOTEPAD_SETTHETABWIDTH) # "Set the Tab Width"
			setgeometry(100,100,400,50)
			setlabeltext(T_RINGNOTEPAD_SPACESCOUNT) # "Spaces عد"
			settextvalue(T_RINGNOTEPAD_DEFAULTSPACESCOUNT) # "1"
			r = exec()
		}
		لو r=0 مرر تم
		عدد_مسافات_التبويب = 0 + oInput.textvalue()
		ضبط_مسافات_العلامة()

	دالة اضبط_مسافات_التبويب
		خط_ض.fromstring(الخط)
		oالخطMetrics = أعمل QFontMetrics(خط_ض)
		nSpaceWidth = oالخطMetrics.horizontalAdvance(" ",1)
		محرر_النصوص.setTabStopDistance(عدد_مسافات_التبويب*nSpaceWidth)
