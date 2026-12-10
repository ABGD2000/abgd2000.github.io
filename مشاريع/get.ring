o1 = new point { x=10 y=20 z=30 

}
addmethod(o1,"get"+"x", func { eval("tx()")} ) 

o1.getx()


o=new x
n="t"
addmethod(o,"getSword",func { eval("t$word()")} )


o.get$word()

func define_func(o,n)
for attr in attributes(o)
see ismethod(o,n+attr) + nl
if ismethod(o,n+attr)
see "get"+attr + nl
   o.at=attr
addmethod(o,"getSword",func { eval(" t$word()")} )
ok
next
end
class x
n="t"
at=""
func init 

$word
func t$word
see "thing!"+ nl
end
class point
x y z 
func tx()  see x + nl + y + nl + z + nl end 
end
