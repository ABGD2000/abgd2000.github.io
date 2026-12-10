// معلومات حيوية (Biology) - النسخة الأصلية الكاملة
// تشمل: BMI, BMR, التحقق من DNA, عد النيوكليوتيدات, عكس التسلسل, المتممة (IUPAC), المتممة العكسية, نسبة GC, البحث عن نمط, ترجمة إلى بروتين, نسخ إلى RNA, ترميز Label و One-Hot, استخراج K-mers

see "=== معلومات حيوية (Biology) ===" + nl

// ========== ثوابت حيوية ==========
pi = 3.141592653589793
avogadro = 6.02214076 //e23
see "pi: " + pi + nl
see "Avogadro constant: " + avogadro + nl
// ========== دوال BMI و BMR ==========
organs = ["Heart", "Lungs", "Liver", "Kidney", "Brain"]
see "Organs: " 
see  organs 

weight = 70
height = 1.75
age = 30
gender = "male"

see nl + "Example calculations:" + nl
see "Weight: " + weight + " kg, Height: " + height + " m" + nl
see "BMI: " + bmi(weight, height) + nl
see "BMR: " + bmr(gender, weight, height, age) + " kcal/day" + nl

bmi_val = bmi(weight, height)
see "BMI Category: "
if bmi_val < 18.5
    see "Underweight"
elseif bmi_val < 25
    see "Normal weight"
elseif bmi_val < 30
    see "Overweight"
else
    see "Obese"
ok
see nl

// ========== التحقق من صحة DNA (0/1) ==========
see nl + "=== DNA Validation ===" + nl

dna_sequence_string = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTT"
see "DNA sequence string:\n" + dna_sequence_string + nl
is_dna_result = is_dna(dna_sequence_string)
see "Is DNA (1 = yes, 0 = no):\n" + is_dna_result + nl

// ========== عدد النيوكليوتيدات ==========
see nl + "=== DNA Nucleotide Counting ===" + nl


dna1 = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "Example 1:" + nl
see "DNA sequence string:\n" + dna1 + nl
result1 = count_nucleotides(dna1, ["A","C","G","T"], 1)
counts1 = result1[1]
len1 = result1[2]
see "DNA nucleotides count:\n"
for i = 1 to len(["A","C","G","T"])
    k = ["A","C","G","T"][i]
    see k
    see  counts1  //--
next
see "DNA length:\n" + string(len1) + nl
see nl

dna2 = "ATYTRTCCYGGYAATRYTCGTAGTTAGRCTGATYTTATTGGYGCGAARATTYYTR"
see "Example 2:" + nl
see "DNA sequence string:\n" + dna2 + nl
result2 = count_nucleotides(dna2, ["A","C","G","T","R","Y"], 1)
counts2 = result2[1]
len2 = result2[2]
see "DNA nucleotides count:\n"
for i = 1 to len(["A","C","G","T","R","Y"])
    k = ["A","C","G","T","R","Y"][i]
    see k 
    see counts2 + nl //--
next
see "DNA length:\n" + string(len2) + nl
see nl

// ========== عكس التسلسل (Reverse) ==========
see nl + "=== Reverse DNA Sequence ===" + nl
func reverse_sequence(seq)
    rev = ""
    for i = len(seq) to 1 step -1
        rev = rev + seq[i]
    next
    return rev
end

dna_rev_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "DNA Sequence String:\n" + dna_rev_test + nl
dna_rev_result = reverse_sequence(dna_rev_test)
see "Reverse DNA sequence:\n" + dna_rev_result + nl

// ========== المتممة (Complement) باستخدام IUPAC ==========
see nl + "=== Complement DNA Sequence (IUPAC) ===" + nl


dna_comp_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "DNA sequence string:\n" + dna_comp_test + nl
dna_comp_result = complement_sequence(dna_comp_test)
see "Complement DNA sequence:\n" + dna_comp_result + nl

// ========== المتممة العكسية (Reverse Complement) ==========
see nl + "=== Reverse-Complement DNA Sequence ===" + nl
func reverse_complement_sequence(seq)
    return reverse_sequence(complement_sequence(seq))
end

dna_revcomp_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTT"
see "DNA sequence string:\n" + dna_revcomp_test + nl
dna_revcomp_result = reverse_complement_sequence(dna_revcomp_test)
see "Reverse-Complement DNA sequence:\n" + dna_revcomp_result + nl

// ========== نسبة GC-content ==========
see nl + "=== GC Content ===" + nl



dna_pattern_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
dna_pattern = "AATTTTAA"
see "DNA sequence string:\n" + dna_pattern_test + nl
see "DNA sequence pattern: " + dna_pattern + nl
result_pattern = dna_has_pattern(dna_pattern_test, dna_pattern)
see "Result (1 = found, 0 = not found): " + string(result_pattern) + nl

// ========== ترجمة DNA إلى بروتين (Genetic Code) ==========
see nl + "=== Protein Translation ===" + nl

dna_gc_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTT"
see "DNA sequence string:\n" + dna_gc_test + nl
gc_val = gc_content(dna_gc_test)
see "GC-content:\n" + string(gc_val) + "%" + nl

// ========== البحث عن نمط (Pattern) ==========
see nl + "=== DNA Pattern Search ===" + nl

dna_trans_test = "ATGGAAGTATTTAAAGCGCCACCTATTGGGATATAAG"
see "DNA sequence string:\n" + dna_trans_test + nl
protein_result = translate_dna_to_protein(dna_trans_test)
see "Protein translation:\n" + protein_result + nl

// ========== نسخ DNA إلى RNA ==========
see nl + "=== RNA Transcription ===" + nl


dna_rna_test = "ATGGAAGTATTTAAAGCGCCACCTATTGGGATATAAG"
see "DNA sequence string:\n" + dna_rna_test + nl
rna_result = dna_to_rna(dna_rna_test)
see "RNA transcription:\n" + rna_result + nl

// ========== Label Encoding (ترميز تسميات) ==========
see nl + "=== Label Encoding ===" + nl


dna_label_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "DNA sequence string:\n" + dna_label_test + nl
label_encoded = label_encode_dna(dna_label_test)
see "Custom Label Encoding (A=0.25, C=0.5, G=0.75, T=1.0):\n"
// طباعة القائمة (مقتطف للاختصار)
see "["
for i = 1 to len(label_encoded)
    if i <= 10 or i > len(label_encoded)-5
        see string(label_encoded[i]) + " "
    elseif i = 11
        see "... "
    ok
next
see "] (total " + string(len(label_encoded)) + " values)" + nl

// ========== One-Hot Encoding ==========
see nl + "=== One-Hot Encoding ===" + nl

dna_rna_test = "ATGGAAGTATTTAAAGCGCCACCTATTGGGATATAAG"
see "DNA sequence string:\n" + dna_rna_test + nl
rna_result = dna_to_rna(dna_rna_test)
see "RNA transcription:\n" + rna_result + nl

// ========== Label Encoding (ترميز تسميات) ==========
see nl + "=== Label Encoding ===" + nl


dna_label_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "DNA sequence string:\n" + dna_label_test + nl
label_encoded = label_encode_dna(dna_label_test)
see "Custom Label Encoding (A=0.25, C=0.5, G=0.75, T=1.0):\n"
// طباعة القائمة (مقتطف للاختصار)
see "["
for i = 1 to len(label_encoded)
    if i <= 10 or i > len(label_encoded)-5
        see string(label_encoded[i]) + " "
    elseif i = 11
        see "... "
    ok
next
see "] (total " + string(len(label_encoded)) + " values)" + nl

// ========== One-Hot Encoding ==========
see nl + "=== One-Hot Encoding ===" + nl


dna_onehot_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTTTTT"
see "DNA sequence string:\n" + dna_onehot_test + nl
onehot_encoded = onehot_encode_dna(dna_onehot_test)
see "One-Hot Encoding (first 5 & last 5 vectors):\n"
for i = 1 to 5
    see " " + string(onehot_encoded[i]) + nl
next
see " ...\n"
for i = len(onehot_encoded)-4 to len(onehot_encoded)
    see " " + string(onehot_encoded[i]) + nl
next

// ========== K-mers (استخراج قطع بطول محدد) ==========
see nl + "=== K-mer Extraction ===" + nl

dna_kmer_test = "ATATATCCCGGGAATTTTCGTAGTTAGGCTGATTTTATTGGCGCGAAAATTT"
k = 6
see "DNA sequence string:\n" + dna_kmer_test + nl
see "K-mer length: " + string(k) + nl
kmer_list = get_k_mers(dna_kmer_test, k)
see "K-mer list (total " + string(len(kmer_list)) + "):\n"
for i = 1 to len(kmer_list)
    if i <= 10 or i > len(kmer_list)-5
        see "  " + kmer_list[i] + nl
    elseif i = 11
        see "  ...\n"
    ok
next

see nl + "Biology information executed successfully." + nl

// ========== دوال BMI و BMR ==========



func bmi(weight, height)
    return weight / (height * height)
end

func bmr(gender, weight, height, age)
    if gender = "male"
        return 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age)
    elseif gender = "female"
        return 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age)
    else
        return 0
    ok
end


/*
   يجب أن تحتوي سلسلة تسلسل الحمض النووي على أربعة نيوكليوتيدات قاعدية base four
   nucleotides [A, C, G, T]. تسمح هذه الدالة بالتحقق من تسلسل الحمض النووي 
   باستخدام أي قاعدة مخصصة محددة من النيوكليوتيدات.
*/
func is_dna(sequence)
    for i = 1 to len(sequence)
        c = sequence[i]
        if c != 'A' and c != 'T' and c != 'C' and c != 'G'
            return 0
        ok
    next
    return 1
end


/*
   تسمح الدالة أدناه بحساب نيوكليوتيدات تسلسل الحمض النووي DNA بأي قاعدة مخصصة محددة.
   سيتم إرجاع طول تسلسل الحمض النووي أيضًا. الدالة ترجع قيمة واحدة: قائمة تحتوي على [القاموس, الطول] إذا is_length=1.
*/
func count_nucleotides(sequence, base_list, is_length)
    counts = []
    for i = 1 to len(base_list)
        base = base_list[i]
        counts[base] = 0
    next
    for i = 1 to len(sequence)
        c = sequence[i]
        for j = 1 to len(base_list)
            if c = base_list[j]
                counts[c] = counts[c] + 1
                exit
            ok
        next
    next
    if is_length = 1
        return [counts, len(sequence)]
    else
        return counts
    ok
end
/*
   يعتمد استكمال تسلسل DNA على Degeneracies IUPAC.
*/
func complement_sequence(seq)
    comp = ""
    for i = 1 to len(seq)
        c = seq[i]
        switch c
            on 'A' comp = comp + "T"
            on 'T' comp = comp + "A"
            on 'C' comp = comp + "G"
            on 'G' comp = comp + "C"
            on 'R' comp = comp + "Y"
            on 'Y' comp = comp + "R"
            on 'K' comp = comp + "M"
            on 'M' comp = comp + "K"
            on 'S' comp = comp + "S"
            on 'W' comp = comp + "W"
            on 'B' comp = comp + "V"
            on 'V' comp = comp + "B"
            on 'D' comp = comp + "H"
            on 'H' comp = comp + "D"
            on 'N' comp = comp + "N"
            other comp = comp + "?"
        off
    next
    return comp
end

/*
   يمثل محتوى GC النسبة المئوية للقواعد النيتروجينية G و C في تسلسل DNA.
*/
func gc_content(seq)
    count = 0
    for i = 1 to len(seq)
        c = seq[i]
        if c = 'G' or c = 'C'
            count = count + 1
        ok
    next
    return (count * 100.0) / len(seq)
end


func dna_has_pattern(sequence, pattern)
    seq_len = len(sequence)
    pat_len = len(pattern)
    if pat_len > seq_len return 0 ok
    for i = 1 to seq_len - pat_len + 1
        if substr(sequence, i, pat_len) = pattern
            return 1
        ok
    next
    return 0
end

func translate_dna_to_protein(dna_seq)
    // جدول الشفرة الوراثية (الكودونات القياسية)
    genetic_code = []
    genetic_code["TTT"] = "F" ; genetic_code["TTC"] = "F"
    genetic_code["TTA"] = "L" ; genetic_code["TTG"] = "L" ; genetic_code["CTT"] = "L" ; genetic_code["CTC"] = "L" ; genetic_code["CTA"] = "L" ; genetic_code["CTG"] = "L"
    genetic_code["ATT"] = "I" ; genetic_code["ATC"] = "I" ; genetic_code["ATA"] = "I"
    genetic_code["ATG"] = "M"
    genetic_code["GTT"] = "V" ; genetic_code["GTC"] = "V" ; genetic_code["GTA"] = "V" ; genetic_code["GTG"] = "V"
    genetic_code["TCT"] = "S" ; genetic_code["TCC"] = "S" ; genetic_code["TCA"] = "S" ; genetic_code["TCG"] = "S"
    genetic_code["CCT"] = "P" ; genetic_code["CCC"] = "P" ; genetic_code["CCA"] = "P" ; genetic_code["CCG"] = "P"
    genetic_code["ACT"] = "T" ; genetic_code["ACC"] = "T" ; genetic_code["ACA"] = "T" ; genetic_code["ACG"] = "T"
    genetic_code["GCT"] = "A" ; genetic_code["GCC"] = "A" ; genetic_code["GCA"] = "A" ; genetic_code["GCG"] = "A"
    genetic_code["TAT"] = "Y" ; genetic_code["TAC"] = "Y"
    genetic_code["TAA"] = "*" ; genetic_code["TAG"] = "*" ; genetic_code["TGA"] = "*"
    genetic_code["CAT"] = "H" ; genetic_code["CAC"] = "H"
    genetic_code["CAA"] = "Q" ; genetic_code["CAG"] = "Q"
    genetic_code["AAT"] = "N" ; genetic_code["AAC"] = "N"
    genetic_code["AAA"] = "K" ; genetic_code["AAG"] = "K"
    genetic_code["GAT"] = "D" ; genetic_code["GAC"] = "D"
    genetic_code["GAA"] = "E" ; genetic_code["GAG"] = "E"
    genetic_code["TGT"] = "C" ; genetic_code["TGC"] = "C"
    genetic_code["TGG"] = "W"
    genetic_code["CGT"] = "R" ; genetic_code["CGC"] = "R" ; genetic_code["CGA"] = "R" ; genetic_code["CGG"] = "R" ; genetic_code["AGA"] = "R" ; genetic_code["AGG"] = "R"
    genetic_code["AGT"] = "S" ; genetic_code["AGC"] = "S"
    genetic_code["GGT"] = "G" ; genetic_code["GGC"] = "G" ; genetic_code["GGA"] = "G" ; genetic_code["GGG"] = "G"

    protein = ""
    for i = 1 to len(dna_seq) step 3
        if i+2 > len(dna_seq) exit ok
        codon = substr(dna_seq, i, 3)
        aa = genetic_code[codon]
        if aa = nil aa = "?" ok
        protein = protein + aa
    next
    return protein
end



func dna_to_rna(dna_seq)
    rna = ""
    for i = 1 to len(dna_seq)
        c = dna_seq[i]
        if c = 'T'
            rna = rna + "U"
        else
            rna = rna + c
        ok
    next
    return rna
end


func label_encode_dna(dna_seq)
    // تعيين A=0.25, C=0.5, G=0.75, T=1.0
    encoding = []
    for i = 1 to len(dna_seq)
        c = dna_seq[i]
        if c = 'A'
            encoding = encoding + [0.25]
        elseif c = 'C'
            encoding = encoding + [0.5]
        elseif c = 'G'
            encoding = encoding + [0.75]
        elseif c = 'T'
            encoding = encoding + [1.0]
        else
            encoding = encoding + [0.0]
        ok
    next
    return encoding
end

func onehot_encode_dna(dna_seq)
    // ترتيب القواعد: A, C, G, T
    mapping = []
    mapping["A"] = [1.0, 0.0, 0.0, 0.0]
    mapping["C"] = [0.0, 1.0, 0.0, 0.0]
    mapping["G"] = [0.0, 0.0, 1.0, 0.0]
    mapping["T"] = [0.0, 0.0, 0.0, 1.0]
    encoding = []
    for i = 1 to len(dna_seq)
        c = dna_seq[i]
        if mapping[c] != nil
            encoding = encoding + [mapping[c]]
        else
            encoding = encoding + [[0.0, 0.0, 0.0, 0.0]]
        ok
    next
    return encoding
end

func get_k_mers(sequence, k)
    kmer_list = []
    for i = 1 to len(sequence) - k + 1
        kmer = substr(sequence, i, k)
        kmer_list = kmer_list + [kmer]
    next
    return kmer_list
end


