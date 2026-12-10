check(:func1) check(:func2)
 
func func1
     ? "Message from function: func1"
 
func check cFuncName
     if isFunction(cFuncName)
        ? "Function " + cFuncName + " exists"
        call cFuncName()
     else
        ? "Function " + cFuncName + " does not exist"
     ok
