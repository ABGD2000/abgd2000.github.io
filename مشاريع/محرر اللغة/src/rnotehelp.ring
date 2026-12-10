# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteHelp

	دالة افتح_CHM
		اسم_ملف = substr(exefolder(),"\","/")+"../documents/ring.chm"
		اسم_ملف = substr(cFile,"/bin/../","/")
		لو fexists(اسم_ملف)
			أعمل خدمات_سطح_المكتب {
				فتح_الرابط(أعمل رابط(عنوان_ملف +اسم_ملف) )
			}
		لا 
			msginfo("Sorry","The file " + cFile + " doesn't exist! " + nl +
					"Download the file using (ringpm install ringhelpchm) " + nl +
					"OR download it from Ring Website (Download Page) ")
		تم

	دالة افتح_PDF
		اسم_الملف = substr(exefolder(),"\","/")+"../documents/ring.pdf"
		اسم_الملف = substr(اسم_الملف,"/bin/../","/")
		لو fexists(اسم_الملف)
			أعمل خدمات_سطح_المكتب {
				فتح_الرابط(أعمل رابط(اسم_الملف+اسم_الملف) )
			}
		لا 
			msginfo("Sorry","The file " + اسم_الملف + " doesn't exist! " + سطر + 
					"Download the file using (ringpm install ringhelppdf) "+ سطر +
					"OR download it from Ring Website (Download Page) ")
		تم

	دالة صندوق_رسالة cTitle,cMessage
		win = أعمل qMessagebox(شاشتي) {
			setwindowtitle(cTitle)
			setText(cMessage)
			setwinicon(win,مسار_البرنامج + "/image/notepad.png")
			show()
		}

	دالة اللغة
		صندوق_رسالة(T_RINGNOTEPAD_HELPPL,
			T_RINGNOTEPAD_HELPLANGUSED + nl +
			T_RINGNOTEPAD_RINGVERSION + version())

	دالة واجهة_الرسوميات
		صندوق_رسالة(T_RINGNOTEPAD_HELPواجهة_الرسومياتLIB,
			T_RINGNOTEPAD_HELPواجهة_الرسومياتLIBNAME)

	دالة حول
		صندوق_رسالة(T_RINGNOTEPAD_HELPABOUT,
			T_RINGNOTEPAD_HELPAPPRINGVERSION + Version() + T_RINGNOTEPAD_HELPAPPRINGVERSIONAFTER + nl +			
			T_RINGNOTEPAD_AUTHOR)

