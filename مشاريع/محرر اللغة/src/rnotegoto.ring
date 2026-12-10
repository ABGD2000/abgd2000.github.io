# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteانتقل_إلى

	دالة اذهب
		oInput = New QInputDialog(شاشتي)
		{
			setwindowtitle(T_RINGNOTEPAD_ENTERTHELINENUMBER) # "Enter the line number?"
			setgeometry(100,100,400,50)
			setlabeltext(T_RINGNOTEPAD_LINE) # "Line"
			settextvalue(T_RINGNOTEPAD_DEFAULTLINE) # "1"
			r = exec()
		}
		لو r=0 مرر تم
		nLine = 0 + oInput.textvalue()
		اذهب_الي_السطر(nLine)
 
	دالة اذهب_الي_السطر nLine 
		// هذا دالةtion support source code that contains UTF-8 characters 
		// Get the character position
			nPos = محرر_النصوص.document().findblockbylinenumber(nLine-1).position()
		// Set the current character 
			oCursor = محرر_النصوص.textcursor()
			oCursor.setposition(nPos,0)
			محرر_النصوص.settextcursor(oCursor)
