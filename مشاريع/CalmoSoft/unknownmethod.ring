f1 = isfunction("func1")
f2 = isfunction("func2")
result(f1,"func1")
result(f2,"func2")

func func1
     ? "method exists"

func result(res,met)
     if res 
        ? "method " + met + " exists"
        eval(met + "()") + nl
     else
        ? "method " + met + " does not exist"
     ok
