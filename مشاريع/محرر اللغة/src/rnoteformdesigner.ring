# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteFormDesigner

	دالة رسو_مصمم_النماذج
		cDir = CurrentDir()
		chdir(exefolder() + "/../tools/formdesigner")
		# Import classes 
			نداء formdesigner 
		open_windowAndLink(:FormDesignerController,self)
		# We still use setParentObject() and avoid using
		# IsRNOTE() and RNote() in the Form Designer 
		# So we can reuse the Form Designer in other Projects
		# I.e. Ring Notepad need to know about the Form Designer 
		# But It's necessary for the Form Designer to Know that
		# It's used in another project!
		FormDesigner().setParentObject(self)
		أداة_رسو_مصمم_النماذج.setWidget(FormDesigner().oView.win)
		chdir(cDir)

	دالة امسح_ملف_النموذج_النشط
		cFormFile = ""

	دالة اسم_حدث_جديد اسم_الدالة 
		اسم_الدالة = trim(اسم_الدالة)
		# Be sure that we have saved form file 
			لو FormDesigner().ActiveFileName() = "" مرر تم
		# Be sure that the Controller وحدة source code is opened
			لو lower(اسم_الملف_النشط) != lower(substr(FormDesigner().ActiveFileName(),".rform","Controller.ring"))
				مرر 
			تم
		# Be sure that the event code doesn't contains (, ', ", ` and spaces
			لو substr(اسم_الدالة," ") || 			
			   substr(اسم_الدالة,"'") || 
			   substr(اسم_الدالة,'"') || 
			   substr(اسم_الدالة,"`") || 
			   substr(اسم_الدالة,"(")
				مرر 
			تم


		# Be sure that the event code doesn't exist before 
			cStr = محرر_النصوص.toPlainText()	
			nPos = substr(cStr,"دالة " + اسم_الدالة)
		لو nPos = 0
			# Create the Event Code
				cStr = WindowsNL() + 
					Tab + "دالة " + اسم_الدالة + WindowsNL() +
					Tab + Tab + "oView {" + WindowsNL() +
					Tab + Tab + Tab + WindowsNL() + 
					Tab + Tab + "}" + WindowsNL()
				محرر_النصوص.appendPlainText(cStr)
		تم
