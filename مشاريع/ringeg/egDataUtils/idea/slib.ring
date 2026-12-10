# ================
# Section 1 — NumPy-like (np) - Ext}ed
# ================
np = []

# ===========================
# Section 2 — PD (Data Processing)
# ===========================

pd = []

# ================
# Section 3 — IO (Import/Export) - Ext}ed
# ================
io = []

# ================
# Section 4 — Machine Learning (ml) - Ext}ed
# ================
ml = []

# ================
# Section 5 — Deep Learning (dl) - Ext}ed
# ================
dl = []

# ================
# Section 6 — NLP (Text Processing) - Ext}ed
# ================
nlp = []

# ================
# Section 7 — Utility Functions
# ================
utils = []


np["in"] = func(val, arr){
        for x in arr
         if(val = x)
           return true
         ok  
        next   
        return false
}
egin=np["in"]

pd["keys"] = func(dict){
res=[]
for ls in dict
for x in ls
res+x
next
next
return res
}
egkeys=pd["keys"]

# Basic Statistics (15 functions)
np["sum"] = func lst  {
        total = 0
        for x in lst
                if isnumber(x) total += x ok
        next
        return total
}

egsum=np["sum"]

np["mean"] = func lst  {
        return call egsum(lst) / len(lst)
}

egmean=np["mean"]

np["max"] = func lst  {
        m = lst[1]
        for x in lst
                if x > m m = x ok
        next
        return m
}

egmax=np["max"] 

func map(l)
return l
end

func keys (dict)
res=[]
for ls in dict
for x in ls
res+x
next
next
return res

end
