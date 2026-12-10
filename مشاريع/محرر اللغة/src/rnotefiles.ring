# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

# تحميل Ring Notepad Files 
	تحميل "rnotebase.ring"
	تحميل "rnotecontroller.ring"
	تحميل "rnotemainwindow.ring"
	تحميل "rnotefilestabs.ring"
	تحميل "rnotemode.ring"
	تحميل "rnotestyle.ring"
	تحميل "rnoteautocomplete.ring"
	تحميل "rnotelists.ring"
	تحميل "rnotefind.ring"
	تحميل "rnotegoto.ring"
	تحميل "rnotetabwidth.ring"
	تحميل "rnotesettings.ring"
	تحميل "rnoteactivefolder.ring"
	تحميل "rnoteactivefile.ring"
	تحميل "rnotefindinfiles.ring"
	تحميل "rnotewebbrowser.ring"
	تحميل "rnotefilemenu.ring"
	تحميل "rnoteeditmenu.ring"
	تحميل "rnoteviewmenu.ring"
	تحميل "rnoteprogrammenu.ring"
	تحميل "rnotetools.ring"
	تحميل "rnotedistribute.ring"
	تحميل "rnotehelp.ring"
	تحميل "rnotemainfiletoolbar.ring"
	تحميل "rnoteoutputwindow.ring"
	تحميل "rnoteformdesigner.ring"
	تحميل "rnotetreeviewevents.ring"
	تحميل "rnoteeditorevents.ring"
	تحميل "rnoterun.ring"
	تحميل "rnoteinserttext.ring"
	تحميل "rnoteselectfile.ring"

# Merge Classes 
	من  cClass في   [
		:RNoteMainWindow,
		:منظم_علامات_الملفات,
		:RNoteMode,
		:RNoteStyle,
		:وحدة_الإكمال_التلقائي,
		:RNoteLists,
		:RNoteFind,
		:RNoteانتقل_إلى,
		:RNoteعرض_التبويب,
		:RNoteSettings,
		:وحدة_المجلد_النشط,
		:دفتر_الملف_النشط,
		:RNoteFindInFiles,
		:RNoteWebBrowser,
		:RNoteFileMenu,
		:RNoteEditMenu,
		:RNoteViewMenu,
		:RNoteProgramMenu,
		:RNoteTools,
		:RNoteتوزيع,
		:RNoteHelp,
		:RNoteMainFileToolbar,
		:RNoteOutputWindow,
		:RNoteFormDesigner,
		:RNoteTreeViewEvents,
		:RNoteEditorEvents,
		:RNoteشغّل,
		:RNoteInsertText,
		:RNoteSelectFile
	]
	            حل
			mergemethods(:RNoteController,cClass)
		  فشل
		  شوف :أخطاء +" " + :تسجيل_الوحدات + "  " +  cClass + سطر
		  فل 	
	دور   
