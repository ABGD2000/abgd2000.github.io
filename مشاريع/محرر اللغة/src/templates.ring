aCodeTemplates = [ 
	[T_RINGNOTEPAD_TEMPLATESEPARATOR, دالة {
		مرر "#"+كرر("=",70) + "#" +  سطر 
	} ],
	[T_RINGNOTEPAD_TEMPLATEDATETIME , دالة {
		مرر "# التاريخ   : " + التاريخ() +  سطر + "# اللحظة   : " + اللحظة() +  سطر  
	} ],
	[T_RINGNOTEPAD_TEMPLATEAUTHOR, دالة {
		مرر "# المؤلف :" +  سطر
	} ],
	[T_RINGNOTEPAD_TEMPLATEدالةDESC, دالة {
		مرر "/*" +  سطر +
			" اسم دالة   :" +  سطر + 
			" المحددات    :" +  سطر +
			" الناتج        :" +  سطر + 
			" الوصف   :" +  سطر +  
		"*/" +  سطر
	} ]  
]

