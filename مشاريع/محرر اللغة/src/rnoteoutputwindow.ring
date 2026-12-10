# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteOutputWindow

	دالة عملية_التشغيل cProgram,cArg,cGetDataدالة
		aPara = split(cArg,",")
		oStringList = أعمل qStringlist() {
			for cPara in aPara 
				append(cPara)
			next
		}
		oProcess = أعمل qprocess(NULL) {
			setprogram( cProgram)
			setarguments(ostringlist)
			setreadyreadstandardoutputevent(cGetDataدالة)
			start_3(  QIODevice_ReadWrite )
		}
		مرر oProcess

	دالة احصل_على_بيانات_العملية 
		لو ISNULL(oProcess) مرر تم
		كلمات = oProcess.readallstandardoutput().data()
		# Set the font
			خط_ض.fromstring(الخط)
			oProcessEditbox.setfont(خط_ض)
		لو isWindows() كلمات = substr(كلمات,WindowsNL(),nl) تم
		cCurrentText = oProcessEditbox.toplaintext()
		C_OUTPUTBUFFERSIZE = 1024*1024 # 1 MB
		كلمات = يمين(cCurrentText,الأصعر(C_OUTPUTBUFFERSIZE-طول(كلمات),طول(cCurrentText)) ) + كلمات
		oProcessEditbox.setplaintext(كلمات)
		oCursor = oProcessEditbox.textcursor()
		مكان_الكلمة = الأكبر(طول(oProcessEditbox.toplaintext())-1,0)
		oCursor.setPosition(مكان_الكلمة,QTextCursor_KeepAnchor)
		oCursor.setPosition(مكان_الكلمة,QTextCursor_MoveAnchor)
		oProcessEditbox.setTextCursor(oCursor)

	دالة أرسل_بيانات_العملية
		لو ISNULL(oProcess) مرر تم
		لو isWindows()
			كلمات = oProcessText.text() + windowsnl()
		لا 
			كلمات = oProcessText.text() + nl
		تم
		oProcess.write(كلمات ,len(كلمات))
		oProcessEditbox.movecursor(13,0)
		oProcessEditbox.insertplaintext(كلمات)
		oProcessText.setText("")

	دالة امسح_العملية
		oProcessEditbox.clear()
		لو ISNULL(oProcess) { مرر }
		oProcess.setreadyreadstandardoutputevent("")
		oProcess.kill()
		oProcessEditbox.clear()
