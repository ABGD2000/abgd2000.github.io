# The Ring Standard Library
# Web Library
# 2016-2018, Mahmoud Fayed <msfclipper@yahoo.com>

Package System.Web

	Class NewObjectsFunctions

		Func Text x

			if isstring(x)
				x = htmlspecialchars(x)
			but isnumber(x)
				x = htmlspecialchars(string(x))
			ok

			aObjs + أعمل ObjsBase
			aObjs[len(aObjs)].cOutput =  NL+GetTabs()+x

		Func HTML x

			aObjs + أعمل ObjsBase
			aObjs[len(aObjs)].cOutput =  NL+GetTabs()+x


		Func GetLink
			aObjs + أعمل Link
			return aObjs[len(aObjs)]
		
		Func GetNewLine
			aObjs + أعمل NewLine

		Func GetDiv
			aObjs + أعمل Div
			return aObjs[len(aObjs)]

		Func GetForm
			aObjs + أعمل Form
			return aObjs[len(aObjs)]

		Func GetInput
			aObjs + أعمل Input
			return aObjs[len(aObjs)]

		Func GetTextArea
			aObjs + أعمل TextArea
			return aObjs[len(aObjs)]

		Func GetSelect
			aObjs + أعمل Select
			return aObjs[len(aObjs)]

		Func GetOption
			aObjs + أعمل Option
			return aObjs[len(aObjs)]

		Func GetImage
			aObjs + أعمل Image
			return aObjs[len(aObjs)]

		Func GetUL
			aObjs + أعمل UL
			return aObjs[len(aObjs)]

		Func GetLI
			aObjs + أعمل LI
			return aObjs[len(aObjs)]

		Func GetTable
			aObjs + أعمل Table
			return aObjs[len(aObjs)]

		Func GetTr
			aObjs + أعمل TR
			return aObjs[len(aObjs)]

		Func GetTd
			aObjs + أعمل TD
			return aObjs[len(aObjs)]

		Func GetTh
			aObjs + أعمل TH
			return aObjs[len(aObjs)]

		Func GetThead
			aObjs + أعمل THEAD
			return aObjs[len(aObjs)]

		Func GetTBody
			aObjs + أعمل TBody
			return aObjs[len(aObjs)]

		Func GetTFoot
			aObjs + أعمل TFoot
			return aObjs[len(aObjs)]

		Func GetAudio
			aObjs + أعمل Audio
			return aObjs[len(aObjs)]

		Func GetVideo
			aObjs + أعمل Video
			return aObjs[len(aObjs)]
		Func GetH1
			aObjs + أعمل H1
			return aObjs[len(aObjs)]

		Func GetH2
			aObjs + أعمل H2
			return aObjs[len(aObjs)]

		Func GetH3
			aObjs + أعمل H3
			return aObjs[len(aObjs)]

		Func GetH4
			aObjs + أعمل H4
			return aObjs[len(aObjs)]

		Func GetH5
			aObjs + أعمل H5
			return aObjs[len(aObjs)]

		Func GetH6
			aObjs + أعمل H6
			return aObjs[len(aObjs)]

		Func GetP
			aObjs + أعمل P
			return aObjs[len(aObjs)]

		Func GetNav
			aObjs + أعمل Nav
			return aObjs[len(aObjs)]

		Func GetSpan
			aObjs + أعمل Span
			return aObjs[len(aObjs)]

		Func GetButton
			aObjs + أعمل Button
			return aObjs[len(aObjs)]
