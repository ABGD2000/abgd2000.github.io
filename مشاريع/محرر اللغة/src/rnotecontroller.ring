# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteController إمتداد وحدة_المتحكم_الأساسية 

	حمّل_الإعدادات()

	تطبيق_ض = أعمل تطبيق 
	تطبيق_ض.setLayoutDirection(T_RINGNOTEPAD_LAYOUTDIRECTION)
	# Custom Editor Style Color
		تحقق_من_الألوان_المخصصة()
		 جهز_الإكمال_التلقائي()	
	# Create the Main Window
		أنشئ_النافذة_الرئيسية()
	# Default Settings
		اضبط_الوضع(الوضع_الافتراضي) 
		استعادة_الإعدادات()
		شاشتي {
			move(0,0)
			resize(800,600)
			لو isMacOSX() setMinimumSize(30, 20) تم
			showMaximized()
		}
	تطبيق_ض.exec()
	shutdown()
