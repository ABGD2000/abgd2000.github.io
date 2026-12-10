# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

# تحميل Ring Notepad
تحميل "rnote.ring"

# تحميل Translation Files
تحميل "translation/arabic.ring"
تحميل "src/templates.ring"
تحميل "../formdesigner/translation/arabic.ring"

# Support RightToLeft() function
تحميل "winlib.ring"

# Open the Environment 
لو isMainSourceFile() 
	# Create the Ring Notepad Object
	Open_WindowNoShow(:RNoteController)
تم
