# محرر لغة ض
# المالك : حسن حربي < youtube.com/@hassan2harby >

# تحميل المكتبات الأساسية
تحميل "التفاعل_المرئي.ض"
تحميل "stdlibcore.ring"
تحميل "openssllib.ring"

# تحميل Translation Files 
تحميل "translation/english.ring"

# تحميل Ring Notepad Files 
تحميل "src/rnotefiles.ring"

# تحميل the Form Designer 
تحميل "../formdesigner/formdesigner.ring"

# تحميل the Web Server - ServerPrepare Class
تحميل "../extensions/libdepwin/Apache2.2/ring/prepare.ring"

# تحميل the Find in files application 
	تحميل "../findinfiles/findinfilesController.ring"

	لو isMainSourceFile() 
		# Create the Ring Notepad Object
			Open_WindowNoShow(:RNoteController)
	تم
