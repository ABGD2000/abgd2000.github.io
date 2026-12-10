# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteViewMenu

	دالة تفعيل_نافذة_المشروع
		أداة_رسو_ملفات_المشروع { show() raise() }
		شجرة1.ضع_التركيز(0)
		oCheckAction1.setChecked(True)

	دالة تفعيل_نافذة_الكود_المصدري
		أداة_رسو_الكود_المصدري { show() raise() }
		محرر_النصوص.ضبط_التركيز(0)
		oCheckAction2.setChecked(True)

	دالة تفعيل_نافذة_متصفح_الويب
		أداة_رسو_متصفح_الويب { show() raise() }
		oWBText.setFocus(0)
		oCheckAction3.setChecked(True)

	دالة ActivateدالةtionsListWindow
		قائمة_حوض_الدول { عرض() إنعاش() }
		هذا.عرض_قائمة_الدول()
		قائمة_الدول.setFocus(0)
		oCheckAction4.setChecked(True)

	دالة ActivateclassesListWindow
		قائمة_الأحوض { عرض() إنعاش() }
		هذا.عرض_قائمة_الوحدات()
		قائمة_الوحدات.setFocus(0)
		oCheckAction5.setChecked(True)

	دالة تفعيل_نافذة_الإخراج
		أداة_رسو_نافذة_الإخراج { show() raise() }
		oProcessText.setFocus(0)
		oCheckAction6.setChecked(True)

	دالة تفعيل_نافذة_مصمم_النماذج
		أداة_رسو_مصمم_النماذج { show() raise() }
		oCheckAction7.setChecked(True)

	دالة حالة_نافذة_المشروع
		أداة_رسو_ملفات_المشروع { لو isvisible() hide() لا Show() تم }

	دالة حالة_نافذة_الكود_المصدري
		أداة_رسو_الكود_المصدري   { لو isvisible() hide() لا Show() تم }

	دالة حالة_نافذة_متصفح_الويب
		أداة_رسو_متصفح_الويب	  { لو isvisible() hide() لا Show() تم }

	دالة دالةtionsListWindowStatus
		قائمة_حوض_الدول {
			لو isvisible()
				hide()
			لا
				Show()
				هذا.عرض_قائمة_الدول()
			تم
		}

	دالة classesListWindowStatus
		قائمة_الأحوض {
			لو هل_مرئي()
				إخفاء()
			لا
				عرض()
				هذا.عرض_قائمة_الوحدات()
			تم
		}

	دالة حالة_نافذة_الإخراج
		أداة_رسو_نافذة_الإخراج {
			لو isvisible()
				hide()
			لا
				Show()
			تم	
		}

	دالة حالة_نافذة_مصمم_النماذج
		أداة_رسو_مصمم_النماذج {
			لو isvisible()
				hide()
			لا
				Show()
			تم
		}

	دالة حدّث_قائمة_المظهر
		oCheckAction1.setChecked(أداة_رسو_ملفات_المشروع.isVisible())
		oCheckAction2.setChecked(أداة_رسو_الكود_المصدري.isVisible())
		oCheckAction3.setChecked(أداة_رسو_متصفح_الويب.isVisible())
		oCheckAction4.setChecked(قائمة_حوض_الدول.isVisible())
		oCheckAction5.setChecked(قائمة_الأحوض.هل_مرئي())
		oCheckAction6.setChecked(أداة_رسو_نافذة_الإخراج.isVisible())
		oCheckAction7.setChecked(أداة_رسو_مصمم_النماذج.isVisible())

	دالة أغلق_النافذة_القابلة_للرسو ن
		بدل ن 
			عند 1
				oCheckAction1.setChecked(False)
			عند 2
				oCheckAction2.setChecked(False)
			عند 3
				oCheckAction3.setChecked(False)
			عند 4
				oCheckAction4.setChecked(False)
			عند 5
				oCheckAction5.setChecked(False)
			عند 6
				oCheckAction6.setChecked(False)
			عند 7
				oCheckAction7.setChecked(False)
		قف
