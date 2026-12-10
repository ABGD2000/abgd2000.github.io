oInsert 	    = NULL
templateList 	= NULL

تحميل "templates.ring"

وحدة RNoteInsertText

	دالة افتح_نافذة_الإدراج

		oInsert = أعمل QWidget() {
			setwindowtitle(T_RINGNOTEPAD_INSERTTEXT) # "Insert Text"
			resize(400,350)
			setwindowflags(Qt_WindowStaysOnTopHint)


			templateLabel = أعمل QLabel(oInsert) {
				setGeometry(50,30,100,20)
				settext(T_RINGNOTEPAD_INSERTTEXTCOLON) # "Insert Text : "
			}
          
			templateList = أعمل قائمة_العناصر(oInsert) {
				setGeometry(150,30,200,200)
				من aCodeTemplate في aCodeTemplates
					addItem(aCodeTemplate[1])
				دور	
				templateList.setitemactivatedEvent(Method(:أدرج_النص))
			}
 
			زر_تم = أعمل الزر(oInsert,نص_زر_تم) {
				setgeometry(180,250,50,50)
				
				setClickEvent(Method(:أدرج_النص))
			}

			BtnCancel = أعمل qpushbutton(oInsert) {
				setgeometry(250,250,50,50)
				setText(T_RINGNOTEPAD_INSERTTEXTCANCEL)
				setClickEvent(Method(:إلغاء))
			}

			oInsertLayout1 = أعمل qVBoxlayout() {
				AddWidget(templateLabel)
				AddWidget(templateList)
			}

			oInsertLayout2 = أعمل qVBoxlayout() {
				AddWidget(زر_تم)
				AddWidget(BtnCancel)
			}

			LayoutButtonMain = أعمل QHBoxLayout()			
			LayoutButtonMain.AddLayout(oInsertLayout1)
			LayoutButtonMain.AddLayout(oInsertLayout2)

			setLayout(LayoutButtonMain)
			setwindowflags(Qt_CustomizeWindowHint | Qt_WindowTitleHint) 
			show()

		}

       دالة إدرج_نص

		nr = templateList.currentRow()+1
		_الدالة = aCodeTemplates[nr][2]
		output = call _الدالة()
		محرر_النصوص.textcursor().أدرج_النص(output)

	دالة الغاء

		oInsert.close()
