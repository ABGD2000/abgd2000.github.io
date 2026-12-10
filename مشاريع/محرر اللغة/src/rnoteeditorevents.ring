# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteEditorEvents

	دالة تغير_النص
		السؤال_عن_الحفظ = true
		setfont()
		اضبط_لون_السطر_النشط()

	دالة تغير_موضع_المؤشر
		lEditorHasFocus = محرر_النصوص.hasfocus()
		nLine = محرر_النصوص.textcursor().blocknumber()+1
		StatusMessage(T_RINGNOTEPAD_CURSORLINE+nLine+
					T_RINGNOTEPAD_CURSORCOLUMN +(محرر_النصوص.textcursor().columnnumber()+1) +
					T_RINGNOTEPAD_CURSORTOTALLINES + محرر_النصوص.document().linecount())
		اضبط_لون_السطر_النشط()
		لو اسم_الملف_النشط != NULL
			مصفوفة_سطور_الملفات[اسم_الملف_النشط] = nLine
		تم
		لو lEditorHasFocus
			محرر_النصوص.setfocus(0)
		تم
