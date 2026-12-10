# The Ring Notepad Applicatiعند (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteStyle

	دالة تحقق_من_الألوان_المخصصة
		لو True	# Switch to Use the Style || Not
			اختر_لون_الأسلوب(الأسلوب_الافتراضي)
			حمّل_الإعدادات()
		تم

	دالة اضبط_لون_السطر_النشط
		محرر_النصوص.اضبط_لون_السطر_النشط(ألوان_البرنامج[:ActiveLineBackColor])

	دالة اضبط_لون_الأسلوب(nStyle)
		اختر_لون_الأسلوب(nStyle)
		استعادة_الإعدادات()
		اضبط_ألوان_المحرر()

	دالة اختر_لون_الأسلوب nStyle
		بدل nStyle
		عند 0 أسلوب_نوافذ()
		عند 1 أسلوب_أبيض()
		عند 2 أسلوب_أزرق()
		عند 3 أسلوب_أسود()
		عند 4 أسلوب_حديث()
		عند 5 أسلوب_حديثBlack()
		عند 6 أسلوب_حديثBlack2()
		عند 7 أسلوب_دفتر_ملاحظات_أبيض()
		عند 8 أسلوب_دفتر_ملاحظات_أرجواني()
		عند 9 أسلوب_دفتر_ملاحظات_أزرق_غامق()
		عند 10 أسلوب_دفتر_ملاحظات_أسود()
		عند 11 أسلوب_فني()
		عند 12 أسلوب_فني2()
		عند 13 أسلوب_فني3()
		عند 14 أسلوب_صورة()
		عند 15 أسلوب_صورة2()
		قف
		لو nStyle >= 7 
			lKeywordsBold = False 
		لا
			lKeywordsBold = True
		تم

	دالة اختر_لون_الأسلوب2 nStyle
		من  oObj في [هذا.شجرة1,هذا.قائمة_الدول,هذا.قائمة_الوحدات,هذا.oOutputWindow] 
			oObj {
				setstylesheet("")
			}
		دور   
		لو nStyle = STYLECOLOR_ART || nStyle = STYLECOLOR_ART2
			أسلوب_فني_AfterControls()
		إذا nStyle = STYLECOLOR_IMAGE 
			أسلوب_صورة_AfterControls(1)
		إذا nStyle = STYLECOLOR_IMAGE2 
			أسلوب_صورة_AfterControls(2)
		تم

	دالة اضبط_ألوان_المحرر
		محرر_النصوص.setLineNumbersAreaColor(ألوان_البرنامج[:LineNumbersAreaColor])
		محرر_النصوص.setLineNumbersAreلون_الخلفية_مصفوفة(ألوان_البرنامج[:LineNumbersAreلون_الخلفية_مصفوفة])
		ApplySyntaxColors()

	دالة أسلوب_أزرق()
			الأسلوب_الافتراضي  = لون_أسلوب_أزرق
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorWhite,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorDarkBlue,
				:ActiveLineBackColor 		= colorDarkBlue2,
				:SyntaxKeywordsColor		= colorWhite,
				:SyntaxوحدةNamesColor 		= colorWhite,
				:SyntaxCommentsColor 		= colorWhite,
				:SyntaxLiteralsColor 		= colorWhite,
				:SyntaxدالةtionCallsColor 	= colorWhite
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [0,0,167]
			تطبيق_ض.StylefusionCustom(
				أعمل لون_ضى() { ضع_الخليط(0,0,167,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) },
				أعمل لون_ضى() { ضع_الخليط(0,0,167,255) },
				أعمل لون_ضى() { ضع_الخليط(0,0,167,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) },
				أعمل لون_ضى() { ضع_الخليط(0,0,167,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) },
				أعمل لون_ضى() { ضع_الخليط(255,0,0,255) },
				أعمل لون_ضى() { ضع_الخليط(0,0,132,255) },
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255)}
			)

	دالة أسلوب_أسود()
			الأسلوب_الافتراضي  = لون_أسلوب_أسود
			تطبيق_ض.StyleFusionBlack()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorWhite ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorBlack,
				:ActiveLineBackColor 		= colorBlack,
				:SyntaxKeywordsColor		= colorWhite,
				:SyntaxوحدةNamesColor 		= ColorWhite,
				:SyntaxCommentsColor 		= ColorSilver,
				:SyntaxLiteralsColor 		= ColorCyan,
				:SyntaxدالةtionCallsColor 	= ColorGreen
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [0,0,0]

	دالة أسلوب_أبيض()
			الأسلوب_الافتراضي  = لون_أسلوب_أبيض 
			تطبيق_ض.StyleFusion()
			أسلوب_أبيضColors()

	دالة أسلوب_أبيضColors
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorBlack ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorCyan,
				:ActiveLineBackColor 		= colorCyan,
				:SyntaxKeywordsColor		= colordarkBlue,
				:SyntaxوحدةNamesColor 		= ColordarkMagenta,
				:SyntaxCommentsColor 		= ColorSilver,
				:SyntaxLiteralsColor 		= ColorDarkGreen,
				:SyntaxدالةtionCallsColor 	= ColorBlue
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [0,0,0]
			لون_الخلفية_مصفوفة = [255,255,255]

	دالة أسلوب_نوافذ
			الأسلوب_الافتراضي  = لون_أسلوب_ويندوز
			لو isWindows()
				تطبيق_ض.StyleWindowsVista()
			لا 
				تطبيق_ض.StyleWindows()
			تم
			أسلوب_أبيضColors()

	دالة أسلوب_حديث()
			الأسلوب_الافتراضي  = لون_أسلوب_حديث
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(143,144,138,255) },
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(39,60,64,255) },
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(39,110,114,255) },
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(80,187,177,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor 		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157) },
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255) }
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [248,248,242]
			لون_الخلفية_مصفوفة = [39,60,64]
			تطبيق_ض.StylefusionCustom(
				أعمل لون_ضى() { ضع_الخليط(39,60,64,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) 	},
				أعمل لون_ضى() { ضع_الخليط(39,60,64,255) 	},
				أعمل لون_ضى() { ضع_الخليط(39,60,64,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) 	},
				أعمل لون_ضى() { ضع_الخليط(39,60,64,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,255,255,255) 	},
				أعمل لون_ضى() { ضع_الخليط(255,0,0,255) 	},
				أعمل لون_ضى() { ضع_الخليط(142,45,197,255) 	},
				أعمل لون_ضى() { ضع_الخليط(39,60,64,255)	}
			)

	دالة أسلوب_حديثBlack()
			الأسلوب_الافتراضي  = لون_أسلوب_حديثBLACK
			تطبيق_ض.StyleFusionBlack()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [33,33,33]

	دالة أسلوب_حديثBlack2()
			الأسلوب_الافتراضي  = لون_أسلوب_حديثBLACK2
			تطبيق_ض.StyleFusionBlack()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(33,33,33,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [0,0,0]

	دالة أسلوب_دفتر_ملاحظات_أبيض()
			الأسلوب_الافتراضي  = STYLECOLOR_NOTEPADWHITE
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorBlack ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorWhite,
				:ActiveLineBackColor 		= colorWhite,
				:SyntaxKeywordsColor		= colorBlack,
				:SyntaxوحدةNamesColor 		= ColorBlack,
				:SyntaxCommentsColor 		= ColorBlack,
				:SyntaxLiteralsColor 		= ColorBlack,
				:SyntaxدالةtionCallsColor 	= ColorBlack
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [0,0,0]
			لون_الخلفية_مصفوفة = [255,255,255]

	دالة أسلوب_دفتر_ملاحظات_أرجواني()
			الأسلوب_الافتراضي  = STYLECOLOR_NOTEPADPURPLE
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorWhite ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorPurple,
				:ActiveLineBackColor 		= colorPurple,
				:SyntaxKeywordsColor		= colorWhite,
				:SyntaxوحدةNamesColor 		= ColorWhite,
				:SyntaxCommentsColor 		= ColorWhite,
				:SyntaxLiteralsColor 		= ColorWhite,
				:SyntaxدالةtionCallsColor 	= ColorWhite
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [128,0,128]

	دالة أسلوب_دفتر_ملاحظات_أزرق_غامق()
			الأسلوب_الافتراضي  = STYLECOLOR_NOTEPADDARKBLUE
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorWhite ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colordarkBlue,
				:ActiveLineBackColor 		= colordarkBlue,
				:SyntaxKeywordsColor		= colorWhite,
				:SyntaxوحدةNamesColor 		= ColorWhite,
				:SyntaxCommentsColor 		= ColorWhite,
				:SyntaxLiteralsColor 		= ColorWhite,
				:SyntaxدالةtionCallsColor 	= ColorWhite
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [0,0,128]

	دالة أسلوب_دفتر_ملاحظات_أسود()
			الأسلوب_الافتراضي  = STYLECOLOR_NOTEPADBLACK
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= colorWhite ,
				:LineNumbersAreلون_الخلفية_مصفوفة 	= colorBlack,
				:ActiveLineBackColor 		= colorBlack,
				:SyntaxKeywordsColor		= colorWhite,
				:SyntaxوحدةNamesColor 		= ColorWhite,
				:SyntaxCommentsColor 		= ColorWhite,
				:SyntaxLiteralsColor 		= ColorWhite,
				:SyntaxدالةtionCallsColor 	= ColorWhite
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [0,0,0]


	دالة أسلوب_فني()
			الأسلوب_الافتراضي  = STYLECOLOR_ART
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(50,50,42,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(50,50,42,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [39,40,34]

	دالة أسلوب_فني2()
			الأسلوب_الافتراضي  = STYLECOLOR_ART2
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [11,11,11]

	دالة أسلوب_فني3()
			الأسلوب_الافتراضي  = STYLECOLOR_ART3
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [17,36,53]

	دالة أسلوب_صورة()
			الأسلوب_الافتراضي  = STYLECOLOR_IMAGE
			تطبيق_ض.StyleFusionBlack()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [11,11,11]

	دالة أسلوب_صورة2()
			الأسلوب_الافتراضي  = STYLECOLOR_IMAGE2
			تطبيق_ض.StyleFusion()
			aCustomStyleColors = [
				:LineNumbersAreaColor 		= أعمل لون_ضى() { ضع_الخليط(255,255,255,255)},
				:LineNumbersAreلون_الخلفية_مصفوفة 	= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:ActiveLineBackColor 		= أعمل لون_ضى() { ضع_الخليط(0,0,0,255) 	},
				:SyntaxKeywordsColor		= أعمل لون_ضى() { ضع_الخليط(30,220,175,255) },
				:SyntaxوحدةNamesColor 		= أعمل لون_ضى() { ضع_الخليط(166,226,46,255) },
				:SyntaxCommentsColor		= أعمل لون_ضى() { ضع_الخليط(117,160,172,157)},
				:SyntaxLiteralsColor 		= أعمل لون_ضى() { ضع_الخليط(230,191,77,255) },
				:SyntaxدالةtionCallsColor 	= أعمل لون_ضى() { ضع_الخليط(240,127,224,255)}
			]
			ألوان_البرنامج = aCustomStyleColors
			لون_النص_مصفوفة = [255,255,255]
			لون_الخلفية_مصفوفة = [11,11,11]

	دالة أسلوب_فني_AfterControls
		# Called After we have all of the Ring Notepad Window Controls
		من  oObj في [هذا.شجرة1,هذا.قائمة_الدول,هذا.قائمة_الوحدات,هذا.oOutputWindow] 
			oObj {
				setstylesheet("background-color: rgba(230,230,230,255);")
			}
		دور   

	دالة أسلوب_صورة_AfterControls nIndex
		# Called After we have all of the Ring Notepad Window Controls
		لو nIndex = 1
			cBackImage = مسار_البرنامج + "image/back.jpg"
			cBackImage = substr(cBackImage,"\","/")
			من  oObj في [هذا.شجرة1,هذا.قائمة_الدول,هذا.قائمة_الوحدات,هذا.oOutputWindow] 
				oObj {
					setstylesheet("color:white;background-image: url('" + cBackImage + "');")
				}
			دور   
			محرر_النصوص.setstylesheet("color:white;background-image: url('" + cBackImage + "');")
		لا 
			cBackImage = مسار_البرنامج + "image/back2.jpg"
			cBackImage = substr(cBackImage,"\","/")
			محرر_النصوص.setstylesheet("color:white;background-image: url('" + cBackImage + "');")
			محرر_النصوص.verticalscrollbar().setStyleSheet("color:black;")
			محرر_النصوص.horizontalscrollbar().setStyleSheet("color:black;")
		تم

