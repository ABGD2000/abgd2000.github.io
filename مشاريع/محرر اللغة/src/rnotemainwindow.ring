# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteMainWindow

	دالة أنشئ_النافذة_الرئيسية 

		oDesktop = أعمل RNoteDesktop

		شاشتي = أعمل النافذة_الرئيسية() {
			لو isWindows() && T_LAYOUTDIRECTION
				RightToLeft( WinID() )
			تم
			setwindowtitle(T_RINGNOTEPAD_APPNAME) # "Ring Notepad"
			setwinicon(self,مسار_البرنامج + "/image/notepad.png")
			هذا.oFilter = أعمل qAllEvents(هذا.شاشتي)
			هذا.oFilter.setCloseEvent(Method(:الإعلاق))
			installEventFilter(هذا.oFilter)
			هذا.أنشئ_أشرطة_الأدوات()	
			هذا.أنشئ_شريط_القوائم()
			هذا.أنشئ_شريط_الحالة()
			هذا.أنشئ_ملفات_المشروع()	
			هذا.أنشئ_الكود_المصدري()
			هذا.أنشئ_متصفح_الويب()	
			هذا.CreateدالةtionsList()
			هذا.CreateclassesList()
			هذا.أنشئ_نافذة_الإخراج()
			هذا.أنشئ_مصمم_النماذج()
			هذا.جهز_نوافذ_قابلة_للرسو()
		}
	
	دالة أنشئ_أشرطة_الأدوات
		شاشتي {
			aBtns = [
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/new.png")
						عند_الضغط(Method(:ملف_جديد))
						settooltip(T_RINGNOTEPAD_NEWFILEتحكمN) # " ملف جديد (تحكم+N)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/open.png")
						عند_الضغط(Method(:افتح))
						settooltip(T_RINGNOTEPAD_OPENFILEتحكمO) # "افتح File (تحكم+O)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/save.png")
						عند_الضغط(Method(:احفظ))
						settooltip(T_RINGNOTEPAD_SAVEتحكمS) # "احفظ (تحكم+S)"
					 } ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/saveas.png")
						عند_الضغط(Method(:احفظAs))
						settooltip(T_RINGNOTEPAD_SAVEASتحكمE) # "احفظ As (تحكم+E)"
					 } ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/undo.png")
						عند_الضغط(Method(:تراجع))
						settooltip(T_RINGNOTEPAD_UNDOتحكمZ) # "تراجع (تحكم+Z)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/cut.png")
						عند_الضغط(Method(:قص))
						settooltip(T_RINGNOTEPAD_CUTتحكمX) # "قص (تحكم+X)"
					 } ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/copy.png")
						عند_الضغط(Method(:نسخ_النص))
						settooltip(T_RINGNOTEPAD_COPYتحكمC) # "Copy (تحكم+C)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/paste.png")
						عند_الضغط(Method(:لصق))
						settooltip(T_RINGNOTEPAD_PASTEتحكمV) # "لصق (تحكم+V)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/font.png")
						عند_الضغط(Method(:الخط))
						settooltip(T_RINGNOTEPAD_FONTتحكمI) # "الخط (تحكم+I)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/search.png")
						عند_الضغط(Method(:افتح_نافذة_البحث))
						settooltip(T_RINGNOTEPAD_FINDANDREPLACEتحكمF) # "Find and استبدل (تحكم+F)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/print.png")
						عند_الضغط(Method(:طباعة))
						settooltip(T_RINGNOTEPAD_PRINTتحكمP) # "طباعة (تحكم+P)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/debug.png")
						عند_الضغط(Method(:تصحيح)) 
						settooltip(T_RINGNOTEPAD_DEBUGRUNTHENWAITتحكمD) # "تصحيح - شغّل then wait! (تحكم+D)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/run.png")
						عند_الضغط(Method(:شغّل))
						settooltip(T_RINGNOTEPAD_RUNTHEPROGRAMتحكمR) # "شغّل the program (تحكم+R) "
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/rungui.png")
						عند_الضغط(Method(:شغّلNoConsole))
						settooltip(T_RINGNOTEPAD_RUNواجهة_الرسومياتAPPLICATIONNOCONSOLEتحكمF5) # "شغّل واجهة_الرسوميات Application - No Console (تحكم+F5)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/web.png")
						عند_الضغط(Method(:شغّلInBrowser))
						settooltip(T_RINGNOTEPAD_RUNWEBAPPLICATIONOPENINBROWSERتحكمF6) # "شغّل Web Application - افتح In Browser (تحكم+F6)"
					} ,
					أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/closeapp.png")
						عند_الضغط(Method(:خروج))
						settooltip(T_RINGNOTEPAD_QUITتحكمQ) # "خروج (تحكم+Q)"
					}
				]
	
			tool1 = addtoolbar("files")  {
				من  x في aBtns addwidget(x) addseparator() دور   
			}
	
			# Main File Toolbar
			tool2 = addtoolbar("mainfile")  {
				oLblMainFile = أعمل نص(هذا.شاشتي) {
					ضع_نص(T_RINGNOTEPAD_MAINFILE) # "Main File : "
				}
				هذا.oTxtMainFile = أعمل qLineEdit(هذا.شاشتي) {
					setStylesheet("border: 0px;  background-color: rgba(0, 0, 0, 0);")
					setReadOnly(True)
				}
				oBtnSetFile = أعمل زر_الأدوات(هذا.شاشتي) {
					setbtnimage(self,"image/open.png")
					عند_الضغط(Method(:اضبط_الملف_الرئيسي))
					settooltip(T_RINGNOTEPAD_SETTHEMAINFILE) # "Set the Main File to be the current source file (تحكم+إزاحة+M)"
				}
				oBtnتصحيح_الملف_الرئيسي = أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/debug.png")
						عند_الضغط(Method(:تصحيح_الملف_الرئيسي)) 
						settooltip(T_RINGNOTEPAD_MAINFILEDEBUG) # "Main File : تصحيح  - شغّل then wait! (تحكم+إزاحة+D)"
				} 
				oBtnشغّل_الملف_الرئيسي = أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/run.png")
						عند_الضغط(Method(:شغّل_الملف_الرئيسي))
						settooltip(T_RINGNOTEPAD_MAINFILERUN) # "Main File : شغّل the program (تحكم+إزاحة+R)"
				} 
				oBtnشغّلواجهة_الرسومياتMainFile = أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/rungui.png")
						عند_الضغط(Method(:شغّلواجهة_الرسومياتMainFile))
						settooltip(T_RINGNOTEPAD_MAINFILERUNواجهة_الرسوميات) # "Main File : شغّل واجهة_الرسوميات Application - No Console (تحكم+إزاحة+F5)"
				} 
				oBtnشغّلWebMainFile = أعمل زر_الأدوات(هذا.شاشتي) {
						setbtnimage(self,"image/web.png")
						عند_الضغط(Method(:شغّل_الملف_الرئيسي_في_المتصفح))
						settooltip(T_RINGNOTEPAD_MAINFILERUNWEB) # "Main File : شغّل Web Application - افتح In Browser (تحكم+إزاحة+F6)"
				} 
				AddWidget(oLblMainFile)
				AddWidget(هذا.oTxtMainFile)
				AddWidget(oBtnSetFile)
				AddWidget(oBtnتصحيح_الملف_الرئيسي)
				AddWidget(oBtnشغّل_الملف_الرئيسي)
				AddWidget(oBtnشغّلواجهة_الرسومياتMainFile)
				AddWidget(oBtnشغّلWebMainFile)
			}
		}
	
	دالة أنشئ_شريط_القوائم 
		شاشتي {
				menu1 = أعمل qmenubar(هذا.شاشتي) {
					subFile 	= addmenu(T_RINGNOTEPAD_FILE) # "File"
					subEdit 	= addmenu(T_RINGNOTEPAD_EDIT) # "Edit"
					subView 	= addmenu(T_RINGNOTEPAD_VIEW) # "View"
					subProgram 	= addmenu(T_RINGNOTEPAD_PROGRAM) # "Program"
					subBrowser 	= addmenu(T_RINGNOTEPAD_BROWSER) # "Browser"
					subTools 	= addmenu(T_RINGNOTEPAD_TOOLS) # "Tools"
					subتوزيع   = addmenu(T_RINGNOTEPAD_DISTRIBUTE) # "توزيع"
					subHelp 	= addmenu(T_RINGNOTEPAD_HELP) # "Help"
					subFile {
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+n"))
							setbtnimage(self,"image/new.png")
							ضع_نص(T_RINGNOTEPAD_NEW) # "New"
							عند_الضغط(Method(:ملف_جديد))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+o"))
							setbtnimage(self,"image/open.png")
							ضع_نص(T_RINGNOTEPAD_OPEN) # "افتح"
							عند_الضغط(Method(:افتح))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+s"))
							setbtnimage(self,"image/save.png")
							ضع_نص(T_RINGNOTEPAD_SAVE) # "احفظ"
							عند_الضغط(Method(:احفظ))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+e"))
							setbtnimage(self,"image/saveas.png")
							ضع_نص(T_RINGNOTEPAD_SAVEAS) # "احفظ As"
							عند_الضغط(Method(:احفظAs))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+p"))
							setbtnimage(self,"image/print.png")
							ضع_نص(T_RINGNOTEPAD_PRINTTOPDF) # "طباعة to PDF"
							عند_الضغط(Method(:طباعة))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+q"))
							setbtnimage(self,"image/closeapp.png")
							ضع_نص(T_RINGNOTEPAD_EXIT) # "Exit"
							setstatustip(T_RINGNOTEPAD_EXIT)
							عند_الضغط(Method(:خروج))
						}
						addaction(إجرائي)
					}
					subEdit {
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+z"))
							setbtnimage(self,"image/undo.png")
							ضع_نص(T_RINGNOTEPAD_UNDO) # "تراجع"
							عند_الضغط(Method(:تراجع))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+x"))
							setbtnimage(self,"image/cut.png")
							ضع_نص(T_RINGNOTEPAD_CUT) # "قص"
							عند_الضغط(Method(:قص))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+c"))
							setbtnimage(self,"image/copy.png")
							ضع_نص(T_RINGNOTEPAD_COPY) # "Copy"
							عند_الضغط(Method(:نسخ_النص))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+v"))
							setbtnimage(self,"image/paste.png")
							ضع_نص(T_RINGNOTEPAD_PASTE) # "لصق"
							عند_الضغط(Method(:لصق))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+i"))
							setbtnimage(self,"image/font.png")
							ضع_نص(T_RINGNOTEPAD_FONT) # "الخط"
							عند_الضغط(Method(:الخط))
						}
						addseparator()
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+t"))
							setbtnimage(self,"image/colors.png")
							ضع_نص(T_RINGNOTEPAD_TEXTCOLOR) # "Text Color"
							عند_الضغط(Method(:اختر_اللون))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+b"))
							setbtnimage(self,"image/colors.png")
							ضع_نص(T_RINGNOTEPAD_BACKCOLOR) # "Back Color"
							عند_الضغط(Method(:اختر_اللون2))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+h"))
							ضع_نص(T_RINGNOTEPAD_SETTABWIDTH) # "Set Tab Width"
							عند_الضغط(Method(:عرض_التبويب))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+g"))
							ضع_نص(T_RINGNOTEPAD_اذهب_الي_السطر) # "Go to line"
							عند_الضغط(Method(:انتقل_إلى))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+f"))
							setbtnimage(self,"image/search.png")
							ضع_نص(T_RINGNOTEPAD_FINDANDREPLACE) # "Find and استبدل"
							عند_الضغط(Method(:افتح_نافذة_البحث))
						}
						addaction(إجرائي)
						addseparator()
                        إجرائي = أعمل الإجراء(هذا.شاشتي) {
                            ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+i"))
                            ضع_نص(T_RINGNOTEPAD_INSERTTEXT) # "Insert Text"
                            عند_الضغط(Method(:افتح_نافذة_الإدراج))
                        }
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+L"))
							ضع_نص(T_RINGNOTEPAD_LOWERCASE) # "Lower case"
							عند_الضغط(Method(:lowerCase))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+U"))
							ضع_نص(T_RINGNOTEPAD_UPPERCASE) # "Upper case"
							عند_الضغط(Method(:upperCase))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+C"))
							ضع_نص(T_RINGNOTEPAD_CAPITALIZE) # "رسملة"
							عند_الضغط(Method(:capitalize))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+alt+C"))
							setbtnimage(self,"image/comment2.png")
							ضع_نص(T_RINGNOTEPAD_COMMENTLINES) # "Comment Lines"
							عند_الضغط(Method(:ضع_تعليقات_على_الأسطر))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+alt+B"))
							setbtnimage(self,"image/comment.png")
							ضع_نص(T_RINGNOTEPAD_COMMENTBLOCKOFLINES) # "Comment Block Of Lines"
							عند_الضغط(Method(:CommentBlockLines))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+alt+f"))
							setbtnimage(self,"image/search.png")
							ضع_نص(T_RINGNOTEPAD_FINDINFILES) # "Find in Files"
							عند_الضغط(Method(:افتح_البحث_في_الملفات))
						}
						addaction(إجرائي)
	
					}
					subView {

						subActivate = addmenu(T_RINGNOTEPAD_ACTIVATE) # "Activate"
						subActivate {	
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+p"))
								setbtnimage(self,"image/project.png")
								ضع_نص(T_RINGNOTEPAD_PROJECTFILES) # "Project Files"
								عند_الضغط(Method(:تفعيل_نافذة_المشروع))
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+s"))
								setbtnimage(self,"image/source.png")
								عند_الضغط(Method(:تفعيل_نافذة_الكود_المصدري))
								ضع_نص(T_RINGNOTEPAD_SOURCECODE) # "Source Code"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+w"))
								setbtnimage(self,"image/richtext.png")
								عند_الضغط(Method(:تفعيل_نافذة_متصفح_الويب))
								ضع_نص(T_RINGNOTEPAD_WEBBROWSER) # "Web Browser"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+f"))
								setbtnimage(self,"image/source.png")
								عند_الضغط(Method(:ActivateدالةtionsListWindow))
								ضع_نص(T_RINGNOTEPAD_دالةTIONSLIST) # "دالةtions List"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+c"))
								setbtnimage(self,"image/source.png")
								عند_الضغط(Method(:ActivateclassesListWindow))
								ضع_نص(t_ringnotepad_classeslist   ) # "قائمة الوحدات"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+o"))
								setbtnimage(self,"image/source.png")
								عند_الضغط(Method(:تفعيل_نافذة_الإخراج))
								ضع_نص(T_RINGNOTEPAD_OUTPUTWINDOW) # "Output Window"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("Alt+d"))
								setbtnimage(self,"image/formdesigner.png")
								عند_الضغط(Method(:تفعيل_نافذة_مصمم_النماذج))
								ضع_نص(T_RINGNOTEPAD_FORMDESIGNERWINDOW) # "Form Designer Window"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								setbtnimage(self,"image/open.png")
								ضع_إختصار(أعمل QKeySequence("Alt+l"))
								ضع_نص(T_RINGNOTEPAD_SELECTFILEOPTION) # "Select File"
								عند_الضغط(Method(:افتح_نافذة_اختيار_الملف))
							}
							addaction(إجرائي)
						}
						addseparator()

						subAppearance = addmenu(T_RINGNOTEPAD_APPEARANCE) # "Appearance"
						subAppearance {	
							هذا.oCheckAction1 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_المشروع)
								ضع_نص(T_RINGNOTEPAD_PROJECTFILES) # "Project Files"
								عند_الضغط(Method(:حالة_نافذة_المشروع))
							}
							addaction(هذا.oCheckAction1)
							addseparator()
							هذا.oCheckAction2 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_الكود_المصدري)
								عند_الضغط(Method(:حالة_نافذة_الكود_المصدري))
								ضع_نص(T_RINGNOTEPAD_SOURCECODE) # "Source Code"
							}
							addaction(هذا.oCheckAction2)
							addseparator()
							هذا.oCheckAction3 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_المتصفح)
								عند_الضغط(Method(:حالة_نافذة_متصفح_الويب))
								ضع_نص(T_RINGNOTEPAD_WEBBROWSER) # "Web Browser"
							}
							addaction(هذا.oCheckAction3)
							addseparator()
							هذا.oCheckAction4 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_قائمة_الدوال)
								عند_الضغط(Method(:دالةtionsListWindowStatus))
								ضع_نص(T_RINGNOTEPAD_دالةTIONSLIST) # "دالةtions List"
							}
							addaction(هذا.oCheckAction4)
							addseparator()
							هذا.oCheckAction5 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_قائمة_الوحدات)
								عند_الضغط(Method(:classesListWindowStatus))
								ضع_نص(t_ringnotepad_classeslist   ) # "قائمة الوحدات"
							}
							addaction(هذا.oCheckAction5)
							addseparator()
							هذا.oCheckAction6 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_نافذة_الإخراج)
								عند_الضغط(Method(:حالة_نافذة_الإخراج))
								ضع_نص(T_RINGNOTEPAD_OUTPUTWINDOW) # "Output Window"
							}
							addaction(هذا.oCheckAction6)
							addseparator()
							هذا.oCheckAction7 = أعمل الإجراء(هذا.شاشتي) {
								setCheckable(True)
								setChecked(هذا.إظهار_مصمم_النماذج)
								عند_الضغط(Method(:حالة_نافذة_مصمم_النماذج))
								ضع_نص(T_RINGNOTEPAD_FORMDESIGNERWINDOW) # "Form Designer Window"
							}
							addaction(هذا.oCheckAction7)
						}
						addseparator()
						subMode = addmenu(T_RINGNOTEPAD_MODE) # "Mode"
						subMode {
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+1"))
								عند_الضغط(Method("اضبط_الوضع(1)"))
								ضع_نص(T_RINGNOTEPAD_GENERAL) # "General"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+2"))
								عند_الضغط(Method("اضبط_الوضع(2)"))
								ضع_نص(T_RINGNOTEPAD_LEARNINGRINGEDITORDOCUMENTATION) # "Learning Ring (Editor + Documentation)"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+3"))
								عند_الضغط(Method("اضبط_الوضع(3)"))
								ضع_نص(T_RINGNOTEPAD_CODINGPROJECTFILEEDITOR) # "Coding (Project File + Editor)"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+4"))
								عند_الضغط(Method("اضبط_الوضع(4)"))
								ضع_نص(T_RINGNOTEPAD_CODINGALLWINDOWS) # "Coding (All Windows)"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+5"))
								عند_الضغط(Method("اضبط_الوضع(5)"))
								ضع_نص(T_RINGNOTEPAD_CODINGCODEEDITOR) # "Coding (Code Editor)"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+6"))
								عند_الضغط(Method("اضبط_الوضع(6)"))
								ضع_نص(T_RINGNOTEPAD_واجهة_الرسومياتDEVELOPMENTCODEEDITORFORMDESIGNER) # "واجهة_الرسوميات Development (Code Editor + Form Designer)")
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+7"))
								عند_الضغط(Method("اضبط_الوضع(7)"))
								ضع_نص(T_RINGNOTEPAD_WEBDEVELOPMENTCODEEDITORWEBBROWSER) # "Web Development (Code Editor + Web Browser)")
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+8"))
								عند_الضغط(Method("اضبط_الوضع(8)"))
								ضع_نص(T_RINGNOTEPAD_TESTINGPROJECTFILESCODEEDITOROUTPUTWINDOW) # "Testing (Project Files + Code Editor + Output Window)")
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+9"))
								عند_الضغط(Method("اضبط_الوضع(9)"))
								ضع_نص(T_RINGNOTEPAD_COMMONALLWINDOWSOUTPUTWINDOWINTHEBOTTOM) # "Common (All Windows + Output Window in the bottom)")
							}
							addaction(إجرائي)
						}
						subStyle = addmenu(T_RINGNOTEPAD_STYLE) # "Style"
						subStyle {
							setbtnimage(self,"image/colors.png")
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+W"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(0)"))
								ضع_نص(T_RINGNOTEPAD_WINDOWS) # "Windows"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+2"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(1)"))
								ضع_نص(T_RINGNOTEPAD_FUSIONWHITE) # "Fusion : White"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+3"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(2)"))
								ضع_نص(T_RINGNOTEPAD_FUSIONBLUE) # "Fusion : Blue"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+4"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(3)"))
								ضع_نص(T_RINGNOTEPAD_FUSIONBLACK) # "Fusion : Black"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+5"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(4)"))
								ضع_نص(T_RINGNOTEPAD_MODERN) # "Modern"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+6"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(5)"))
								ضع_نص(T_RINGNOTEPAD_MODERNBLACK) # "Modern : Black"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+7"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(6)"))
								ضع_نص(T_RINGNOTEPAD_MODERNBLACK2) # "Modern : Black 2"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+8"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(7)"))
								ضع_نص(T_RINGNOTEPAD_NOTEPADWHITE) # "Notepad : White"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+9"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(8)"))
								ضع_نص(T_RINGNOTEPAD_NOTEPADPURPLE) # "Notepad : Purple"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+A"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(9)"))
								ضع_نص(T_RINGNOTEPAD_NOTEPADDARKBLUE) # "Notepad : DarkBlue"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F7"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(10)"))
								ضع_نص(T_RINGNOTEPAD_NOTEPADBLACK) # "Notepad : Black"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F8"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(11)"))
								ضع_نص(T_RINGNOTEPAD_ART) # "Art"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F9"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(12)"))
								ضع_نص(T_RINGNOTEPAD_ART2) # "Art 2"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F10"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(13)"))
								ضع_نص(T_RINGNOTEPAD_ART3) # "Art 3"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F11"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(14)"))
								ضع_نص(T_RINGNOTEPAD_IMAGE) # "Image"
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F12"))
								عند_الضغط(Method("اضبط_لون_الأسلوب(15)"))
								ضع_نص(T_RINGNOTEPAD_IMAGE2) # "Image 2"
							}
							addaction(إجرائي)
						}
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							عند_الضغط(Method(:EditFullScreen))
							setbtnimage(self,"image/source.png")
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F1"))
							ضع_نص(T_RINGNOTEPAD_SOURCECODEFULLSCREEN) # "Source Code (Full Screen)"
						}
						addaction(إجرائي)
						addseparator()
					} 
					subProgram {
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+d"))
							setbtnimage(self,"image/debug.png")
							ضع_نص(T_RINGNOTEPAD_DEBUGRUNTHENWAIT) # "تصحيح (شغّل then wait!)"
							عند_الضغط(Method(:تصحيح))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+r"))
							setbtnimage(self,"image/run.png")
							ضع_نص(T_RINGNOTEPAD_RUN) # "شغّل"
							عند_الضغط(Method(:شغّل))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+F5"))
							setbtnimage(self,"image/rungui.png")
							ضع_نص(T_RINGNOTEPAD_RUNواجهة_الرسومياتAPPLICATIONNOCONSOLE) # "شغّل واجهة_الرسوميات Application (No Console)"
							عند_الضغط(Method(:شغّلNoConsole))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+F6"))
							setbtnimage(self,"image/web.png")
							ضع_نص(T_RINGNOTEPAD_RUNWEBAPPLICATIONOPENINBROWSER) # "شغّل Web Application (افتح In Browser)"
							عند_الضغط(Method(:شغّلInBrowser))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+M"))
							setbtnimage(self,"image/open.png")
							ضع_نص(T_RINGNOTEPAD_SETTHEMAINFILETOBETHECURRENTSOURCEFILE) # "Set the Main File to be the current source file"
							عند_الضغط(Method(:اضبط_الملف_الرئيسي))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+d"))
							setbtnimage(self,"image/debug.png")
							ضع_نص(T_RINGNOTEPAD_MAINFILEDEBUGRUNTHENWAIT) # "Main File : تصحيح (شغّل then wait!)"
							عند_الضغط(Method(:تصحيح_الملف_الرئيسي))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+r"))
							setbtnimage(self,"image/run.png")
							ضع_نص(T_RINGNOTEPAD_MAINFILERUN) # "Main File : شغّل"
							عند_الضغط(Method(:شغّل_الملف_الرئيسي))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F5"))
							setbtnimage(self,"image/rungui.png")
							ضع_نص(T_RINGNOTEPAD_MAINFILERUNواجهة_الرسومياتAPPLICATIONNOCONSOLE) # "Main File : شغّل واجهة_الرسوميات Application (No Console)"
							عند_الضغط(Method(:شغّلواجهة_الرسومياتMainFile))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("تحكم+إزاحة+F6"))
							setbtnimage(self,"image/web.png")
							ضع_نص(T_RINGNOTEPAD_MAINFILERUNWEBAPPLICATIONOPENINBROWSER) # "Main File : شغّل Web Application (افتح In Browser)"
							عند_الضغط(Method(:شغّل_الملف_الرئيسي_في_المتصفح))
						}
						addaction(إجرائي)
					}  
					subBrowser {
						من  x=1 إلى len(هذا.مصفوفة_روابط_المتصفح)
							item = هذا.مصفوفة_روابط_المتصفح[x]
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(item[1])
								عند_الضغط(Method(:رابط_المتصفح+"("+x+")"))
							}
							addaction(إجرائي)
							لو x != len(هذا.مصفوفة_روابط_المتصفح)
								addseparator()
							تم
						دور   
					}
					subTools {
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_FORMDESIGNER) # "Form Designer"
							عند_الضغط(Method(:افتحFormDesigner))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("Alt+R"))
							ضع_نص(T_RINGNOTEPAD_RINGREPLCONSOLE) # "RingREPL - Console"
							عند_الضغط(Method(:وحدة_تحكم_REPL))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_إختصار(أعمل QKeySequence("Alt+إزاحة+R"))
							ضع_نص(T_RINGNOTEPAD_RINGREPLواجهة_الرسوميات) # "RingREPL - واجهة_الرسوميات"
							عند_الضغط(Method(:REPLواجهة_الرسوميات))
						}
						addaction(إجرائي)
						addseparator()
						subOSTools = addmenu(T_RINGNOTEPAD_OPERATINGSYSTEMTOOLS) # "Operating System Tools"
						subOSTools {
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_TERMINALCOMMANDPROMPT) # "Terminal (Command Prompt)"
								ضع_إختصار(أعمل QKeySequence("Alt+إزاحة+T"))
								عند_الضغط(Method(:محطة_النظام))
							}
							addaction(إجرائي)
							addseparator()
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_FILESMANAGEREXPLORER) # "Files Manager (Explorer)"
								ضع_إختصار(أعمل QKeySequence("Alt+إزاحة+F"))
								عند_الضغط(Method(:مدير_ملفات_النظام))
							}
							addaction(إجرائي)
						}
					}
					subتوزيع {
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_GENERATERINGOBJECTFILE) # "Generate Ring Object File (*.ringo)"
							عند_الضغط(Method("توزيع(1)"))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEBUILDCONSOLEAPPLICATION) # "Ring2EXE (Build Console Application)"
							عند_الضغط(Method("توزيع(2)"))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEBUILDواجهة_الرسومياتAPPLICATION) # "Ring2EXE (Build واجهة_الرسوميات Application)"
							عند_الضغط(Method("توزيع(10)"))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEDISTRIBUTEAPPLICATIONUSEALLRUNTIME) # "Ring2EXE (توزيع Application - Use All شغّلtime)"
							عند_الضغط(Method("توزيع(3)"))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEDISTRIBUTEAPPLICATIONUSEALLRUNTIMEHIDECONSOLEWINDOW) "Ring2EXE (توزيع Application - Use All شغّلtime - Hide Console Window)"
							عند_الضغط(Method("توزيع(4)"))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEDISTRIBUTERINGQTAPPLICATION) # "Ring2EXE (توزيع RingQt Application)"
							عند_الضغط(Method("توزيع(5)"))
						}
						addaction(إجرائي)
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEDISTRIBUTERINGALLEGROGAME) # "Ring2EXE (توزيع RingAllegro Game)"
							عند_الضغط(Method("توزيع(6)"))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEDISTRIBUTELIGHTRINGQTAPPLICATION) # "Ring2EXE (توزيع Light RingQt Application - Using [QtCore, QtGui, QtWidgets])"
							عند_الضغط(Method("توزيع(9)"))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEPREPAREQTPROJECTDISTRIBUTEFORMOBILEDEVICES) # "Ring2EXE (Prepare Qt Project - توزيع من  Mobile Devices)")
							عند_الضغط(Method("توزيع(7)"))
						}
						addaction(إجرائي)
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_RING2EXEPREPAREQTPROJECTDISTRIBUTEFORWEBASSEMBLY) # "Ring2EXE (Prepare Qt Project - توزيع من  Web Browsers using WebAssembly)")
							عند_الضغط(Method("توزيع(8)"))
						}
						addaction(إجرائي)
					}
					subHelp {
						subHelpLF = addmenu(T_RINGNOTEPAD_LANGUAGEREFERENCE) # "اللغةuage Reference"
						subHelpLF {
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_CHMFILE) # "CHM File"
								عند_الضغط(Method(:افتح_CHM))
							}
							addaction(إجرائي)
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_PDFFILE) # "PDF File"
								عند_الضغط(Method(:افتح_PDF))
							}
							addaction(إجرائي)
						}
						addseparator()
						subHelpTools = addmenu(T_RINGNOTEPAD_DEVELOPMENTTOOLS) # "Development Tools"
						subHelpTools {
	
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_PROGRAMMINGLANGUAGE) # "Programming اللغةuage"
								عند_الضغط(Method(:اللغة))
							}
							addaction(إجرائي)
							إجرائي = أعمل الإجراء(هذا.شاشتي) {
								ضع_نص(T_RINGNOTEPAD_واجهة_الرسومياتLIBRARY) # "واجهة_الرسوميات Library"
								عند_الضغط(Method(:واجهة_الرسوميات))
							}
							addaction(إجرائي)
						}
						addseparator()
						إجرائي = أعمل الإجراء(هذا.شاشتي) {
							ضع_نص(T_RINGNOTEPAD_ABOUT) # "About"
							عند_الضغط(Method(:حول))
						}
						addaction(إجرائي)
					}
				}
				setmenubar(menu1)
		}

	دالة أنشئ_شريط_الحالة
		شاشتي {
			هذا.status1 = أعمل qstatusbar(هذا.شاشتي) {
				showmessage(T_RINGNOTEPAD_READY,0) # "Ready!"
			}
			setstatusbar(هذا.status1)
		}

	دالة StatusMessage cMsg
		status1.showmessage(cMsg,0)

	دالة أنشئ_ملفات_المشروع
		شاشتي {
			هذا.شجرة1 = أعمل تشجير(هذا.شاشتي) {
				ضع_النمط("font-size: 30")
				عند_الضغط(Method(:غيّر_الملف))
				عند_التنشيط(Method(:غيّر_الملف))
				ضع_مكان(0,0,200,400)
				أقل_عرض(floor(هذا.oDesktop.width()*هذا.oDesktop.nProjectFilesPer))
                		تغيير_المجلد(هذا.مجلد_البداية)
				oDir = أعمل QDir()
				هذا.مدير_الملفات = أعمل مدير_الملفات() {
					ضع_المسار(oDir.currentpath())
					امتدادات = أعمل qstringlist() {
						append("*.ring")
						append("*.rh")
						append("*.rform")
						append("*.txt")
						append("*.html")
						append("*.rhtml")
						append("*.css")
						append("*.js")
						append("*.xml")
						append("*.data")
						append("*.template")
						append("*.sh")
						append("*.bat")
						append("*.md")
						append("*.cf")
						append("*.qml")
						append("*.ini")
						append("*.qrc")
						append("*.رينج")
						append("*.ض")
					}
					ضع_الأمتدادات(امتدادات)
					setNameFilterDisables(false)
				}
				 setmodel(هذا.مدير_الملفات)
				myindex = هذا.مدير_الملفات.index(oDir.currentpath(),0)
				من  x = 1 إلى هذا.مدير_الملفات.العدد()
					hidecolumn(x)
				دور   
				setcurrentindex(myindex)
				setexpanded(myindex,true)
				header().hide()
				chdir(exefolder())
				هذا.عنوان_الموقع = هذا.احصل_على_رابط_المساعدة()
			}
			هذا.أداة_رسو_ملفات_المشروع = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.أداة_رسو_ملفات_المشروع)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(1)"))
				installEventFilter(myFilter)
				setGeometry(00,00,200,200)
				setwindowtitle(T_RINGNOTEPAD_PROJECTFILES) # "Project Files"
				setwidget(هذا.شجرة1)
			}
		}

	دالة أنشئ_الكود_المصدري
		شاشتي {
			oTabsFilter = أعمل qAllEvents(هذا.شاشتي) {
				setContextmenuEvent(Method(:قائمة_سياق_العلامات))
	                }

			هذا.وحدة_علامات_الملفات = أعمل علامات_التبويب(هذا.شاشتي) {
				ضع_ارتفاع_ثابت(35)
				ضع_تبويب_يغلق(1)
				إضافة_علامة_تبويب(أعمل رسم(),T_RINGNOTEPAD_NONAME) # "noname"
				عند_تغيير_تبويب(Method(:غيّر_علامة_الملف))
				عند_إغلاق_تبويب(Method(:أغلق_علامة_الملف))
				تثبيت_منقب(oTabsFilter)
			}

			لو T_RINGNOTEPAD_LAYOUTDIRECTION
				هذا.محرر_النصوص = أعمل محرر_الأكواد(هذا.شاشتي)  // RingNotepadQTextEdit
			لا 
				هذا.محرر_النصوص = أعمل محرر_الأكواد(هذا.شاشتي) 
			تم

			هذا.محرر_النصوص {
				setCursorPositionChangedEvent(Method(:تغير_موضع_المؤشر))
				عند_تغير_النص(Method(:تغير_النص))
				# Not supported by QTextEdit 
					setLineWrapMode(QTextEdit_NoWrap)
					setLineNumbersAreaColor(هذا.ألوان_البرنامج[:LineNumbersAreaColor])
					setLineNumbersAreلون_الخلفية_مصفوفة(هذا.ألوان_البرنامج[:LineNumbersAreلون_الخلفية_مصفوفة])
				هذا.oFilterTextEdit = أعمل qAllEvents(هذا.شاشتي)
				هذا.oFilterTextEdit.setkeypressevent(Method(:TextEditKeyPress))
				installEventFilter(هذا.oFilterTextEdit)
			}

			هذا.الإكمال_التلقائي()
			هذا.oACTimer = أعمل qtimer(هذا.شاشتي) {
				setinterval(5000)
				settimeoutevent(Method(:مؤقت_الإكمال_التلقائي))
				start()
			}

			هذا.ApplySyntaxColors()

			هذا.oTabsAndText = أعمل qWidget() {
				هذا.oLayoutTabsText = أعمل qVBoxlayout() {
					AddWidget(هذا.وحدة_علامات_الملفات)
					AddWidget(هذا.محرر_النصوص)
					setContentsMargins(0,0,0,0)
					setspacing(0)
				}
				setLayout(هذا.oLayoutTabsText)
			}
			هذا.أداة_رسو_الكود_المصدري = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.أداة_رسو_الكود_المصدري)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(2)"))
				installEventFilter(myFilter)
				setwidget(هذا.oTabsAndText)
				setwindowtitle(T_RINGNOTEPAD_SOURCECODE) # "Source Code"
				setminimumwidth(floor(هذا.oDesktop.width()*0.17))                                                     
			}
		}

	دالة ApplySyntaxColors 
		أعمل RingCodeHighLighter(هذا.محرر_النصوص.document() ) {
			لو ismethod(self,:setkeywordsbold) 
				setKeywordsbold(هذا.lKeywordsBold)
			تم
			لو len(T_RINGNOTEPAD_CUSTOMKEYWORDS)
				mykeywords = أعمل QStringList() {
					من  cKeyword في T_RINGNOTEPAD_CUSTOMKEYWORDS
						append("\b"+cKeyword+"\b")
					دور   
				}
				setCustomKeywords(mykeywords)
			تم
			setColors(
				هذا.ألوان_البرنامج[:SyntaxKeywordsColor],
				هذا.ألوان_البرنامج[:SyntaxوحدةNamesColor],
				هذا.ألوان_البرنامج[:SyntaxCommentsColor],
				هذا.ألوان_البرنامج[:SyntaxLiteralsColor],
				هذا.ألوان_البرنامج[:SyntaxدالةtionCallsColor]
			)
		}

	دالة أنشئ_متصفح_الويب
		شاشتي {
			هذا.oWebBrowser = أعمل qWidget() {
				setWindowFlags(Qt_SubWindow)
				oWBLabel = أعمل نص(هذا.شاشتي) {
					ضع_نص(T_RINGNOTEPAD_WEBSITE) # "Website: "
				}
				هذا.oWBText = أعمل منشور(هذا.شاشتي) {
					ضع_نص(هذا.عنوان_الموقع)
					عند_الإدخال(Method(:انتقل_ويب))
				}
				oWBGo = أعمل زر(هذا.شاشتي) {
					ضع_نص(T_RINGNOTEPAD_GO) # "Go"
					عند_الضغط(Method(:انتقل_ويب))
				}
				oWBBack = أعمل زر(هذا.شاشتي) {
					ضع_نص(T_RINGNOTEPAD_BACK) # "Back"
					عند_الضغط(Method(:عودة_ويب))
				}
				oWBLayout1 = أعمل qHBoxLayout() {
					addWidget(oWBLabel)
					addWidget(هذا.oWBText)
					addWidget(oWBGo)
					addWidget(oWBBack)
				}
				هذا.oWebView = أعمل qWebView(هذا.شاشتي) {
					loadpage(أعمل رابط(هذا.عنوان_الموقع))
				}
				oWBlayout2 = أعمل qVBoxLayout() {
					addLayout(oWBLayout1)
					addWidget(هذا.oWebView)
				}
				setLayout(oWBLayout2)
			}
			هذا.أداة_رسو_متصفح_الويب = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.أداة_رسو_متصفح_الويب)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(3)"))
				installEventFilter(myFilter)
				setwidget(هذا.oWebBrowser)
				setwindowtitle(T_RINGNOTEPAD_WEBBROWSER) # "Web Browser"
			}
		}

	دالة CreateدالةtionsList
		شاشتي {
			هذا.موقع_الدوال = []	
			هذا.قائمة_الدول = أعمل قائمة_العناصر(هذا.شاشتي) {
				setitemdoubleclickedEvent(Method(:Selectدالةtion))
				setitemactivatedEvent(Method(:Selectدالةtion))
			}
			هذا.قائمة_حوض_الدول = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.قائمة_حوض_الدول)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(4)"))
				installEventFilter(myFilter)
				setWidget(هذا.قائمة_الدول)
				setwindowtitle(T_RINGNOTEPAD_دالةTIONS) # "دالةtions"
			}
		}

	دالة CreateclassesList
		شاشتي {
			هذا.موقع_الوحدات = []	# Lines Numbers من  each وحدة
			هذا.قائمة_الوحدات = أعمل قائمة_العناصر(هذا.شاشتي) {
				setitemdoubleclickedEvent(Method(:Selectوحدة))
				setitemactivatedEvent(Method(:Selectوحدة))
			}
			هذا.قائمة_الأحوض = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.قائمة_الأحوض)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(5)"))
				installEventFilter(myFilter)
				setWidget(هذا.قائمة_الوحدات)
				setwindowtitle(t_ringnotepad_classes) # "الوحدات"
			}
		}

	دالة أنشئ_نافذة_الإخراج
		شاشتي {
			هذا.oProcess = NULL
			هذا.oOutputWindow = أعمل qWidget()
			oProcessLabel = أعمل نص(هذا.oOutputWindow) {
				ضع_نص(T_RINGNOTEPAD_INPUT) # "Input :"
			}
			هذا.oProcessText = أعمل qlineEdit(هذا.oOutputWindow) {
				setreturnpressedevent(Method(:أرسل_بيانات_العملية))
			}
			oProcessbtnSend = أعمل زر(هذا.oOutputWindow) {
				ضع_نص(T_RINGNOTEPAD_SEND) # "Send"
				عند_الضغط(Method(:أرسل_بيانات_العملية))
			}
			oClearbtn = أعمل زر(هذا.oOutputWindow) {
				settooltip(T_RINGNOTEPAD_CLEAROUTPUTSTOPRUNNINGPROGRAM) # "Clear output/Stop running program"
				setbtnimage(self, مسار_البرنامج+"/image/pause.png")
				setmaximumwidth(100)
				عند_الضغط(Method(:امسح_العملية))
			}
			oProcessLayout1 = أعمل qhboxlayout() {
				AddWidget(oProcessLabel)
				AddWidget(هذا.oProcessText)
				Addwidget(oProcessbtnSend)
                		Addwidget(oClearbtn)
			}
			هذا.oProcessEditbox = أعمل QPlaintextedit(هذا.oOutputWindow)  {
				لو T_RINGNOTEPAD_LAYOUTDIRECTION
					document().setdefaulttextoption(أعمل qtextoption(Qt_AlignRight))
				تم
			}
			oProcessLayout2 = أعمل qvboxlayout() {
				addWidget(هذا.oProcesseditbox)
				addlayout(oProcesslayout1)
			}
			هذا.oOutputWindow.setlayout(oProcessLayout2)
			هذا.أداة_رسو_نافذة_الإخراج = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.أداة_رسو_نافذة_الإخراج)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(6)"))
				installEventFilter(myFilter)
				setwidget( هذا.oOutputWindow )
				setwindowtitle(T_RINGNOTEPAD_OUTPUT) # "Output"
			}
			
		}

	دالة أنشئ_مصمم_النماذج
		شاشتي {
			هذا.أداة_رسو_مصمم_النماذج = أعمل حوض(هذا.شاشتي,0) {
				myFilter = أعمل qAllEvents(هذا.أداة_رسو_مصمم_النماذج)
				myFilter.setCloseEvent(Method("أغلق_النافذة_القابلة_للرسو(7)"))
				installEventFilter(myFilter)
				setwindowtitle(T_RINGNOTEPAD_FORMDESIGNER) # "Form Designer"
			}
			هذا.رسو_مصمم_النماذج()
		}

	دالة جهز_نوافذ_قابلة_للرسو
		شاشتي {
			adddockwidget(Qt_LeftDockWidgetArea,هذا.أداة_رسو_ملفات_المشروع,1)
			adddockwidget(Qt_RightDockWidgetArea,هذا.أداة_رسو_الكود_المصدري,2)
			adddockwidget(Qt_RightDockWidgetArea,هذا.قائمة_حوض_الدول,1)
			adddockwidget(Qt_RightDockWidgetArea,هذا.قائمة_الأحوض,1)
			adddockwidget(Qt_RightDockWidgetArea,هذا.أداة_رسو_متصفح_الويب,1)
			adddockwidget(Qt_BottomDockWidgetArea,هذا.أداة_رسو_نافذة_الإخراج,1)
			// adddockwidget(Qt_RightDockWidgetArea,هذا.أداة_رسو_مصمم_النماذج,1)
			هذا.شاشتي {
				tabifydockwidget(هذا.قائمة_حوض_الدول,هذا.قائمة_الأحوض)
				tabifydockwidget(هذا.قائمة_حوض_الدول,هذا.أداة_رسو_نافذة_الإخراج)
				tabifydockwidget(هذا.أداة_رسو_الكود_المصدري,هذا.أداة_رسو_مصمم_النماذج)
				tabifydockwidget(هذا.أداة_رسو_الكود_المصدري,هذا.أداة_رسو_متصفح_الويب)
			}
			هذا.أداة_رسو_الكود_المصدري.raise()
			هذا.قائمة_حوض_الدول.raise()
		}

	دالة الإعلاق()
	
		احفظ_الإعدادات()
		تطبيق_ض.Quit()

	دالة EditFullScreen
		لو lEditboxFullScreen 
			أداة_رسو_الكود_المصدري { show() raise() }
			محرر_النصوص.setParent(oTabsAndText)
			oLayoutTabsText.AddWidget(محرر_النصوص)
			محرر_النصوص { show() setfocus(7) }
			هذا.شاشتي.show() 
			تفعيل_نافذة_الكود_المصدري()
		لا 
			أداة_رسو_الكود_المصدري.hide()
			محرر_النصوص { 
				setParent(NULL)
				showfullscreen()
				setfocus(7)
			}
			هذا.شاشتي.hide()
		تم
		lEditboxFullScreen = ! lEditboxFullScreen 
// عند الكتابة
	دالة TextEditKeyPress
		nKeyCode  = هذا.oFilterTextEdit.getkeycode()
		nModلوier = هذا.oFilterTextEdit.getModifiers()
		K_تحكم    = 67108864

		# Check تحكم+إزاحة+F1
		لو lEditboxFullScreen 
			لو nKeyCode = Qt_Key_Escape
				EditFullScreen()
				مرر
			but nModلوier = K_تحكم 
				لو nKeyCode = Qt_Key_G 
					GoTo()
					مرر
				but nKeyCode = Qt_Key_F
					افتح_نافذة_البحث()
					مرر
				but nKeyCode = Qt_Key_H
					عرض_التبويب()
					مرر
				تم 			
			تم
		تم
		هذا.oFilterTextEdit.setEventoutput(False)


وحدة RingNotepadQTextEdit < QTextEdit 

	دالة غرة oParent 
		super.غرة(oParent) 
		مرر self

	دالة setLineWrapMode p1
	دالة setLineNumbersAreaColor p1
	دالة setLineNumbersAreلون_الخلفية_مصفوفة p1
	دالة setCompleter p1

وحدة RNoteDesktop

	oDeskWidget = أعمل QDesktopWidget()
	nDeskWidgetWidth  = oDeskWidget.width()
	nDeskWidgetHeight = oDeskWidget.height()

	لو nDeskWidgetWidth >= 1920
		nProjectFilesPer = 0.2
	لا 
		nProjectFilesPer = 0.26
	تم

	دالة width 
		مرر min(1920,nDeskWidgetWidth)

	دالة height 
		مرر min(1080,nDeskWidgetHeight)
