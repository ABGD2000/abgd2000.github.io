class FontManager
    cache = []
    func init
    func loadForText(id, path, size, sampleText)
   see "id : " see id see nl
        key = id + "|" + path + "|" + size
        for c in cache
            if c["key"] = key return c["handle"] ok
        next
        charset = uniqueCharset(sampleText)
        font = NULL
        try

            font = LoadFontExForText(path, size, charset)
             
        catch

            see "[FontManager] LoadFontExForText unavailable — falling back" + nl
            font = LoadFontEx(path, size, 0, 0)
        end
        if font = NULL font = LoadFont(path) ok
        add(cache, ["key"=key, "handle"=font])
        return font
    end
    func loadArabic(id, path, size)
    
        return loadForText(id, path, size, defaultArabicSample())
    end
    func loadAscii(id, path, size)
    
        key = id + "|" + path + "|" + size + "|ascii"
        for c in cache
            if c["key"] = key return c["handle"] ok
        next
        font = LoadFontEx(path, size, 0, 0)
        add(cache, ["key"=key, "handle"=font])
        return font
    end
    func getbyid(id)
        for c in cache
            if left(c["key"], len(id) + 1) = id + "|" return c["handle"] ok
        next
        return NULL
    end
    func unloadAll()
        for c in cache UnloadFont(c["handle"]) next
        cache = []
    end
    func defaultArabicSample()
        return "ابتثجحخدذرزسشصضطظعغفقكلمنهوي" +
               "أإآؤئءىة" + "ًٌٍَُِّْ" +
               "٠١٢٣٤٥٦٧٨٩" + "0123456789" +
               "ABCDEFGHIJKLMNOPQRSTUVWXYZ" +
               "abcdefghijklmnopqrstuvwxyz" +
               " .,:;!?()[]{}<>/\\|-_=+*&^%$#@~`'"
    end
end
