load "stdlibcore.ring"
# ==========================================
#  Load, access and save .vec vector files
# ==========================================
vec=loadVecFile("simple_quran.vec")
see vec[:من]
func Readln f
res=null
c=""
while c!= nl &&  not feof(f) 
 res += c
 c=Fgetc(f)
end 
 return res 
end 
func loadVecFile(filename)
        vectordata = []

        f = fopen(filename , "r")
        c=0
        linenum=0
        while not feof(f) 
                line = (Readln(f))
                linenum++
                if line =""               see "" continue ok
                if linenum = 1 continue ok
                if substr(line,1,4) = "</s>" || substr(line,1,5) = "</ك>"  # skip header lines if needed
                continue
                ok
                
                // parts = line
                parts = split(line, " ")
                
                
                word = parts[1]
                vec  = []

                for i = 2 to len(parts)
                        add(vec, number(parts[i]))
                next
                
                vectordata[word] = vec
                
                
               if linenum=3 see vec   ok
        end

        fclose(f)
        return vectordata
end

# ----------------------------------------------------------

func getVector(data, word)
        for item in data
                if item["word"] = word
                        return item["vec"]
                ok
        next
        return []
end

# ----------------------------------------------------------

func updateVector(data, word, newvec)
        for item in data
                if item["word"] = word
                        item["vec"] = newvec
                        return true
                ok
        next
        return false
end

# ----------------------------------------------------------

func saveVecFile(filename, data)
        f = fopen(filename , "w")

        for item in data
                word = item["word"]
                vec  = item["vec"]

                line = word
                for v in vec
                        line += " " + string(v)
                next
                fwrite(f, line + nl)
        next

        fclose(f)
end
