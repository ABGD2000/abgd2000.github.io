# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة وحدة_المتحكم_الأساسية إمتداد WindowsControllerParent 

	اسم_الملف_النشط 	= ""

	لون_النص_مصفوفة 		= [0,0,0]
	لون_الخلفية_مصفوفة 		= [255,255,255]

	الخط 			= احصل_على_اسم_عائلة_الخط(:Consolas) + ',16,-1,5,50,0,0,0,0,0'
	خط_ض 			= أعمل qfont("",0,0,0)
	lSetProjectFilesالخط	= 1

	عنوان_الموقع 		= "http://ring-lang.github.io/doc1.16/index.html"

	مسار_البرنامج 		= المسار() + "/"	# The Ring Notepad Folder
	مجلد_البداية 		= exefolder() + "/../applications/"
	ملف_ض_التنفيذي 		= exefilename()

	إظهار_المشروع 		= 1
	إظهار_الكود_المصدري 	= 1
	إظهار_المتصفح 		= 1
	إظهار_قائمة_الدوال 	= 1
	إظهار_نافذة_الإخراج 	= 1
	إظهار_قائمة_الوحدات 	= 1
	إظهار_مصمم_النماذج 	= 1

	عدد_مسافات_التبويب 		= 8

	مصفوفة_روابط_المتصفح 		= [
		[T_RINGNOTEPAD_BROWSERLOCALHELP, احصل_على_رابط_المساعدة()],
		[T_RINGNOTEPAD_BROWSERRINGWEBSITE,"http://ring-lang.github.io"],
		[T_RINGNOTEPAD_BRWOSERRINGSAMPLES,"https://rosettacode.org/wiki/Category:Ring"],
		[T_RINGNOTEPAD_BROWSERRINGRESOURCES,"http://ring-lang.github.io/resources.html"],
		[T_RINGNOTEPAD_BROWSERRINGSOURCECODE,"https://github.com/ring-lang/ring"],
		[T_RINGNOTEPAD_BROWSERRINGTEAM,"http://ring-lang.github.io/team.html"]
	]

	# Define Colors
		colordarkBlue   	= أعمل لون_ضى() { ضع_الخليط(0,0,128,255) }
		colordarkMagenta 	= أعمل لون_ضى() { ضع_الخليط(128,0,128,255) }
		colorRed    		= أعمل لون_ضى() { ضع_الخليط(255,000,000,255) }
		colorDarkGreen  	= أعمل لون_ضى() { ضع_الخليط(000,128,000,255) }
		colorGreen	  	= أعمل لون_ضى() { ضع_الخليط(000,255,000,255) }
		colorBlue   		= أعمل لون_ضى() { ضع_الخليط(000,000,255,255) }
		colorCyan   		= أعمل لون_ضى() { ضع_الخليط(000,255,255,255) }
		colorWhite  		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255) }
		colorBlack  		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) }
		colorSilver 		= أعمل لون_ضى() { ضع_الخليط(128,128,128,255) }
		colorPurple 		= أعمل لون_ضى() { ضع_الخليط(128,0,128,255) }
		colordarkBlue2   	= أعمل لون_ضى() { ضع_الخليط(0,0,100,255) }

	# Default Editor Style Colors
		ألوان_البرنامج = [
			:LineNumbersAreaColor 		= colorBlack ,
			:LineNumbersAreلون_الخلفية_مصفوفة 	= colorCyan,
			:ActiveLineBackColor 		= colorCyan,
			:SyntaxKeywordsColor		= colordarkBlue,
			:SyntaxوحدةNamesColor 		= ColordarkMagenta,
			:SyntaxCommentsColor 		= ColorRed,
			:SyntaxLiteralsColor 		= ColorDarkGreen,
			:SyntaxدالةtionCallsColor 	= ColorBlue
		]

	# Default Style 
		لون_أسلوب_ويندوز 			= 0
		لون_أسلوب_أبيض 			= 1
		لون_أسلوب_أزرق 			= 2
		لون_أسلوب_أسود 			= 3
		لون_أسلوب_حديث 			= 4
		لون_أسلوب_حديثBLACK 			= 5
		لون_أسلوب_حديثBLACK2 		= 6
		STYLECOLOR_NOTEPADWHITE 		= 7
		STYLECOLOR_NOTEPADPURPLE 		= 8
		STYLECOLOR_NOTEPADDARKBLUE 		= 9
		STYLECOLOR_NOTEPADBLACK 		= 10
		STYLECOLOR_ART		 		= 11
		STYLECOLOR_ART2		 		= 12
		STYLECOLOR_ART3		 		= 13
		STYLECOLOR_IMAGE	 		= 14
		STYLECOLOR_IMAGE2	 		= 15
		الأسلوب_الافتراضي  				= STYLECOLOR_IMAGE2
		lKeywordsBold 				= 1

	# Default Mode
		نمط_العرض_عام 			= 1
		نمط_العرض_تعلم_ض			= 2
		نمط_العرض_البرمجة				= 3
		نمط_العرض_البرمجة2			= 4
		نمط_العرض_البرمجة3			= 5
		نمط_العرض_تطوير_واجهة_رسومية				= 6
		نمط_العرض_تطوير_ويب				= 7
		VIEWMODE_TESTING			= 8
		VIEWMODE_COMMON				= 9
		الوضع_الافتراضي				= نمط_العرض_البرمجة2

	# Search and استبدل 
		oSearch oSearchValue oSearchCase oSearchFilter oاستبدلValue 	
		نص_البحث	= فارغ 
		cاستبدلText	= فارغ	

	# Ask to save before switching to another file 
		السؤال_عن_الحفظ 	= 0
		بصمة_النص_المشفرة	= sha256("")

	# Hash Table contains the File Name and the Line Number
	# Used to remember the current line when we switch between many files
		مصفوفة_سطور_الملفات 	= []	

	# For Auto-Complete
		قائمة_الأقتراحات_التلقائية  
		حجم_قائمة_الأقتراحات_التلقائية 	= 0
		oACTimer=فارغ			# Auto-Complete Timer 
		المقترح=فارغ 		# The completer object

	# Main Window 
		تطبيق_ض oDesktop شاشتي oFilter aBtns tool1 menu1 status1
		tool2 oTxtMainFile
		شجرة1 وحدة_علامات_الملفات محرر_النصوص 
		أداة_رسو_ملفات_المشروع أداة_رسو_الكود_المصدري أداة_رسو_متصفح_الويب 
		قائمة_حوض_الدول أداة_رسو_نافذة_الإخراج قائمة_الأحوض أداة_رسو_مصمم_النماذج
		oWebBrowser oWebView  oWBText 
		مدير_الملفات قائمة_الدول قائمة_الوحدات
		oOutputWindow oProcessEditbox oProcessText oProcess
	
	
		موقع_الدوال موقع_الوحدات

	# Active Form 
		cFormFile = ""

	# Methods (For the Output Window)
		cاحصل_على_بيانات_العملية = Method(:احصل_على_بيانات_العملية)

	# Web Applications 
		cWebApplicationFolder = ""

	# Settings 
		ملف_الإعدادات 	= مسار_البرنامج + "ringnotepad.ini"

	# Editbox FullScreen Mode 
		lEditboxFullScreen = 1
		oFilterTextEdit 
		oTabsAndText
		oLayoutTabsText

	# Dialogs
		oالخطDialog

	# Apperance menu 
		oCheckAction1 oCheckAction2 oCheckAction3 oCheckAction4
		oCheckAction5 oCheckAction6 oCheckAction7

	دالة احصل_على_اسم_الخط cFamily
		لو cFamily = :Consolas
			الخطFamilyName = "Consolas"
		لا
			الخطFamilyName = "Roboto"	
		تم 		
		لو isMacOSX()
			الخطFamilyName = "Monaco"
		إذا isLinux()
			الخطFamilyName = "Ubuntu Mono"
		تم
		مرر الخطFamilyName

	دالة احصل_على_رابط_المساعدة
		اسم_الملف = substr(exefolder(),"\\","/") + "/../documents/build/html/index.html"
		اسم_الملف = substr(اسم_الملف,"/bin/../","/")
		لو fexists(اسم_الملف )		
			اسم_الملف = عنوان_ملف+اسم_الملف
		لا 
			اسم_الملف = "http://ring-lang.github.io/doc"+version()+"/index.html" 
		تم
		مرر اسم_الملف

	# English aliases for the above functions
	دالة احصل_على_اسم_عائلة_الخط cFamily
		مرر احصل_على_اسم_الخط(cFamily)

	

