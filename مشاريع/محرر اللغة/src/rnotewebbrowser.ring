وحدة RNoteWebBrowser

	دالة انتقل_ويب
		عنوان_الموقع = oWBText.text()
		لو تصغير(يسار(عنوان_الموقع,4)) != "http" && 
		   تصغير(يسار(عنوان_الموقع,5)) != "file:"
			عنوان_الموقع = "http://" + عنوان_الموقع
		تم
		oWebView.LoadPage( أعمل رابط( عنوان_الموقع ) )

	دالة عودة_ويب
		oWebView.Back()

	دالة اضبط_موقع_الويب
		oWebView { loadpage(أعمل رابط(هذا.عنوان_الموقع)) }
		oWBText  { setText(هذا.عنوان_الموقع) }

	دالة رابط_المتصفح x
		cLink = مصفوفة_روابط_المتصفح[x][2]
		oWebView { loadpage(أعمل رابط(cLink)) }
		oWBText  { setText(cLink) }
		أداة_رسو_متصفح_الويب.Show()
		أداة_رسو_متصفح_الويب.raise()
