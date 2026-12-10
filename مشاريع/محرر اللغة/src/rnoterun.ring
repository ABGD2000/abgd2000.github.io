# The Ring Notepad Application (RNote)
# Author : Mahmoud Fayed <msfclipper@yahoo.com>

وحدة RNoteشغّل

	دالة تصحيحOperation اسم_الملف_النشط
		cDir = CurrentDir()
		chdir(exefolder())
		cFileName = ترميز_اسم_الملف(اسم_الملف_النشط)
		لو ملف_دفعي(cFileName)
			cCode = شغّلBatchFile(cFileName)
		لا 
			لو iswindows()
				cCode = 'start '+مسار_البرنامج+'batch\run "' + cFileName + '"' + nl
			إذا isMacOSX()
                                cCode = 'osascript -e ' + char(39) + 'tell app "Terminal" to do script "'+مسار_البرنامج+'batch/run.sh ' + JustFilePath(cFileName) + ' ' + JustFileName(cFileName) + char(34) + char(39) + nl
                        لا
                                cCode = "x-terminal-emulator -e "+مسار_البرنامج+'batch/run.sh ' + JustFilePath(cFileName) + ' ' + JustFileName(cFileName) + nl
			تم
		تم
		system(cCode)
		chdir(cDir)

	دالة شغّلOperation اسم_الملف_النشط
		cDir = CurrentDir()
		chdir(exefolder())
		cFileName = ترميز_اسم_الملف(اسم_الملف_النشط)
		لو ملف_دفعي(cFileName)
			cCode = شغّلBatchFile(cFileName)		
		لا 
			لو iswindows()
				cCode = 'start '+مسار_البرنامج+'batch\run2 "' + cFileName + '"' + nl
			إذا isMacOSX()
                                cCode = 'osascript -e ' + char(39) + 'tell app "Terminal" to do script "'+مسار_البرنامج+'batch/run2.sh ' + JustFilePath(cFileName) + ' ' + JustFileName(cFileName) + char(34) + char(39) + nl
                        لا
                                cCode = "x-terminal-emulator -e "+مسار_البرنامج+'batch/run2.sh ' + JustFilePath(cFileName) + ' ' + JustFileName(cFileName) + nl
			تم
		تم
		system(cCode)
		chdir(cDir)

	دالة شغّلواجهة_الرسومياتOperation اسم_الملف_النشط
		oProcessEditbox.setplaintext("")
		cDir = CurrentDir()
		chdir(JustFilePath(اسم_الملف_النشط))
		لو ملف_دفعي(اسم_الملف_النشط)
			cCode = شغّلBatchFile(اسم_الملف_النشط)
			oProcess = عملية_التشغيل(cCode,"",cاحصل_على_بيانات_العملية)
		لا 
			oProcess = عملية_التشغيل(ملف_ض_التنفيذي,اسم_الملف_النشط,cاحصل_على_بيانات_العملية)
		تم
		chdir(cDir)

	دالة شغّلWebApplication cFile
		cFileName = ترميز_اسم_الملف(cFile)
		لو isWindows() 
			لو cWebApplicationFolder != JustFilePath(cFileName)
				cWebApplicationFolder = JustFilePath(cFileName)
				أعمل ServerPrepare { 
					setApplicationPath(هذا.cWebApplicationFolder)
					PrepareConfigurationFile() 
					cServerExe = getserverExeFile()
				}	
				oProcess = عملية_التشغيل(مسار_البرنامج + "batch\killwebserver.bat","",cاحصل_على_بيانات_العملية)			
				oProcess.waitForFinished(3000)
				oWebServerProcess = عملية_التشغيل(cServerEXE,"",cاحصل_على_بيانات_العملية)			
				sleep(3)
				oProcessEditbox.setplaintext("")
			تم
			أعمل خدمات_سطح_المكتب {
				فتح_الرابط(أعمل رابط("http://localhost:8080/"+JustFileName(cFile)))
			}
		لا
                        apacheConfigPath = مسار_البرنامج+ "batch/apache_config/"
                        lastشغّلPathFile = apacheConfigPath + "lastrundirpath.txt"
                        لو fexists(lastشغّلPathFile)
                                lastشغّلPath = substr(read(lastشغّلPathFile),nl , "")
                        لا
                                lastشغّلPath = ""
                        تم
                        cAppDir = JustFilePath(cFileName)
                        لو len(lastشغّلPath) = 0 || Substr(cAppDir, lastشغّلPath) = 0
                                apacheConfigTxt = read(apacheConfigPath + "webapp.conf.bak")
                                apacheConfigTxt = substr(apacheConfigTxt, "#{RingWebAppPath}", cAppDir)
                                apacheConfigTxt = substr(apacheConfigTxt, "#{RingApacheConfigDir}", apacheConfigPath)
                                write(apacheConfigPath + "ringwebapp.local.conf", apacheConfigTxt)
                                لو isMacOSX()
                                        system('osascript -e ' + char(39) + 'tell app "Terminal" to do script "'+مسار_البرنامج+'batch/apache_config/setwebappconf.sh ' + apacheConfigPath + ' ' + cAppDir + char(34) + char(39))
                                لا
                                        system("x-terminal-emulator -e "+مسار_البرنامج+ "batch/apache_config/setwebappconf.sh " + apacheConfigPath + " " + cAppDir)
                                تم
                                مرر
                        لا
                                cAppDir = lastشغّلPath
                        تم
			cWebURL = substr(cFileName, cAppDir, "")
			أعمل خدمات_سطح_المكتب {
				افتحURL(أعمل qURL("http://ringwebapp.local:8060/"+ cWebURL))
			}
		تم

	دالة ملف_دفعي cFile 
		لو يمين(تصغير(تقليم(cFile)),4) = ".bat" || 
			يمين(تصغير(تقليم(cFile)),3) = ".sh"
			مرر True 
		تم
		مرر False 

	دالة شغّلBatchFile cFile
		لو iswindows()
			chdir(JustFilePath(cFile))
			cCode = cFile
		لا
			cCode = 'cd $(dirname "'+cFile+'") ; ' + './' + cFile +  nl
		تم
		مرر cCode 
