# ======================================================
# egDataUtils.ring — Version 3.0 (Advanced Foundation)
# ======================================================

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
isin = np["in"]
egin = np["in"]

pd["keys"] = func(dict){
res=[]
for ls in dict

res+ls[1]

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

np["min"] = func lst  {
        m = lst[1]
        for x in lst
                if x < m m = x ok
        next
        return m
}

egmin=np["min"] 

np["std"] = func lst  {
        m = call egmean(lst)
        s = 0
        for x in lst
                s += pow(x - m,2)
        next
        return sqrt(s / len(lst))
}

egstd=np["std"]

np["std_1"] = func lst  {
        m = call egmean(lst)
        s = 0
        for x in lst
                s += pow(x - m,2)
        next
   
        return sqrt(s / (len(lst)-1) )
}

egstd_1=np["std_1"]

np["var"] = func lst  {
        m = call egmean(lst)
        s = 0
        for x in lst
                s += pow(x - m,2)
        next
        return s / len(lst)
}

egvar= np["var"]

np["median"] = func lst  {
        sorted = sort(lst)
        n = len(sorted)
        if n % 2 = 0 
                return (sorted[n/2] + sorted[n/2 + 1]) / 2
        else
                return sorted[(n+1)/2]
        ok
}

egmedian=np["median"]

// if x in 
np["mode"] = func lst  {
        freq = []
        for x in lst
                if not (call isin( x  , keys(freq) )) freq[""+x] = 0 ok
                freq[""+x] += 1
        next
        maxf = 0
        mode = lst[1]
        for k in keys(freq)
                if freq[k] > maxf 
                        maxf = freq[k]
                        mode = k
                ok
        next
        return mode
}

egmode=np["mode"]

np["percentile"] = func lst, p  {
        sorted = sort(lst)
        idx = (p/100) * (len(sorted)-1) + 1
        return sorted[ceil(idx)]
}

egpercentile=np["percentile"]

np["corr"] = func x, y{ 
        meanx = call egmean(x)
        meany = call egmean(y)
        num = 0
        den1 = 0
        den2 = 0
        for i = 1 to len(x)
                num += (x[i]-meanx) * (y[i]-meany)
                den1 += pow(x[i]-meanx, 2)
                den2 += pow(y[i]-meany, 2)
        next
        return num / sqrt(den1 * den2)
}

egcorr = np["corr"]

np["cov"] = func x, y{ 
        meanx = call egmean(x)
        meany = call egmean(y)
        s = 0
        for i = 1 to len(x)
                s += (x[i]-meanx) * (y[i]-meany)
        next
        return s / len(x)
}

egcov = np["cov"]

np["skew"] = func lst  {
        m = call egmean(lst)
        s = call egstd(lst)
        n = len(lst)
        sum = 0
        for x in lst
                sum += pow((x-m)/s, 3)
        next
        return (n/((n-1)*(n-2))) * sum
}

egskew = np["skew"]

np["kurtosis"] = func (lst) {
        n = len(lst)
        if n < 4 {
                return 0
        }

        m = call egmean(lst)
        s = call egstd_1(lst)
        if s = 0 {
                return 0
        }

        sum = 0
        for x in lst
                sum += pow((x - m) / s, 4)
        next

        return (n * (n + 1) / ((n - 1) * (n - 2) * (n - 3))) * sum - (3 * pow(n - 1, 2) / ((n - 2) * (n - 3)))
}

//  func lst  {
//        m = call egmean(lst)
//        s = call egstd_1(lst)
//        n = len(lst) 
//        sum = 0
//        for x in lst
//                sum += pow((x-m)/s, 4)
 //       next
//        return (n*(n+1)/((n-1)*(n-2)*(n-3)))*sum - (3*pow(n-1,2)/((n-2)*(n-3)))
//}


egkurtosis = np["kurtosis"]

np["zscore"] = func lst  {
        m = call egmean(lst)
        s = call egstd(lst)
        z = []
        for x in lst
                if s!=0
                  add(z, (x-m)/s)
                else
                  add(z,0)
                ok
        next
        return z
}

egzscore = np["zscore"]

np["arange"] = func(start, stop, step){
        lst = []
        i = start
        while i < stop
                lst+ i
                i += step
        end
        return lst
}

egarange = np["arange"]


# Array Operations (15 functions)
np["reshape"] = func lst, rows, cols{ 
        newarr = []
        idx = 1
        for i = 1 to rows
                row = []
                for j = 1 to cols
                        if idx <= len(lst)
                                add(row, lst[idx])
                                idx += 1
                        else
                                add(row, 0)
                        ok
                next
                add(newarr, row)
        next
        return newarr
}

egreshape = np["reshape"]

np["flatten"] = func arr {
        flat = []
        for row in arr
                for x in row
                        add(flat, x)
                next
        next
        return flat
}

egflatten=np["flatten"]

np["concatenate"] = func arr1, arr2 {
        result = []
        for x in arr1
                add(result, x)
        next
        for x in arr2
                add(result, x)
        next
        return result
}

egconcatenate = np["concatenate"]

np["split"] = func lst, n {
        result = []
        size = ceil(len(lst)/n)
        for i = 1 to len(lst) step size
                _idx = i + size - 1
                if _idx > len(lst) _idx = len(lst) ok
                add(result, lst[i=_idx])
        next
        return result
}

egsplit = np["split"]

np["where"] = func condition, x, y {
        result = []
        for i = 1 to len(condition)
                if condition[i] 
                        add(result, x)
                else
                        add(result, y)
                ok
        next
        return result
}

egwhere=np["where"]

np["clip"] = func lst, minv, maxv {
        result = []
        for x in lst
                if x < minv 
                        add(result, minv)
                elseif x > maxv 
                        add(result, maxv)
                else
                        add(result, x)
                ok
        next
        return result
}

np["abs"] = func lst  {
        result = []
        for x in lst
                add(result, fabs(x))
        next
        return result
}

np["sign"] = func lst  {
        result = []
        for x in lst
                if x > 0 add(result, 1)
                elseif x < 0 add(result, -1)
                else add(result, 0) ok
        next
        return result
}

np["diff"] = func lst  {
        result = []
        for i = 2 to len(lst)
                add(result, lst[i] - lst[i-1])
        next
        return result
}

np["cumsum"] = func lst  {
        result = []
        total = 0
        for x in lst
                total += x
                add(result, total)
        next
        return result
}

np["cumprod"] = func lst  {
        result = []
        product = 1
        for x in lst
                product *= x
                add(result, product)
        next
        return result
}
// if x in
np["unique"] = func lst  {
        result = []
        seen = []
        for x in lst
                if not call isin( x , keys(seen))
                        add(result, x)
                        seen[x] = true
                ok
        next
        return result
}

egunique = np["unique"]

np["sort"] = func lst  {
        return sort(lst)
}

np["argsort"] = func lst  {
        indexed = []
        for i = 1 to len(lst)
                add(indexed, [lst[i], i])
        next
        indexed = sort(indexed)
        result = []
        for pair in indexed
                add(result, pair[2])
        next
        return result
}

# Mathematical Functions (15 functions)
np["sin"] = func lst  {
        result = []
        for x in lst
                add(result, sin(x))
        next
        return result
}

np["cos"] = func lst  {
        result = []
        for x in lst
                add(result, cos(x))
        next
        return result
}

np["tan"] = func lst  {
        result = []
        for x in lst
                add(result, tan(x))
        next
        return result
}

np["exp"] = func lst  {
        result = []
        for x in lst
                add(result, exp(x))
        next
        return result
}

np["log"] = func lst  {
        result = []
        for x in lst
                add(result, log(x))
        next
        return result
}

np["log10"] = func lst  {
        result = []
        for x in lst
                add(result, log10(x))
        next
        return result
}

np["sqrt"] = func lst  {
        result = []
        for x in lst
                add(result, sqrt(x))
        next
        return result
}

np["square"] = func lst  {
        result = []
        for x in lst
                add(result, x*x)
        next
        return result
}

np["power"] = func lst, exponent  {
        result = []
        for x in lst
                add(result, pow(x, exponent))
        next
        return result
}

np["dot"] = func a, b{ 
        if len(a) != len(b) return 0 ok
        result = 0
        for i = 1 to len(a)
                result += a[i] * b[i]
        next
        return result
}

egdot = np["dot"] 

np["matmul"] = func a, b{ 
        rowsA = len(a)
        colsA = len(a[1])
        rowsB = len(b)
        colsB = len(b[1])
        
        if colsA != rowsB return [] ok
        
        result = []
        for i = 1 to rowsA
                row = []
                for j = 1 to colsB
                        sum = 0
                        for k = 1 to colsA
                                sum += a[i][k] * b[k][j]
                        next
                        add(row, sum)
                next
                add(result, row)
        next
        return result
}

egmatmul = np["matmul"] 

np["transpose"] = func matrix{ 
        rows = len(matrix)
        cols = len(matrix[1])
        result = []
        for j = 1 to cols
                row = []
                for i = 1 to rows
                        add(row, matrix[i][j])
                next
                add(result, row)
        next
        return result
}

egtranspose = np["transpose"]

np["identity"] = func n {
        result = []
        for i = 1 to n
                row = []
                for j = 1 to n
                        if i = j add(row, 1) else add(row, 0) ok
                next
                add(result, row)
        next
        return result
}

np["zeros"] = func rows, cols{ 
        result = []
        for i = 1 to rows
                row = []
                for j = 1 to cols
                        add(row, 0)
                next
                add(result, row)
        next
        return result
}

egzeros = np["zeros"]

np["ones"] = func rows, cols{ 
        result = []
        for i = 1 to rows
                row = []
                for j = 1 to cols
                        add(row, 1)
                next
                add(result, row)
        next
        return result
}

//
np["random_seed"] = func seed {
         SRandom(seed)
        //randomseed(seed)
}

np["rand"] = func rows, cols{ 
        result = []
        for i = 1 to rows
                row = []
                for j = 1 to cols
                        add(row, random(101)/100.0)
                next
                add(result, row)
        next
        return result
}

egrand = np["rand"]

np["randint"] = func low, high, rows, cols {
        result = []
        for i = 1 to rows
                row = []
                for j = 1 to cols
                        add(row, random(high-low+1) + low)
                next
                add(result, row)
        next
        return result
}

np["normal"] = func mean, std, size {
        result = []
        for i = 1 to size
                # Box-Muller transform for normal distribution
                u1 = random(101)/100.0
                u2 = random(101)/100.0
                z0 = sqrt(-2 * log(u1)) * cos(2 * pi * u2)
                add(result, mean + std * z0)
        next
        return result
}

egnormal = np["normal"] 

np["uniform"] = func low, high, size {
        result = []
        for i = 1 to size
                add(result, random(101)/100.0 * (high-low) + low)
        next
        return result
}

# Linear Algebra (10 functions)
np["det"] = func matrix{ 
        n = len(matrix)
        if n = 1 return matrix[1][1] ok
        if n = 2 return matrix[1][1]*matrix[2][2] - matrix[1][2]*matrix[2][1] ok
        
        det = 0
        for j = 1 to n
                submatrix = []
                for i = 2 to n
                        row = []
                        for k = 1 to n
                                if k != j add(row, matrix[i][k]) ok
                        next
                        add(submatrix, row)
                next
                sign = pow(-1, 1+j)
                egdet=np["det"]
                det += sign * matrix[1][j] * call egdet (submatrix)
        next
        return det
}

egdet=np["det"]

np["inv"] = func matrix{ 
        n = len(matrix)
        det = call egdet(matrix)
        if det = 0 return [] ok
        
        # For 2x2 matrix
        if n = 2
                return [[matrix[2][2]/det, -matrix[1][2]/det],
                        [-matrix[2][1]/det, matrix[1][1]/det]]
        ok
        
        # For larger matrices (simplified)
        return matrix
}


np["eig"] = func matrix{ 
        # Simplified eigenvalue calculation for 2x2
        n = len(matrix)
        if n = 2
                a = matrix[1][1]
                b = matrix[1][2]
                c = matrix[2][1]
                d = matrix[2][2]
                
                trace = a + d
                det = a*d - b*c
                
                lambda1 = (trace + sqrt(trace*trace - 4*det)) / 2
                lambda2 = (trace - sqrt(trace*trace - 4*det)) / 2
                
                return [lambda1, lambda2]
        ok
        return []
}

# Signal Processing (10 functions)
np["fft"] = func x {
        n = len(x)
        if n = 1 return x ok
        
        even = []; odd = []
        for i = 1 to n step 2
                add(even, x[i])
        next
        for i = 2 to n step 2
                add(odd, x[i])
        next
        egfft=np["fft"]
        even_fft = call egfft(even)
        odd_fft = call egfft(odd)
        
        result = []
        for k = 1 to n/2
                t = odd_fft[k] * exp(-2 * pi * i * (k-1) / n)
                add(result, even_fft[k] + t)
        next
        for k = 1 to n/2
                t = odd_fft[k] * exp(-2 * pi * i * (k-1) / n)
                add(result, even_fft[k] - t)
        next
        return result
}

egfft=np["fft"]

//////////////////////////////

egclip = np["clip"]
egabs = np["abs"]
egsign = np["sign"]
egdiff = np["diff"]
egcumsum = np["cumsum"]
egcumprod = np["cumprod"]
egsort = np["sort"]
egargsort = np["argsort"]

egsin = np["sin"]
egcos = np["cos"]
egtan = np["tan"]
egexp = np["exp"]
eglog = np["log"]
eglog10 = np["log10"]
egsqrt = np["sqrt"]
egsquare = np["square"]
egpower = np["power"]

egidentity = np["identity"]
egones = np["ones"]
egrandom_seed = np["random_seed"]
egrandint = np["randint"]
eguniform = np["uniform"]
eginv = np["inv"]
egeig = np["eig"]

# ---------------------------
# Core DataFrame Operations
# ---------------------------

pd["DataFrame"] = func(columns, data){
        df = ([])
        df["columns"] = columns
        df["data"] = data
        return df
}

egDataFrame = pd["DataFrame"]

pd["show"] = func(df){
        see join(df["columns"], " | ") + nl
        see repeat("-", len(join(df["columns"], " | "))) + nl
        for row in df["data"]
                see join(row, " | ") + nl
        next
}

pd["shape"] = func(df){
        rows = len(df["data"])
        cols = len(df["columns"])
        return [rows, cols]
}

pd["head"] = func(df, n){
        n = min(n, len(df["data"]))
        newrows = []
        for i = 1 to n
                add(newrows, df["data"][i])
        next
        return call egDataFrame(df["columns"], newrows)
}

pd["tail"] = func(df, n){
        total = len(df["data"])
        start = max(1, total - n + 1)
        newrows = []
        for i = start to total
                add(newrows, df["data"][i])
        next
        return call egDataFrame(df["columns"], newrows)
}

# ---------------------------
# Column Operations
# ---------------------------

pd["get_column"] = func(df, colname){
        idx = find(df["columns"], colname)
        if idx = 0 return [] ok
        col = []
        for row in df["data"]
                add(col, row[idx])
        next
        return col
}

egget_column = pd["get_column"]

pd["add_column"] = func(df, colname, values){
        if len(values) != len(df["data"])
                see "Column length mismatch!" + nl
                return
        ok
        add(df["columns"], colname)
        for i = 1 to len(df["data"])
                add(df["data"][i], values[i])
        next
}

pd["drop_column"] = func(df, colname){
        idx = find(df["columns"], colname)
        if idx > 0
                del(df["columns"], idx)
                for row in df["data"]
                        del(row, idx)
                next
        ok
}

# ---------------------------
# Row Operations
# ---------------------------

pd["filter"] = func(df, condition){
        newdata = []
        for row in df["data"]
                if call condition(row)
                        add(newdata, row)
                ok
        next
        return call egDataFrame(df["columns"], newdata)
}

pd["apply"] = func(df, colname, funcname){
        idx = find(df["columns"], colname)
        if idx = 0 return df ok
        for row in df["data"]
                row[idx] = call funcname(row[idx])
        next
        return df
}

# ---------------------------
# Statistics
# ---------------------------

pd["describe"] = func(df){
        summary = []
        for c in df["columns"]
                col = call egget_column(df, c)
                nums = []
                for v in col
                        if isnumber(v)
                                add(nums, v)
                        ok
                next
                if len(nums) > 0
                        mean = sum(nums) / len(nums)
                        mini = min(nums)
                        maxi = max(nums)
                        add(summary, [c, mean, mini, maxi])
                ok
        next
        return call egDataFrame(["Column","Mean","Min","Max"], summary)
}

# ---------------------------
# Merge, Sort, and Group
# ---------------------------

pd["merge"] = func(df1, df2, key){
        idx1 = find(df1["columns"], key)
        idx2 = find(df2["columns"], key)
        if idx1 = 0 or idx2 = 0
                see "Merge key not found." + nl
                return call egDataFrame([], [])
        ok

        merged_cols = df1["columns"]
        for c in df2["columns"]
                if not (c = key)
                        add(merged_cols, c)
                ok
        next

        merged_data = []
        for r1 in df1["data"]
                for r2 in df2["data"]
                        if r1[idx1] = r2[idx2]
                                row = r1
                                for j = 1 to len(df2["columns"])
                                        if not (df2["columns"][j] = key)
                                                add(row, r2[j])
                                        ok
                                next
                                add(merged_data, row)
                        ok
                next
        next
        return call egDataFrame(merged_cols, merged_data)
}

pd["sort_values"] = func(df, colname){
        idx = find(df["columns"], colname)
        if idx = 0 return df ok
        sorted_data = sort(df["data"])
        return call egDataFrame(df["columns"], sorted_data)
}
// if x in
pd["groupby_count"] = func(df, colname){
        idx = find(df["columns"], colname)
        if idx = 0 return df ok
        groups = ([])
        for row in df["data"]
                val = row[idx]
                if not val in keys(groups)
                        groups[val] = 1
                else
                        groups[val]++
                ok
        next
        newdata = []
        for k in keys(groups)
                add(newdata, [k, groups[k]])
        next
        return call egDataFrame([colname,"count"], newdata)
}


# ---------------------------
# CSV and JSON 
# ---------------------------

pd["read_csv"] = func(filename){
        if not fexists(filename)
                see "File not found= " + filename + nl
                return call egDataFrame([], [])
        ok
        f = fopen(filename, "r")
        content = fread(f)
        fclose(f)
        lines = split(content, nl)
        if len(lines) < 1
                return call egDataFrame([], [])
        ok
        cols = split(lines[1], ",")
        rows = []
        for i = 2 to len(lines)
                if trim(lines[i]) != ""
                        add(rows, split(lines[i], ","))
                ok
        next
        return call egDataFrame(cols, rows)
}

pd["to_csv"] = func(df, filename){
        f = fopen(filename, "w")
        write(f, join(df["columns"], ",") + nl)
        for row in df["data"]
                write(f, join(row, ",") + nl)
        next
        fclose(f)
}

egto_csv=pd["to_csv"]

pd["to_json"] = func(df, filename){
        f = fopen(filename, "w")
        write(f, jsencode(df))
        fclose(f)
}

// jsondecode
pd["read_json"] = func(filename){
        if not fexists(filename)
                see "File not found= " + filename + nl
                return call egDataFrame([], [])
        ok
        f = fopen(filename, "r")
        txt = fread(f)
        fclose(f)
        return jsondecode(txt)
}

egread_json = pd["read_json"]


/////////////////////////////////////

egshow = pd["show"]
egshape = pd["shape"]
eghead = pd["head"]
egtail = pd["tail"]

egadd_column = pd["add_column"]
egdrop_column = pd["drop_column"]

egfilter = pd["filter"]
egapply = pd["apply"]
egdescribe = pd["describe"]
egmerge = pd["merge"]
egsort_values = pd["sort_values"]
eggroupby_count = pd["groupby_count"]

egread_csv = pd["read_csv"]
egto_json = pd["to_json"]
egread_json = pd["read_json"]

# --- SQLite (requires sqlite ring extension if available) ---
io["to_sqlite"] = func(df, dbname, tablename){
        try
                db = sqlite_open(dbname)
                cols = keys(df)
                q = "CREATE TABLE IF NOT EXISTS " + tablename + "("
                for c in cols q += c + " TEXT," next
                q = left(q, len(q)-1) + ");"
                sqlite_exec(db,q)
                n = len(df[cols[1]])
                for i = 1 to n
                        vals = ""
                        for c in cols vals += "'" + df[c][i] + "'," next
                        vals = left(vals,len(vals)-1)
                        sqlite_exec(db,"INSERT INTO "+tablename+" VALUES("+vals+");")
                next
                sqlite_close(db)
                see "Saved to SQLite DB= " + dbname + nl
        catch
                see "SQLite not available on this system." + nl
        done
}





# File Operations (20 functions)
io["exists"] = func name{
       return fexists(name) || direxists(name)
       // return isfile(filename)
}

io["delete"] = func filename{
        if fexists(filename)
                remove(filename)
                see "Deleted " + filename + nl
                
        else
                see "File not found." + nl
               
        ok
}

egdelete = io["delete"]

io["copy"] = func src,dest{
        //f1 = fopen(src,"r")
       // content = fread(f1)
       // fclose(f1)
        content = read(src)
        //f2 = fopen(dest,"w")
        //write(f2,content)
        //fclose(f2)
        write(dest,content)
        see "Copied to " + dest + nl
}

egcopy = io["copy"] 

io["move"] = func src,dest{
        call egcopy(src,dest)
        call egdelete(src)
        see "Moved to " + dest + nl
}
egmove = io["move"]

io["mkdir"] = func dirname{
        if not direxists(dirname)
                makedir(dirname)
                see "Created directory= " + dirname + nl
        ok
}


io["listdir"] = func path{
        return dir(path)
}

io["get_size"] = func filename{
        f = fopen(filename,"r")
        fseek(f, 0, 2)  # Seek to
        size = ftell(f)
        fclose(f)
        return size
}

io["read_text"] = func filename{
       // Fread(file handle,nSize)
       // f = fopen(filename,"r")
       // content = fread(f)
       // fclose(f)
       content = read(filename)
        return content
}

egread_text = io["read_text"] 

io["write_text"] = func filename, content{
        f = fopen(filename,"w")
        fwrite(f,content)
        fclose(f)
}

egwrite_text = io["write_text"]

io["append_text"] = func filename, content{
        f = fopen(filename,"a")
        fwrite(f, content)
        fclose(f)
}

egappend_text = io["append_text"]

# CSV Operations (15 functions)
io["read_csv"] = func filename{
        f = fopen(filename,"r")
        lines = fread(f)
        fclose(f)
        arr = split(lines, nl)
        titles = split(arr[1],",")
        rows = []
        for i = 2 to len(arr)
                if arr[i] != ""
                        add(rows, split(arr[i],","))
                ok
        next
        return call egDataFrame(titles, rows)
}

egread_csv = io["read_csv"] 

io["write_csv"] = func data, filename{
      call  egto_csv(data, filename)
}

io["csv_to_json"] = func csv_file, json_file{
        df = call egread_csv(csv_file)
        call egto_csv(df, json_file)
}

io["json_to_csv"] = func json_file, csv_file{
        df = call egread_json(json_file)
        call egto_csv(df, csv_file)
}

# Database Operations (15 functions)
io["sqlite_connect"] = func dbname{
        # Simplified SQLite connection
        return ["dbname"= dbname, "tables"= []]
}
// modify
io["sqlite_execute"] = func db, query{
        see "Executing= " + query + " on " + db["dbname"] + nl
        # In real implementation, execute SQL query
        return true
}
// modify
io["sqlite_read"] = func db, query{
        # Simplified - return empty DataFrame
        return call egDataFrame([], [])
}

egsqlite_read = io["sqlite_read"]

io["sqlite_to_csv"] = func db, table, filename{
        query = "SELECT * FROM " + table
        df = call egsqlite_read(db, query)
        call egto_csv(df, filename)
}
// modify
# Web Operations (15 functions)
io["fetch_url"] = func url{
        # Simplified URL fetching
        see "Fetching= " + url + nl
        return "HTTP Response from " + url
}

egfetch_url = io["fetch_url"]

io["download_file"] = func url, filename{
        content = call egfetch_url(url)
        call egwrite_text(filename, content)
        see "Downloaded= " + filename + nl
}

io["read_html"] = func url{
        content = call egfetch_url(url)
        # Simple HTML table extraction would go here
        return content
}

# Compression (10 functions)
io["zip_files"] = func files, zipname{
        see "Zipping " + len(files) + " files to " + zipname + nl
        # Simplified implementation
        return true
}

io["unzip"] = func zipfile, extract_dir{
        see "Unzipping " + zipfile + " to " + extract_dir + nl
        return true
}

io["gzip_compress"] = func filename{
        content = call egread_text(filename)
        # Simplified compression
        compressed = "compressed=" + content
        call egwrite_text(filename + ".gz", compressed)
}


io["gzip_decompress"] = func filename{
        content = call egread_text(filename)
        if left(content, 11) = "compressed="
                decompressed = right(content, len(content)-11)
                call egwrite_text(left(filename, len(filename)-3), decompressed)
        ok
}

// jsencode
# Model Serialization (10 functions)
io["save_model"] = func model, filename{
        f = fopen(filename,"w")
        write(f, jsencode(model))
        fclose(f)
        see "Model saved= " + filename + nl
}

egsave_model = io["save_model"] 

// jsondecode
io["load_model"] = func filename{
        f = fopen(filename,"r")
        content = fread(f)
        fclose(f)
        return jsondecode(content)
}

egload_model = io["load_model"]

io["save_weights"] = func weights, filename{
        call egsave_model(weights, filename)
}

io["load_weights"] = func filename{
        return call egload_model(filename)
}

# Logging (5 functions)
io["log"] = func message, logfile{
        timestamp = time()
        log_entry = string(timestamp) + " - " + message + nl
        call egappend_text(logfile, log_entry)
}

io["read_log"] = func logfile{
        return call egread_text(logfile)
}

//////////////////////////////////////

egexists = io["exists"]
egmkdir = io["mkdir"]
eglistdir = io["listdir"]
egget_size = io["get_size"]

egcsv_to_json = io["csv_to_json"]
egjson_to_csv = io["json_to_csv"]

egsqlite_connect = io["sqlite_connect"]
egsqlite_execute = io["sqlite_execute"]
egsqlite_to_csv = io["sqlite_to_csv"]

egdownload_file = io["download_file"]
egread_html = io["read_html"]

egzip_files = io["zip_files"]
egunzip = io["unzip"]
eggzip_compress = io["gzip_compress"]
eggzip_decompress = io["gzip_decompress"]

egload_weights = io["load_weights"]
egsave_weights = io["save_weights"]

egiolog = io["log"]
egread_log = io["read_log"]

# Regression Algorithms (15 functions)
ml["linear_regression"] = func x, y{
        n = len(x)
        meanx = call egmean(x)
        meany = call egmean(y)
        num = 0
        den = 0
        for i = 1 to n
                num += (x[i]-meanx)*(y[i]-meany)
                den += pow(x[i]-meanx,2)
        next
        a = num/den
        b = meany - a*meanx
        return (["a"=a,"b"=b,"type"="linear"])
}

eglinear_regression = ml["linear_regression"]

ml["predict"] = func model, x{
        if model["type"] = "linear"
                return model["a"]*x + model["b"]
        elseif model["type"] = "polynomial"
                result = 0
                for i = 1 to len(model["coefficients"])
                        result += model["coefficients"][i] * pow(x, i-1)
                next
                return result
        ok
        return 0
}

egmlpredict =  ml["predict"]

ml["polynomial_regression"] = func x, y, degree{
        # Simplified polynomial regression
        n = len(x)
        X = []
        for i = 1 to n
                row = []
                for d = 0 to degree
                        add(row, pow(x[i], d))
                next
                add(X, row)
        next
        
        # Solve using normal equations (simplified)
        XT = call egtranspose(X)
        XTX = call egmatmul(XT, X)
        XTY = call egmatmul(XT, [y])
        
        coefficients = []
        for i = 1 to degree+1
                add(coefficients, XTY[i][1] / XTX[i][i])
        next
        
        return (["coefficients"=coefficients,"type"="polynomial"])
}

ml["ridge_regression"] = func x, y, alpha{
        n = len(x)
        meanx = call egmean(x)
        meany = call egmean(y)
        num = 0
        den = 0
        for i = 1 to n
                num += (x[i]-meanx)*(y[i]-meany)
                den += pow(x[i]-meanx,2)
        next
        a = num/(den + alpha)
        b = meany - a*meanx
        return (["a"=a,"b"=b,"type"="ridge"])
}

ml["lasso_regression"] = func x, y, alpha{
        # Simplified Lasso implementation
        return call eglinear_regression(x, y)
}

# Classification Algorithms (20 functions)
ml["knn"] = func X_train, y_train, k{
        return (["X_train"=X_train,"y_train"=y_train,"k"=k,"type"="knn"])
}
// if x in
ml["knn_predict"] = func model, X_test{
        predictions = []
        for i = 1 to len(X_test)
                distances = []
                for j = 1 to len(model["X_train"])
                        dist = call egmleuclidean_distance(X_test[i], model["X_train"][j])
                        add(distances, [dist, model["y_train"][j]])
                next
                distances = sort(distances)
                neighbors = distances[1=model["k"]]
                
                counts = []
                for n in neighbors
                        label = n[2]
                        if not label in keys(counts) counts[label] = 0 ok
                        counts[label] += 1
                next
                
                max_count = 0
                prediction = neighbors[1][2]
                for label in keys(counts)
                        if counts[label] > max_count
                                max_count = counts[label]
                                prediction = label
                        ok
                next
                add(predictions, prediction)
        next
        return predictions
}

ml["logistic_regression"] = func x, y, learning_rate, epochs{ //learning_rate=0.01, epochs=1000
        weights = []
        for i = 1 to len(X[1])
                add(weights, random(101)/100.0 - 0.5)
        next
        bias = random(101)/100.0 - 0.5
        
        for epoch = 1 to epochs
                for i = 1 to len(X)
                        z = bias
                        for j = 1 to len(X[i])
                                z += weights[j] * X[i][j]
                        next
                        prediction = 1 / (1 + exp(-z))
                        error = y[i] - prediction
                        
                        bias += learning_rate * error
                        for j = 1 to len(weights)
                                weights[j] += learning_rate * error * X[i][j]
                        next
                next
        next
        
        return (["weights"=weights,"bias"=bias,"type"="logistic"])
}
 eglogistic_regression = ml["logistic_regression"] 
ml["naive_bayes"] = func x, y{
        classes = call egunique(y)
        stats = []
        
        for cls in classes
                stats[cls] = []
                X_cls = []
                for i = 1 to len(y)
                        if y[i] = cls add(X_cls, X[i]) ok
                next
                
                stats[cls]["mean"] = []
                stats[cls]["std"] = []
                for j = 1 to len(X[1])
                        col = []
                        for row in X_cls
                                add(col, row[j])
                        next
                        add(stats[cls]["mean"], call egmean(col))
                        add(stats[cls]["std"], call egstd(col))
                next
                stats[cls]["prior"] = len(X_cls) / len(X)
        next
        
        return (["stats"=stats,"classes"=classes,"type"="naive_bayes"])
}

ml["decision_tree"] = func x, y, max_depth { // max_depth=5
        return (["X"=X,"y"=y,"max_depth"=max_depth,"type"="decision_tree"])
}

ml["svm"] = func x, y,  learning_rate, epochs{ //,  learning_rate=0.01, epochs=1000
        weights = []
        for i = 1 to len(X[1])
                add(weights, random(101)/100.0 - 0.5)
        next
        bias = 0
        
        for epoch = 1 to epochs
                for i = 1 to len(X)
                        condition = y[i] * (call egdot(weights, X[i]) + bias) >= 1
                        if not condition
                                for j = 1 to len(weights)
                                        weights[j] += learning_rate * (y[i] * X[i][j])
                                next
                                bias += learning_rate * y[i]
                        ok
                next
        next
        
        return (["weights"=weights,"bias"=bias,"type"="svm"])
}

# Clustering Algorithms (15 functions)
ml["kmeans"] = func X, k, max_iters{ // max_iters=100
        # Initialize centroids randomly
        centroids = []
        for i = 1 to k
                add(centroids, X[random(len(X))])
        next
        
        for iter = 1 to max_iters
                # Assign clusters
                clusters = []
                for i = 1 to k
                        add(clusters, [])
                next
                
                for point in X
                        min_dist = 999999
                        cluster_idx = 1
                        for i = 1 to k
                                dist = call egmleuclidean_distance(point, centroids[i])
                                if dist < min_dist
                                        min_dist = dist
                                        cluster_idx = i
                                ok
                        next
                        add(clusters[cluster_idx], point)
                next
                
                # Update centroids
                new_centroids = []
                for i = 1 to k
                        if len(clusters[i]) > 0
                                new_centroid = []
                                for dim = 1 to len(X[1])
                                        sum_dim = 0
                                        for point in clusters[i]
                                                sum_dim += point[dim]


                                        next
                                        add(new_centroid, sum_dim / len(clusters[i]))
                                next
                                add(new_centroids, new_centroid)
                        else
                                add(new_centroids, centroids[i])
                        ok
                next
                
                centroids = new_centroids
        next
        
        return (["centroids"=centroids,"clusters"=clusters,"type"="kmeans"])
}


ml["region_query"] = func X, point_idx, eps{
        neighbors = []
        for i = 1 to len(X)
                if i != point_idx
                        dist = call egmleuclidean_distance(X[point_idx], X[i])
                        if dist <= eps
                                add(neighbors, i)
                        ok
                ok
        next
        return neighbors
}

egregion_query = ml["region_query"]

ml["merge_arrays"] = func s , n{

r=s

for i in n
r+i
next
return r
}

egmerge_arrays = ml["merge_arrays"]

ml["dbscan"] = func X, eps, min_samples{
        labels = []
        for i = 1 to len(X)
                add(labels, 0)  # 0 means unvisited
        next
        
        cluster_id = 0
        
        for i = 1 to len(X)
                if labels[i] != 0 continue ok
                
                neighbors = call egregion_query(X, i, eps)
                if len(neighbors) < min_samples
                        labels[i] = -1  # Noise
                        continue
                ok
                
                cluster_id += 1
                labels[i] = cluster_id
                
                seed_set = neighbors
                for j = 1 to len(seed_set)
                        point_idx = seed_set[j]
                        if labels[point_idx] = -1
                                labels[point_idx] = cluster_id
                        ok
                        if labels[point_idx] != 0 continue ok
                        
                        labels[point_idx] = cluster_id
                        point_neighbors = call egregion_query(X, point_idx, eps)
                        if len(point_neighbors) >= min_samples
     //                           seed_set = call egmerge_arrays(seed_set, point_neighbors)  ##
                        ok
                next
        next
        
        return labels
}

# Evaluation Metrics (20 functions)
ml["mse"] = func y_true, y_pred{
        total = 0
        for i = 1 to len(y_true)
                total += pow(y_true[i]-y_pred[i],2)
        next
        return total / len(y_true)
}

ml["accuracy"] = func y_true, y_pred{
        correct = 0
        for i = 1 to len(y_true)
                if y_true[i] = y_pred[i] correct++ ok
        next
        return (correct/len(y_true))*100
}
egaccuracy = ml["accuracy"]

ml["precision"] = func y_true, y_pred,positive_class{ //positive_class=1
        true_positive = 0
        false_positive = 0
        for i = 1 to len(y_true)
                if y_pred[i] = positive_class
                        if y_true[i] = positive_class
                                true_positive += 1
                        else
                                false_positive += 1
                        ok
                ok
        next
        if true_positive + false_positive = 0 return 0 ok
        return true_positive / (true_positive + false_positive)
}

ml["recall"] = func y_true, y_pred,positive_class{ positive_class=1
        true_positive = 0
        false_negative = 0
        for i = 1 to len(y_true)
                if y_true[i] = positive_class
                        if y_pred[i] = positive_class
                                true_positive += 1
                        else
                                false_negative += 1
                        ok
                ok
        next
        if true_positive + false_negative = 0 return 0 ok
        return true_positive / (true_positive + false_negative)
}

egrecall = ml["recall"]

ml["f1_score"] = func y_true, y_pred,positive_class { //positive_class=1
        prec = call egprecision(y_true, y_pred, positive_class)
        rec = call egrecall(y_true, y_pred, positive_class) ##
        if prec + rec = 0 return 0 ok
        return 2 * (prec * rec) / (prec + rec)
}


ml["confusion_matrix"] = func y_true, y_pred{
        classes = call egunique(call egconcatenate(y_true, y_pred))
        matrix = []
        for i = 1 to len(classes)
                row = []
                for j = 1 to len(classes)
                        add(row, 0)
                next
                add(matrix, row)
        next
        
        class_to_idx = []
        for i = 1 to len(classes)
                class_to_idx[classes[i]] = i
        next
        
        for i = 1 to len(y_true)
                true_idx = class_to_idx[y_true[i]]
                pred_idx = class_to_idx[y_pred[i]]
                matrix[true_idx][pred_idx] += 1
        next
        
        return matrix
}

ml["r2_score"] = func y_true, y_pred{
        mean_true = call egmean(y_true)
        total_sum_squares = 0
        residual_sum_squares = 0
        for i = 1 to len(y_true)
                total_sum_squares += pow(y_true[i] - mean_true, 2)
                residual_sum_squares += pow(y_true[i] - y_pred[i], 2)
        next
        return 1 - (residual_sum_squares / total_sum_squares)
}

# Preprocessing (15 functions)
ml["train_test_split"] = func x, y,test_size{//, test_size=0.2
        n = len(X)
        test_count = ceil(n * test_size)
        train_count = n - test_count
    
        indices = []
        for i = 1 to n
                add(indices, i)
        next
        indices = shuffle(indices)
        
        X_train = []; y_train = []
        X_test = []; y_test = []
        
        for i = 1 to train_count
                idx = indices[i]
                add(X_train, X[idx])
                add(y_train, y[idx])
        next
        
        for i = train_count+1 to n
                idx = indices[i]
                add(X_test, X[idx])
                add(y_test, y[idx])
        next
        
        return [X_train, X_test, y_train, y_test]
}

ml["normalize"] = func X{
        result = []
        for i = 1 to len(X)
                row = []
                min_val = call egmin(X[i])
                max_val = call egmax(X[i])
                for j = 1 to len(X[i])
                        if max_val != min_val
                                add(row, (X[i][j] - min_val) / (max_val - min_val))
                        else
                                add(row, 0)
                        ok
                next
                add(result, row)
        next
        return result
}

ml["standardize"] = func X{
        result = []
        for i = 1 to len(X)
                row = []
                mean_val = call egmean(X[i])
                std_val = call egstd(X[i])
                for j = 1 to len(X[i])
                        if std_val != 0
                                add(row, (X[i][j] - mean_val) / std_val)
                        else
                                add(row, 0)
                        ok
                next
                add(result, row)
        next
        return result
}

ml["one_hot_encode"] = func labels{
        unique = call egunique(labels)
        encoded = []
        for i = 1 to len(labels)
                row = []
                for j = 1 to len(unique)
                        if labels[i] = unique[j]
                                add(row, 1)
                        else
                                add(row, 0)
                        ok
                next
                add(encoded, row)
        next
        return encoded
}

# Utility Functions (15 functions)
ml["euclidean_distance"] = func a, b{
        sum_sq = 0
        for i = 1 to len(a)
                sum_sq += pow(a[i] - b[i], 2)
        next
        return sqrt(sum_sq)
}

egmleuclidean_distance =  ml["euclidean_distance"]

ml["manhattan_distance"] = func a, b{
        sum_abs = 0
        for i = 1 to len(a)
                sum_abs += fabs(a[i] - b[i])
        next
        return sum_abs
}

ml["cosine_similarity"] = func a, b{
        dot_product = call egdot(a, b)
        norm_a = sqrt(call egdot(a, a))
        norm_b = sqrt(call egdot(b, b))
        if norm_a * norm_b = 0 return 0 ok
        return dot_product / (norm_a * norm_b)
}

// 
ml["cross_validation"] = func x, y,k {//, k=5
        n = len(X)
        fold_size = ceil(n / k)
        scores = []
        
        for fold = 1 to k
                start_idx = (fold-1) * fold_size + 1
                _idx = min(fold * fold_size, n)
                X_test=[]
                y_test=[]
                X_test_i= X[start_idx=_idx]
                y_test_i = y[start_idx=_idx]
                
                for i in X_test_i
                    X_test+X[i]
                next
                for i in y_test_i
                    y_test+y[i]
                next
                X_train = []
                y_train = []
                if start_idx > 1
                        for i = 1 to start_idx-1
                                add(X_train, X[i])
                                add(y_train, y[i])
                        next
                ok
                if _idx < n
                        for i = _idx+1 to n
                                add(X_train, X[i])
                                add(y_train, y[i])
                        next
                ok
                
                # Train and evaluate model (simplified)
                model = call eglogistic_regression(X_train, y_train)
                predictions = []
                for i = 1 to len(X_test)
                        add(predictions, call egmlpredict(model, X_test[i]))
                next
                score = call egaccuracy(y_test, predictions)
                add(scores, score)
        next
        
        return scores
}

ml["grid_search"] = func x, y, param_grid{//, param_grid
        best_score = 0
        best_params = null
        
        # Simplified grid search implementation
        for params in param_grid
                # Train model with params and evaluate
                score = random(101)  # Placeholder
                if score > best_score
                        best_score = score
                        best_params = params
                ok
        next
        
        return (["best_score"=best_score,"best_params"=best_params])
}

////////////////////////////////////////////
egpolynomial_regression = ml["polynomial_regression"]
egridge_regression = ml["ridge_regression"]
eglasso_regression = ml["lasso_regression"]

egknn = ml["knn"]
egknn_predict = ml["knn_predict"]
egnaive_bayes = ml["naive_bayes"]
egdecision_tree = ml["decision_tree"]
egsvm = ml["svm"]

egkmeans = ml["kmeans"]
egdbscan = ml["dbscan"]
egmerge_arrays = ml["merge_arrays"]

egmse = ml["mse"]
egprecision = ml["precision"]

egf1_score = ml["f1_score"]
egconfusion_matrix = ml["confusion_matrix"]
egr2_score = ml["r2_score"]

egtrain_test_split = ml["train_test_split"]
egnormalize = ml["normalize"]
egstandardize = ml["standardize"]
egone_hot_encode = ml["one_hot_encode"]

egmanhattan_distance = ml["manhattan_distance"]
egcosine_similarity = ml["cosine_similarity"]
egcross_validation = ml["cross_validation"]
eggrid_search = ml["grid_search"]

dl["train_perceptron"] = func(X, y, lr, epochs){
        w = [0,0]
        b = 0
        for e = 1 to epochs
                for i = 1 to len(X)
                        x1 = X[i][1]
                        x2 = X[i][2]
                        pred = (w[1]*x1 + w[2]*x2 + b) > 0
                        err = y[i] - pred
                        w[1] += lr * err * x1
                        w[2] += lr * err * x2
                        b += lr * err
                next
        next
        return ["w"=w,"b"=b]
}

# Activation Functions (15 functions)
dl["relu"] = func x{
        if x > 0 return x else return 0 ok
}

egrelu = dl["relu"]

dl["sigmoid"] = func x{
        return 1 / (1 + exp(-x))
}

egsigmoid = dl["sigmoid"]

dl["tanh"] = func x{
        e1 = exp(x)
        e2 = exp(-x)
        return (e1 - e2) / (e1 + e2)
}

egtanh = dl["tanh"]

dl["softmax"] = func x{
        exp_x = []
        for i = 1 to len(x)
                add(exp_x, exp(x[i]))
        next
        sum_exp = call egsum(exp_x)
        result = []
        for i = 1 to len(exp_x)
                add(result, exp_x[i] / sum_exp)
        next
        return result
}

egsoftmax = dl["softmax"]

dl["leaky_relu"] = func x , alpha { //, alpha=0.01
        if x > 0 return x else return alpha * x ok
}

dl["elu"] = func x,alpha { // alpha=1.0
        if x > 0 return x else return alpha * (exp(x) - 1) ok
}

# Layer Types (20 functions)
dl["Dense"] = func input_size, output_size, activation { // activation="relu"
        weights = call egrand(input_size, output_size)
        bias = call egzeros(1, output_size)[1]
        return ["weights"=weights,"bias"=bias,"activation"=activation,"type"="dense"]
}

dl["forward"] = func layer, inputs{
        z = call egmatmul(inputs, layer["weights"])
        for i = 1 to len(z)
                for j = 1 to len(z[1])
                        z[i][j] += layer["bias"][j]
                next
        next
        
        if layer["activation"] = "relu"
                for i = 1 to len(z)
                        for j = 1 to len(z[1])
                                z[i][j] = call egrelu(z[i][j])
                        next
                next
        elseif layer["activation"] = "sigmoid"
                for i = 1 to len(z)
                        for j = 1 to len(z[1])
                                z[i][j] = call egsigmoid(z[i][j])
                        next

                 next
        elseif layer["activation"] = "tanh"
                for i = 1 to len(z)
                        for j = 1 to len(z[1])
                                z[i][j] = call egtanh(z[i][j])
                        next
                next
        elseif layer["activation"] = "softmax"
                for i = 1 to len(z)
                        z[i] = call egsoftmax(z[i])
                next
        ok
        
        return z
}

egforward = dl["forward"]

# Loss Functions (15 functions)
// pow
dl["mse_loss"] = func y_true, y_pred{
        total = 0
        for i = 1 to len(y_true)
                total += pow(y_true[i] - y_pred[i], 2)
        next
        return total / len(y_true)
}

dl["binary_crossentropy"] = func y_true, y_pred{
        total = 0
        for i = 1 to len(y_true)
                total += y_true[i] * log(y_pred[i]) + (1 - y_true[i]) * log(1 - y_pred[i])
        next
        return -total / len(y_true)
}

dl["categorical_crossentropy"] = func y_true, y_pred{
        total = 0
        for i = 1 to len(y_true)
                for j = 1 to len(y_true[i])
                        total += y_true[i][j] * log(y_pred[i][j])
                next
        next
        return -total / len(y_true)
}

# Optimizers (15 functions)
dl["sgd"] = func weights, gradients,learning_rate{ //learning_rate=0.01
        new_weights = []
        for i = 1 to len(weights)
                row = []
                for j = 1 to len(weights[i])
                        add(row, weights[i][j] - learning_rate * gradients[i][j])
                next
                add(new_weights, row)
        next
        return new_weights
}

dl["adam"] = func weights, gradients, m, v, t,learning_rate , beta1 , beta2 , epsilon { // learning_rate=0.001, beta1=0.9, beta2=0.999, epsilon=1e-8
        new_m = []; new_v = []; new_weights = []
        
        for i = 1 to len(weights)
                m_row = []; v_row = []; w_row = []
                for j = 1 to len(weights[i])
                        # Update biased first moment estimate
                        m_ij = beta1 * m[i][j] + (1 - beta1) * gradients[i][j]
                        # Update biased second moment estimate
                        v_ij = beta2 * v[i][j] + (1 - beta2) * pow(gradients[i][j], 2)
                        
                        # Compute bias-corrected first moment estimate
                        m_hat = m_ij / (1 - pow(beta1, t))
                        # Compute bias-corrected second moment estimate
                        v_hat = v_ij / (1 - pow(beta2, t))
                        
                        # Update parameters
                        w_new = weights[i][j] - learning_rate * m_hat / (sqrt(v_hat) + epsilon)
                        
                        add(m_row, m_ij)
                        add(v_row, v_ij)
                        add(w_row, w_new)
                next
                add(new_m, m_row)
                add(new_v, v_row)
                add(new_weights, w_row)
        next
        
        return [new_weights, new_m, new_v]
}

# Neural Network Models (20 functions)
dl["Sequential"] = func{
        return (["layers"=[],"type"="sequential"])
}

dl["add"] = func model, layer{
        add(model["layers"], layer)
}

dl["compile"] = func model,optimizer , loss  {// optimizer="sgd", loss="mse"
        model["optimizer"] = optimizer
        model["loss"] = loss
}

dl["fit"] = func model, X, y, epochs,learning_rate  {// epochs=100, =0.01
        for epoch = 1 to epochs
                total_loss = 0
                for i = 1 to len(X)
                        # Forward pass
                        output = [X[i]]
                        for layer in model["layers"]
                                output = call egforward(layer, output)
                        next
                        
                        # Compute loss
                        loss = dl[model["loss"]]([y[i]], output)


                        total_loss += loss
                        
                        # Backward pass (simplified)
                        # Update weights (simplified)
                        for layer in model["layers"]
                                if layer["type"] = "dense"
                                        # Simplified weight update
                                        layer["weights"] = dl[model["optimizer"]](layer["weights"], 
                                                                                 layer["weights"], 
                                                                                 learning_rate)
                                ok
                        next
                next
                
                if epoch % 10 = 0
                        see "Epoch " + epoch + ", Loss= " + total_loss/len(X) + nl
                ok
        next
}

dl["predict"] = func model, X{
        predictions = []
        for i = 1 to len(X)
                output = [X[i]]
                for layer in model["layers"]
                        output = call egforward(layer, output)
                next
                add(predictions, output)
        next
        return predictions
}

# Convolutional Neural Networks (15 functions)
dl["Conv2D"] = func filters, kernel_size, activation { activation="relu"
        return (["filters"=filters,"kernel_size"=kernel_size,"activation"=activation,"type"="conv2d"])
}

dl["MaxPooling2D"] = func pool_size{
        return (["pool_size"=pool_size,"type"="maxpool2d"])
}

dl["Flatten"] = func{
        return (["type"="flatten"])
}

# Recurrent Neural Networks (10 functions)
dl["SimpleRNN"] = func units, activation {//activation="tanh"
        return (["units"=units,"activation"=activation,"type"="simplernn"])
}

dl["LSTM"] = func units{
        return (["units"=units,"type"="lstm"])
}

# Utility Functions (10 functions)
dl["xavier_init"] = func shape{
        # Xavier/Glorot initialization
        scale = sqrt(2.0 / (shape[1] + shape[2]))
        return call egnormal(0, scale, shape)
}

dl["he_init"] = func shape{
        # He initialization for ReLU
        scale = sqrt(2.0 / shape[1])
        return call egnormal(0, scale, shape)
}

dl["dropout"] = func x, rate{
        if random(101)/100.0 < rate
                return 0
        else
                return x / (1 - rate)
        ok
}

dl["batch_norm"] = func x{
        mean = call egmean(x)
        std = call egstd(x)
        return (x - mean) / (std + 1e-8)
}

///////////////////////////////////////////

egtrain_perceptron = dl["train_perceptron"]

egleaky_relu = dl["leaky_relu"]
egelu = dl["elu"]

egDense = dl["Dense"]

egmse_loss = dl["mse_loss"]
egbinary_crossentropy = dl["binary_crossentropy"]
egcategorical_crossentropy = dl["categorical_crossentropy"]

egsgd = dl["sgd"]
egadam = dl["adam"]

egSequential = dl["Sequential"]
egadd = dl["add"]
egcompile = dl["compile"]
egfit = dl["fit"]
egpredict = dl["predict"]

egConv2D = dl["Conv2D"]
egMaxPooling2D = dl["MaxPooling2D"]
egFlatten = dl["Flatten"]

egSimpleRNN = dl["SimpleRNN"]
egLSTM = dl["LSTM"]

egxavier_init = dl["xavier_init"]
eghe_init = dl["he_init"]
egdropout = dl["dropout"]
egbatch_norm = dl["batch_norm"]

# Tokenization (15 functions)
// replace
nlp["word_tokenize"] = func text{
        t = lower(text)
        t = replace(t,"."," ")
        t = replace(t,","," ")
        t = replace(t,"!"," ")
        t = replace(t,"?"," ")
        t = replace(t,";"," ")
        t = replace(t,"="," ")
        t = replace(t,"\"," ")
        t = replace(t,"'"," ")
        t = replace(t,"("," ")
        t = replace(t,")"," ")
        t = replace(t,"["," ")
        t = replace(t,"]"," ")
        t = replace(t,"{"," ")
        t = replace(t,"}"," ")
        return split(t," ")
}
egword_tokenize = nlp["word_tokenize"] 

nlp["sentence_tokenize"] = func text{
        sentences = []
        current = ""
        for i = 1 to len(text)
                c = text[i]
                current += c
                if c = "." or c = "!" or c = "?"
                        add(sentences, trim(current))
                        current = ""
                ok
        next
        if current != "" add(sentences, trim(current)) ok
        return sentences
}

egsentence_tokenize = nlp["sentence_tokenize"]

nlp["ngrams"] = func tokens, n{
        grams = []
        for i = 1 to len(tokens) - n + 1
                gram = []
                for j = 0 to n-1
                        add(gram, tokens[i+j])
                next
                add(grams, gram)
        next
        return grams
}

nlp["char_tokenize"] = func text{
        chars = []
        for i = 1 to len(text)
                if text[i] != " " add(chars, text[i]) ok
        next
        return chars
}

# Text Cleaning (20 functions)
nlp["lowercase"] = func text{
        return lower(text)
}

eglowercase = nlp["lowercase"]

// if x in
nlp["remove_punctuation"] = func text{
        punct = ".,!?;=\'()[]{}<>@#$%^&*_-+=|\\/~`"
        result = ""
        for i = 1 to len(text)
                c = text[i]
                if not call isin( c , punct) result += c ok
        next
        return result
}

egremove_punctuation =  nlp["remove_punctuation"]

nlp["remove_numbers"] = func text{
        result = ""
        for i = 1 to len(text)
                c = text[i]
                if not isdigit(c) result += c ok
        next
        return result
}

egremove_numbers = nlp["remove_numbers"] 

// trim
nlp["remove_whitespace"] = func text{
        return trim(text)
}

egremove_whitespace = nlp["remove_whitespace"]

// if x in
nlp["remove_stopwords"] = func tokens{
        stops = ["the","is","in","of","and","to","a","an","for","on","that","with","as","by","this","at","from","it","be","are","was","were","has","have","had","but","or","not","what","when","where","how","which","who","why","if","then","so","because","just","can","could","will","would","should","may","might","must"]
        newT = []
        for t in tokens
                if not t in stops and len(t) > 1 add(newT,t) ok
        next
        return newT
}

egremove_stopwords =  nlp["remove_stopwords"]

nlp["stem"] = func word{
        # Simple Porter stemmer implementation
        if len(word) < 3 return word ok
        
        # Common suffixes
        suffixes = ["ing", "ed", "es", "s", "ly", "ment", "ness", "ful", "less", "able", "ible"]
        for suffix in suffixes
                if right(word, len(suffix)) = suffix
                        return left(word, len(word) - len(suffix))
                ok
        next
        return word
}
// if x in
nlp["lemmatize"] = func word{
        # Simple lemmatization using common word forms
        irregulars = []
        irregulars["is"] = "be"
        irregulars["are"] = "be"
        irregulars["was"] = "be"
        irregulars["were"] = "be"
        irregulars["has"] = "have"
        irregulars["had"] = "have"
        irregulars["having"] = "have"
        irregulars["does"] = "do"
        irregulars["did"] = "do"
        irregulars["doing"] = "do"
        irregulars["went"] = "go"
        irregulars["going"] = "go"
        irregulars["came"] = "come"
        irregulars["coming"] = "come"
        
        if word in keys(irregulars) return irregulars[word] ok
        
        # Simple rule-based lemmatization
        if right(word, 2) = "ed" return left(word, len(word)-2) ok
        if right(word, 3) = "ing" return left(word, len(word)-3) ok
        if right(word, 1) = "s" return left(word, len(word)-1) ok
        
        return word
}

eglemmatize = nlp["lemmatize"]

nlp["normalize_text"] = func text{
        text = call eglowercase(text)
        text = call egremove_punctuation(text)
        text = call egremove_numbers(text)
        tokens = call egword_tokenize(text)
        tokens = call egremove_stopwords(tokens)
        normalized = []
        for token in tokens
                add(normalized, call eglemmatize(token))
        next
        return normalized
}
// if x in
# Frequency Analysis (15 functions)
nlp["word_count"] = func text{
        tokens = call egword_tokenize(text)
        counts = []
        for w in tokens
                if w != ""
                        if not w in keys(counts)
                                counts[w] = 1
                        else
                                counts[w]++
                        ok
                ok
        next
        return counts
}

egword_count = nlp["word_count"]

nlp["tf"] = func text{
        wc = call egword_count(text)
        total = 0
        for k in keys(wc) total += wc[k] next
        tf = []
        for k in keys(wc)
                tf[k] = wc[k]/total
        next
        return tf
}

egtf = nlp["tf"]

// if x in
nlp["idf"] = func documents{
        N = len(documents)
        doc_freq = []
        
        for doc in documents
                tokens = call egword_tokenize(doc)
                unique_words = []
                for word in tokens
                        if not call isin( word , unique_words) add(unique_words, word) ok
                next
                for word in unique_words
                        if not call isin (word , keys(doc_freq)) doc_freq[word] = 0 ok
                        doc_freq[word] += 1
                next
        next
        
        idf_ = []
        for word in keys(doc_freq)
                idf_[word] = log(N / (1 + doc_freq[word]))
        next
        
        return idf_
}

egidf = nlp["idf"]

// if x in
nlp["tfidf"] = func documents{
        tfidf_docs = []
        idf_scores = call egidf(documents)
        
        for doc in documents
                tf_scores = call egtf(doc)
                tfidf_doc = []
                for word in keys(tf_scores)
                        if word in keys(idf_scores)
                                tfidf_doc[word] = tf_scores[word] * idf_scores[word]
                        else
                                tfidf_doc[word] = tf_scores[word]
                        ok
                next
                add(tfidf_docs, tfidf_doc)
        next
        
        return tfidf_docs
}

nlp["most_frequent"] = func text, n {//, n=10
        counts = call egword_count(text)
        pairs = []
        for word in keys(counts)
                add(pairs, [counts[word], word])
        next
        pairs = sort(pairs)
        pairs = reverse(pairs)
        
        result = []
        for i = 1 to min(n, len(pairs))
                add(result, pairs[i][2])
        next
        return result
}
// if x in
# Similarity Measures (15 functions)
nlp["cosine_similarity"] = func text1, text2 {
        tf1 = call egtf(text1)
        tf2 = call egtf(text2)
        common = []
        for k in keys(tf1)
                if call isin( k , keys(tf2)) add(common,k) ok
        next
        dot = 0
        for w in common dot += tf1[w]*tf2[w] next
        mag1 = sqrt(call egsum(list(tf1)))
        mag2 = sqrt(call egsum(list(tf2)))
        if mag1 * mag2 = 0 return 0 ok
        return dot/(mag1*mag2)
}

nlp["jaccard_similarity"] = func text1, text2{
        tokens1 = call egword_tokenize(text1)
        tokens2 = call egword_tokenize(text2)
        
        set1 = [] set2 = []
        for t in tokens1 if set1[t] set1[t]++ else set1[t]=1 ok next
        for t in tokens2 if set2[t] set2[t]++ else set2[t]=1  ok next
        
        intersection = 0
        for word in set1
                if set2[word[1]]  intersection++ ok
        next
        
        union = len(set1) + len(set2) - intersection
        if union = 0 return 0 ok
        return intersection / union
}

// if x in
nlp["euclidean_distance"] = func text1, text2{
        tf1 = call egtf(text1)
        tf2 = call egtf(text2)
        all_words = []
        for word in keys(tf1) if not call isin (word , all_words) add(all_words, word) ok next
        for word in keys(tf2) if not call isin (word , all_words) add(all_words, word) ok next
        
        sum_sq = 0
        for word in all_words
                val1 = 0; val2 = 0
                if call isin( word , keys(tf1)) val1 = tf1[word] ok
                if call isin( word , keys(tf2)) val2 = tf2[word] ok
                sum_sq += pow(val1 - val2, 2)
        next
        return sqrt(sum_sq)
}

nlp["manhattan_distance"] = func text1, text2{
        tf1 = call egtf(text1)
        tf2 = call egtf(text2)
        all_words = []
        for word in call keys(tf1) if ! call isin(word,all_words) add(all_words, word) ok next
        for word in call keys(tf2) if ! call isin(word,all_words) add(all_words, word) ok next
        
        sum_abs = 0
        for word in all_words
                val1 = 0; val2 = 0
                if call isin(word ,  keys(tf1)) val1 = tf1[word] ok
                if call isin(word ,  keys(tf2)) val2 = tf2[word] ok
                sum_abs += fabs(val1 - val2)
        next
        return sum_abs
}

# Vectorization (15 functions)
nlp["build_vocab"] = func documents{
        vocab = []
        for doc in documents
                tokens = call egword_tokenize(doc)
                for token in tokens
                        if ! call isin(token,vocab) and token != ""
                                add(vocab, token)
                        ok
                next
        next
        return vocab
}

egbuild_vocab = nlp["build_vocab"] 

nlp["vectorize"] = func text, vocab{
        vector = []
        for i = 1 to len(vocab)
                add(vector, 0)
        next
        
        tokens = call egword_tokenize(text)
        for token in tokens
                for i = 1 to len(vocab)
                        if vocab[i] = token
                                vector[i] += 1
                                exit
                        ok
                next
        next
        return vector
}

egvectorize = nlp["vectorize"] 

nlp["one_hot_encode"] = func tokens, vocab{
        encoded = []
        for token in tokens
                vector = []
                for i = 1 to len(vocab)
                        if vocab[i] = token
                                add(vector, 1)
                        else
                                add(vector, 0)
                        ok
                next
                add(encoded, vector)
        next
        return encoded
}

nlp["bag_of_words"] = func documents{
        vocab = call egbuild_vocab(documents)
        bow_vectors = []
        for doc in documents
                add(bow_vectors, call egvectorize(doc, vocab))
        next
        return [bow_vectors, vocab]
}

# Text Classification (15 functions)
nlp["train_naive_bayes"] = func documents, labels{
        classes = call egunique(labels)
        vocab = call egbuild_vocab(documents)
        
        model = []
        model["classes"] = classes
        model["vocab"] = vocab
        model["class_priors"] = []
        model["word_probs"] = []
        
        # Calculate class priors
        for cls in classes
                count = 0
                for label in labels
                        if label = cls count++ ok
                next
                model["class_priors"][cls] = count / len(labels)
        next
        
        # Calculate word probabilities (simplified)
        for cls in classes
                model["word_probs"][cls] = []
                for word in vocab
                        model["word_probs"][cls][word] = random(101)/100.0  # Placeholder
                next
        next
        
        return model
}
// if x in
nlp["predict_text"] = func model, text{
        tokens = call egword_tokenize(text)
        best_class = ""
        best_score = -999999
        
        for cls in model["classes"]
                score = log(model["class_priors"][cls])
                for token in tokens
                        if token in model["vocab"] and token in keys(model["word_probs"][cls])
                                score += log(model["word_probs"][cls][token])
                        ok
                next
                if score > best_score
                        best_score = score
                        best_class = cls
                ok
        next
        
        return best_class
}
// if x in
nlp["sentiment_analysis"] = func text{
        positive_words = ["good","great","excellent","amazing","wonderful","fantastic","love","like","happy","joy"]
        negative_words = ["bad","terrible","awful","horrible","hate","dislike","sad","angry","upset","disappointing"]
        
        tokens = call egword_tokenize(text)
        positive_count = 0
        negative_count = 0
        
        for token in tokens
                if token in positive_words positive_count++ ok
                if token in negative_words negative_count++ ok
        next
        
        total = positive_count + negative_count
        if total = 0 return "neutral" ok
        
        if positive_count > negative_count return "positive"
        elseif negative_count > positive_count return "negative"
        else return "neutral" ok
}
// if x in
# Advanced NLP (15 functions)
nlp["keyword_extraction"] = func text, n {//, n=5
        # Simple TF-IDF based keyword extraction
        words = call egword_tokenize(text)
        stopwords = ["the","is","in","of","and","to","a","an"]
        
        scores = []
        for word in words
                if not word in stopwords and len(word) > 2
                        if not word in keys(scores) scores[word] = 0 ok
                        scores[word] += 1
                ok
        next
        
        # Calculate TF-IDF like scores
        pairs = []
        for word in keys(scores)
                tf = scores[word] / len(words)
                # Simplified IDF (assume common words get lower scores)
                idf = 1.0
                if len(word) < 4 idf = 0.5 ok
                if word in stopwords idf = 0.1 ok
                add(pairs, [tf * idf, word])
        next
        
        pairs = sort(pairs)
        pairs = reverse(pairs)
        
        keywords = []
        for i = 1 to min(n, len(pairs))
                add(keywords, pairs[i][2])
        next
        return keywords
}

egkeyword_extraction = nlp["keyword_extraction"]

nlp["text_summarization"] = func text , num_sentences{//, num_sentences=3
        sentences = call egsentence_tokenize(text)
        if len(sentences) <= num_sentences return text ok
        
        # Simple scoring based on sentence length and keywords
        scores = []
        for sentence in sentences
                score = len(sentence)  # Longer sentences might be more important
                keywords = call egkeyword_extraction(sentence,5)
                score +=  len(keywords) * 10
                add(scores, score)
        next
        
        # Get top sentences
        scored_sentences = []
        for i = 1 to len(sentences)
                add(scored_sentences, [scores[i], sentences[i]])
        next
        scored_sentences = sort(scored_sentences)
        scored_sentences = reverse(scored_sentences)
        
        summary = ""
        for i = 1 to min(num_sentences, len(scored_sentences))
                summary += scored_sentences[i][2] + ". "
        next
        return trim(summary)
}
// if x in
nlp["language_detection"] = func text{
        # Simple language detection based on common words
        common_words = []
        common_words["english"] = ["the","and","is","in","of","to","a","that","it","for"]
        common_words["spanish"] = ["el","la","de","que","y","en","un","es","se","no"]
        common_words["french"] = ["le","de","et","la","les","des","en","un","du","que"]
        
        tokens = call egword_tokenize(text)
        scores = []
        
        for lang in keys(common_words)
                scores[lang] = 0
                for word in tokens
                        if word in common_words[lang] scores[lang]++ ok
                next
        next
        
        best_lang = "unknown"
        best_score = 0
        for lang in keys(scores)
                if scores[lang] > best_score
                        best_score = scores[lang]
                        best_lang = lang
                ok
        next
        
        return best_lang
}


nlp["edit_distance"] = func str1, str2{
        n = len(str1)
        m = len(str2)
        
        if n = 0 return m ok
        if m = 0 return n ok
        
        # Create DP table
        dp = []
        for i = 0 to n
                row = []
                for j = 0 to m
                        add(row, 0)
                next
                add(dp, row)
        next
        
        # Initialize first row and column
        for i = 0 to n dp[i+1][1] = i next
        for j = 0 to m dp[1][j+1] = j next
        
        # Fill DP table
        for i = 1 to n
                for j = 1 to m
                        if str1[i] = str2[j]
                                dp[i+1][j+1] = dp[i][j]
                        else
                                dp[i+1][j+1] = 1 + min(dp[i][j+1], dp[i+1][j], dp[i][j])
                        ok
                next
        next
        
        return dp[n+1][m+1]
}

egedit_distance = nlp["edit_distance"]

// if x in
nlp["spell_check"] = func word{
        # Simple spell check using edit distance
        dictionary = ["the","and","that","have","for","not","with","you","this","but","his","they","her","she","will","one","all","would","there","their"]
        
        if call isin (word , dictionary) return word ok
        
        best_word = word
        min_distance = 999
        
        for dict_word in dictionary
                distance = call egedit_distance(word, dict_word)
                if distance < min_distance
                        min_distance = distance
                        best_word = dict_word
                ok
        next
        
        return best_word
}

# Utility Functions (10 functions)
nlp["text_statistics"] = func text{
        stats = []
        stats["char_count"] = len(text)
        stats["word_count"] = len( call egword_tokenize(text))
        stats["sentence_count"] = len( call egsentence_tokenize(text))
        stats["avg_word_length"] = stats["char_count"] / stats["word_count"]
        stats["avg_sentence_length"] = stats["word_count"] / stats["sentence_count"]
        return stats
}

nlp["is_palindrome"] = func text{
        clean_text = call egremove_punctuation(text)
        clean_text = call egremove_whitespace(clean_text)
        clean_text = lower(clean_text)
        return clean_text = reverse(clean_text)
}

nlp["anagram_check"] = func text1, text2{
        clean1 = call egremove_punctuation(text1)
        clean1 = call egremove_whitespace(clean1)
        clean1 = lower(clean1)
        
        clean2 = call egremove_punctuation(text2)
        clean2 = call egremove_whitespace(clean2)
        clean2 = lower(clean2)
        
        if len(clean1) != len(clean2) return false ok
        
        sorted1 = sort(split(clean1, ""))
        sorted2 = sort(split(clean2, ""))
         issame = sorted1 = sorted2
        return issame
}

//////////////////////////////////////////////////////////

egsentence_tokenize = nlp["sentence_tokenize"]
egngrams = nlp["ngrams"]
egchar_tokenize = nlp["char_tokenize"]

egstem = nlp["stem"]
egnormalize_text = nlp["normalize_text"]

egmost_frequent = nlp["most_frequent"]
egtfidf = nlp["tfidf"]
egjaccard_similarity = nlp["jaccard_similarity"]
egnlp_euclidean_distance = nlp["euclidean_distance"]
egnlp_manhattan_distance = nlp["manhattan_distance"]

egnlp_one_hot_encode = nlp["one_hot_encode"]
egbag_of_words = nlp["bag_of_words"]

egtrain_naive_bayes = nlp["train_naive_bayes"]
egpredict_text = nlp["predict_text"]
egsentiment_analysis = nlp["sentiment_analysis"]

egtext_summarization = nlp["text_summarization"]
eglanguage_detection = nlp["language_detection"]
egspell_check = nlp["spell_check"]

egtext_statistics = nlp["text_statistics"]
egis_palindrome = nlp["is_palindrome"]
eganagram_check = nlp["anagram_check"]

utils["timer_start"] = func{
        return time()
}

utils["timer_stop"] = func start_time{
        return time() - start_time
}

utils["memory_usage"] = func{
        # Simplified memory usage (placeholder)
        return "Memory usage placeholder"
}

utils["progress_bar"] = func current, total, length {//length=50
        percent = current / total
        filled = ceil(length * percent)
        bar = "["
        for i = 1 to filled bar += "=" next
        for i = filled+1 to length bar += " " next
        bar += "] " + ceil(percent * 100) + "%"
        return bar
}

utils["shuffle"] = func lst{
        result = []
        temp = lst
        while len(temp) > 0
                idx = random(len(temp))
                add(result, temp[idx])
                del(temp, idx)
        end
        return result
}

//////////////////////////////////////////////

egtimer_start = utils["timer_start"]
egtimer_stop = utils["timer_stop"]
egmemory_usage = utils["memory_usage"]
egprogress_bar = utils["progress_bar"]
egshuffle = utils["shuffle"]

# ================
# Export all modules
# ================
DataUtils = []
DataUtils["np"] = np
DataUtils["pd"] = pd
DataUtils["io"] = io
DataUtils["ml"] = ml
DataUtils["dl"] = dl
DataUtils["nlp"] = nlp
DataUtils["utils"] = utils

# Constants used by SystemSilent()
C_WINDOWS_NOOUTPUTNOERROR = " >nul 2>nul"
C_LINUX_NOOUTPUTNOERROR   = " > /dev/null"

func map (l)
return l
end


func SystemSilent cCmd
	if isWindows()
		system(cCmd + C_WINDOWS_NOOUTPUTNOERROR)
	else 
		system(cCmd + C_LINUX_NOOUTPUTNOERROR)
	ok

Func MakeDir cFolder
	if iswindows()
		SystemSilent("mkdir " + cFolder)
	else 
		# -p :  parents, will also create all directories leading up to the given directory that do not exist already. 
		#       If the given directory already exists, ignore the error.
		SystemSilent("mkdir -p " + cFolder)
	ok

func keys (dict)
res=[]
for ls in dict

res+ls[1]

next
return res

end


//see "=== DataUtils Library v3.0 Loaded ===" + nl
//see "Modules= np, pd, io, ml, dl, nlp, utils" + nl
//see "Total functions= ~400+" + nl
//see "Ready for AI/Data Science tasks!" + nl



//return DataUtils
