load "../../bin/load/xlsxlib.eg.ring"

cFileName = substr(filename(),".ring",".xlsx")
أسم_الملف = substr(filename(),".ring",".eg.xlsx")
? "Generate File: " + cFileName

new ExcelWriter() {
	addSheet("Data")
	setCell(1, 1, "Hello")
	setCell(1, 2, "World")
	setCell(2, 1, 2026)
	save(cFileName)
}

كاتب= new كاتب_إكسل() 

كاتب{
	إضافة_ورقة("بيانات")
	تعيين_خلية(1, 1, "أهلا")
	تعيين_خلية(1, 2, "بالعام")
	تعيين_خلية(2, 1, 2026)
	يحفظ(أسم_الملف)
}
