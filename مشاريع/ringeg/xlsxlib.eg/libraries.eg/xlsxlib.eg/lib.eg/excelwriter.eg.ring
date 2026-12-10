/*
    XLSXLib - ﺍﻛﺴﻞ Library for Ring ﺑﺮﻣﺠﺔ Language
*/

# ============================================================================
# كاتب_إكسل class
# ============================================================================

class كاتب_إكسل

    # Sheet management
    ﺻﻔﺎﺋﺢ
    nCurrentSheet
    
    # ﻣﺸﺘﺮﻙ ﺳ﻿ﻼﺳﻞ
    aSharedStrings
    
    # Styles
    ﺍﻟﺨﻄﻮﻁ
    ﻳﻤ﻿ﻸ
    ﺍﻟﺤﺪﻭﺩ
    aCellStyles
    ﺍ﻿ﻷﺭﻗﺎﻡ_ﺗﻨﺴﻴﻘﺎﺕ
    nNextFormatId
    
    # Images
    ﺻﻮﺭ
    ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ
    
    # ﻭﺛﻴﻘﺔ properties
    ﻣﺸﺎﺭﻙ_ﻣﺆﻟﻒ
    العنوان
    ﺳﻲ_ﺷﺮﻛﺔ
    
    func init
        ﺻﻔﺎﺋﺢ = []
        nCurrentSheet = 0
        aSharedStrings = []
        ﺻﻮﺭ = []
        ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ = 0
        ﻣﺸﺎﺭﻙ_ﻣﺆﻟﻒ = "ر للتحيل البيانات"
        العنوان = "Workbook"
        ﺳﻲ_ﺷﺮﻛﺔ = ""
        
        # Initialize ﺗﻘﺼﻴﺮ styles
        ﺍﻟﺨﻄﻮﻁ = [
            [:name = "Calibri", :size = 11, :ﻋﺮﻳﺾ = 0, :italic = 0, :color = "000000"]
        ]
        ﻳﻤ﻿ﻸ = [
            [:pattern = "none"],
            [:pattern = "gray125"]
        ]
        ﺍﻟﺤﺪﻭﺩ = [
            [:left = "", :right = "", :top = "", :bottom = ""]
        ]
        aCellStyles = [
            [:fontId = 0, :fillId = 0, :borderId = 0, :numFmtId = 0, :ﻣﺤﺎﺫﺍﺓ = "", :valign = "", :َﻃّﻮﻕ = 0]
        ]
        ﺍ﻿ﻷﺭﻗﺎﻡ_ﺗﻨﺴﻴﻘﺎﺕ = []
        nNextFormatId = 164
        
        return self
    
    # ========================================================================
    # ﻭﺛﻴﻘﺔ Properties
    # ========================================================================
    
    func تعيين_المؤلف اسم_المؤلف
        ﻣﺸﺎﺭﻙ_ﻣﺆﻟﻒ = اسم_المؤلف
        return self
    
    func تعيين_العنوان اسم_العنوان
        العنوان = اسم_العنوان
        return self
    
    func تعيين_الشركة اسم_الشركة
        ﺳﻲ_ﺷﺮﻛﺔ = اسم_الشركة
        return self
    
    # ========================================================================
    # Sheet Management
    # ========================================================================
    
    func إضافة_ورقة name
        sheet = [
            :name = name,
            :ﺍﻟﺨ﻿ﻼﻳﺎ = [],
            :colWidths = [],
            :RowHeights = [],
            :mergedCells = [],
            :ﺗﻠﻘﺎﺋﻴﺔ_ﺗﺼﻔﻴﺔ = NULL,
            :ﺟﺰء_ﺗﺠﻤﻴﺪ = NULL,
            :images = []
        ]
        ﺻﻔﺎﺋﺢ + sheet
        nCurrentSheet = len(ﺻﻔﺎﺋﺢ)
        return self
    
    func ﻭﺭﻗﺔ_ﺣﺪﺩ index
        if index >= 1 && index <= len(ﺻﻔﺎﺋﺢ)
            nCurrentSheet = index
        ok
        return self
    
    func ﺍ﻿ﻻﺳﻢ_ﺣﺴﺐ_ﻭﺭﻗﺔ_ﺣﺪﺩ name
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            if ﺻﻔﺎﺋﺢ[ﺃﻧﺎ][:name] = name
                nCurrentSheet = ﺃﻧﺎ
                exit
            ok
        next
        return self
    
    func getSheetCount
        return len(ﺻﻔﺎﺋﺢ)
    
    # ========================================================================
    # ﺧﻠﻴﺔ ﺍﻟﻌﻤﻠﻴﺎﺕ
    # ========================================================================
    
    func تعيين_خلية row, col, ﻗﻴﻤﺔ
        if nCurrentSheet = 0 return self ok
        
        ﺧﻠﻴﺔ = [:row = row, :col = col, :ﻗﻴﻤﺔ = ﻗﻴﻤﺔ, :type = "ﺧﻴﻂ", :ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ = 0, :ﺻﻴﻐﺔ = ""]
        
        if isNumber(ﻗﻴﻤﺔ)
            ﺧﻠﻴﺔ[:type] = "ﺭﻗﻢ"
        elseif isString(ﻗﻴﻤﺔ)
            if left(ﻗﻴﻤﺔ, 1) = "="
                ﺧﻠﻴﺔ[:type] = "ﺻﻴﻐﺔ"
                ﺧﻠﻴﺔ[:ﺻﻴﻐﺔ] = substr(ﻗﻴﻤﺔ, 2)
                ﺧﻠﻴﺔ[:ﻗﻴﻤﺔ] = ""
            else
                ﺧﻠﻴﺔ[:type] = "ﺧﻴﻂ"
                ﺧﻠﻴﺔ[:ﻗﻴﻤﺔ] = addSharedString(ﻗﻴﻤﺔ)
            ok
        ok
        
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺍﻟﺨ﻿ﻼﻳﺎ] + ﺧﻠﻴﺔ
        return self
    
    func setCellWithStyle row, col, ﻗﻴﻤﺔ, ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ
        if nCurrentSheet = 0 return self ok
        
        ﺧﻠﻴﺔ = [:row = row, :col = col, :ﻗﻴﻤﺔ = ﻗﻴﻤﺔ, :type = "ﺧﻴﻂ", :ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ = ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ, :ﺻﻴﻐﺔ = ""]
        
        if isNumber(ﻗﻴﻤﺔ)
            ﺧﻠﻴﺔ[:type] = "ﺭﻗﻢ"
        elseif isString(ﻗﻴﻤﺔ)
            if left(ﻗﻴﻤﺔ, 1) = "="
                ﺧﻠﻴﺔ[:type] = "ﺻﻴﻐﺔ"
                ﺧﻠﻴﺔ[:ﺻﻴﻐﺔ] = substr(ﻗﻴﻤﺔ, 2)
                ﺧﻠﻴﺔ[:ﻗﻴﻤﺔ] = ""
            else
                ﺧﻠﻴﺔ[:type] = "ﺧﻴﻂ"
                ﺧﻠﻴﺔ[:ﻗﻴﻤﺔ] = addSharedString(ﻗﻴﻤﺔ)
            ok
        ok
        
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺍﻟﺨ﻿ﻼﻳﺎ] + ﺧﻠﻴﺔ
        return self
    
    func setFormula row, col, ﺻﻴﻐﺔ
        return تعيين_خلية(row, col, "=" + ﺻﻴﻐﺔ)
    
    func setNumber row, col, ﻗﻴﻤﺔ
        if nCurrentSheet = 0 return self ok
        
        ﺧﻠﻴﺔ = [:row = row, :col = col, :ﻗﻴﻤﺔ = ﻗﻴﻤﺔ, :type = "ﺭﻗﻢ", :ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ = 0, :ﺻﻴﻐﺔ = ""]
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺍﻟﺨ﻿ﻼﻳﺎ] + ﺧﻠﻴﺔ
        return self
    
    func setDate row, col, ﺳﻨﺔ, month, ﻳﻮﻡ
        # ﺍﻛﺴﻞ ﻣﺨﺎﺯﻥ ﺑﻠﺢ ﻣﺜﻞ ﺭﻗﻢ of ﺃﻳﺎﻡ ﻣﻨﺬ 1900-01-01
        # This is ﺃ ﻣﺒﺴﻂ ﺣﺴﺎﺏ
        if nCurrentSheet = 0 return self ok
        
        dateValue = (ﺳﻨﺔ - 1900) * 365 + ﺃﺭﺿﻴﺔ((ﺳﻨﺔ - 1900) / 4) + 
                    getDaysBeforeMonth(month, ﺳﻨﺔ) + ﻳﻮﻡ + 1
        
        ﺧﻠﻴﺔ = [:row = row, :col = col, :ﻗﻴﻤﺔ = dateValue, :type = "ﺭﻗﻢ", :ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ = 0, :ﺻﻴﻐﺔ = ""]
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺍﻟﺨ﻿ﻼﻳﺎ] + ﺧﻠﻴﺔ
        return self
    
    func getDaysBeforeMonth month, ﺳﻨﺔ
        ﺃﻳﺎﻡ = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334]
        ﻧﺘﻴﺠﺔ = ﺃﻳﺎﻡ[month]
        # ﻳﻀﻴﻒ leap ﻳﻮﻡ if ﻣ﻿ﻼﺋﻢ
        if month > 2 && ((ﺳﻨﺔ % 4 = 0 && ﺳﻨﺔ % 100 != 0) || ﺳﻨﺔ % 400 = 0)
            ﻧﺘﻴﺠﺔ++
        ok
        return ﻧﺘﻴﺠﺔ
    
    # ========================================================================
    # ﻛﺒﻴﺮ_ﺣﺠﻢ Data ﺍﻟﻌﻤﻠﻴﺎﺕ
    # ========================================================================
    
    func importList data, startRow, startCol, hasHeader
        if nCurrentSheet = 0 return self ok
        if hasHeader = NULL hasHeader = 0 ok
        
        row = startRow
        dataLen = len(data)
        for ﺃﻧﺎ = 1 to dataLen
            RowData = data[ﺃﻧﺎ]
            col = startCol
            RowDataLen = len(RowData)
            for j = 1 to RowDataLen
                if hasHeader && ﺃﻧﺎ = 1
                    # ﺭﺃﺱ row - ﻳﺴﺘﺨﺪﻡ ﻋﺮﻳﺾ style
                    ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ = createStyle([:ﻋﺮﻳﺾ = 1, :bgColor = "D9E1F2"])
                    setCellWithStyle(row, col, RowData[j], ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ)
                else
                    تعيين_خلية(row, col, RowData[j])
                ok
                col++
            next
            row++
        next
        return self
    
    func setRow row, ﻗﻴﻢ, startCol
        if startCol = NULL startCol = 1 ok
        col = startCol
        valueLen = len(ﻗﻴﻢ)
        for ﺃﻧﺎ = 1 to valueLen
            تعيين_خلية(row, col, ﻗﻴﻢ[ﺃﻧﺎ])
            col++
        next
        return self
    
    func setColumn col, ﻗﻴﻢ, startRow
        if startRow = NULL startRow = 1 ok
        row = startRow
        valueLen = len(ﻗﻴﻢ)
        for ﺃﻧﺎ = 1 to valueLen
            تعيين_خلية(row, col, ﻗﻴﻢ[ﺃﻧﺎ])
            row++
        next
        return self
    
    # ========================================================================
    # ﺍﻟﺘﺼﻤﻴﻢ
    # ========================================================================
    
    func createStyle ﺧﻴﺎﺭﺍﺕ
        if ﺧﻴﺎﺭﺍﺕ = NULL ﺧﻴﺎﺭﺍﺕ = [] ok
        
        # Create font
        fontId = 0
        hasFontChanges = 0
        if ﺧﻴﺎﺭﺍﺕ[:ﻋﺮﻳﺾ] = 1 hasFontChanges = 1 ok
        if ﺧﻴﺎﺭﺍﺕ[:italic] = 1 hasFontChanges = 1 ok
        if ﺧﻴﺎﺭﺍﺕ[:fontSize] != NULL hasFontChanges = 1 ok
        if ﺧﻴﺎﺭﺍﺕ[:fontName] != NULL hasFontChanges = 1 ok
        if ﺧﻴﺎﺭﺍﺕ[:fontColor] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:fontColor]) hasFontChanges = 1 ok
        
        if hasFontChanges
            font = [:name = "Calibri", :size = 11, :ﻋﺮﻳﺾ = 0, :italic = 0, :color = "000000"]
            if ﺧﻴﺎﺭﺍﺕ[:fontName] != NULL font[:name] = ﺧﻴﺎﺭﺍﺕ[:fontName] ok
            if ﺧﻴﺎﺭﺍﺕ[:fontSize] != NULL font[:size] = ﺧﻴﺎﺭﺍﺕ[:fontSize] ok
            if ﺧﻴﺎﺭﺍﺕ[:ﻋﺮﻳﺾ] = 1 font[:ﻋﺮﻳﺾ] = 1 ok
            if ﺧﻴﺎﺭﺍﺕ[:italic] = 1 font[:italic] = 1 ok
            if ﺧﻴﺎﺭﺍﺕ[:fontColor] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:fontColor])
                font[:color] = excelColorToHex(ﺧﻴﺎﺭﺍﺕ[:fontColor])
            ok
            ﺍﻟﺨﻄﻮﻁ + font
            fontId = len(ﺍﻟﺨﻄﻮﻁ) - 1
        ok
        
        # Create fill
        fillId = 0
        if ﺧﻴﺎﺭﺍﺕ[:bgColor] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:bgColor])
            fill = [:pattern = "solid", :color = excelColorToHex(ﺧﻴﺎﺭﺍﺕ[:bgColor])]
            ﻳﻤ﻿ﻸ + fill
            fillId = len(ﻳﻤ﻿ﻸ) - 1
        ok
        
        # Create border
        borderId = 0
        if ﺧﻴﺎﺭﺍﺕ[:border] != NULL || (ﺧﻴﺎﺭﺍﺕ[:borderColor] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:borderColor]))
            borderStyle = "thin"
            if ﺧﻴﺎﺭﺍﺕ[:border] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:border])
                borderStyle = ﺧﻴﺎﺭﺍﺕ[:border]
            ok
            borderColor = "000000"
            if ﺧﻴﺎﺭﺍﺕ[:borderColor] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:borderColor])
                borderColor = excelColorToHex(ﺧﻴﺎﺭﺍﺕ[:borderColor])
            ok
            border = [:left = borderStyle, :right = borderStyle, :top = borderStyle, :bottom = borderStyle, :color = borderColor]
            ﺍﻟﺤﺪﻭﺩ + border
            borderId = len(ﺍﻟﺤﺪﻭﺩ) - 1
        ok
        
        # ﺭﻗﻢ ﺷﻜﻞ
        numFmtId = 0
        if ﺧﻴﺎﺭﺍﺕ[:numberFormat] != NULL
            numFmtId = ﺧﻴﺎﺭﺍﺕ[:numberFormat]
        ok
        
        # ﺗﻨﺴﻴﻖ
        ﻣﺤﺎﺫﺍﺓ = ""
        valign = ""
        َﻃّﻮﻕ = 0
        if ﺧﻴﺎﺭﺍﺕ[:ﻣﺤﺎﺫﺍﺓ] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:ﻣﺤﺎﺫﺍﺓ]) ﻣﺤﺎﺫﺍﺓ = ﺧﻴﺎﺭﺍﺕ[:ﻣﺤﺎﺫﺍﺓ] ok
        if ﺧﻴﺎﺭﺍﺕ[:valign] != NULL && isString(ﺧﻴﺎﺭﺍﺕ[:valign]) valign = ﺧﻴﺎﺭﺍﺕ[:valign] ok
        if ﺧﻴﺎﺭﺍﺕ[:َﻃّﻮﻕ] = 1 َﻃّﻮﻕ = 1 ok
        
        # Create ﺧﻠﻴﺔ style
        style = [:fontId = fontId, :fillId = fillId, :borderId = borderId, 
                 :numFmtId = numFmtId, :ﻣﺤﺎﺫﺍﺓ = ﻣﺤﺎﺫﺍﺓ, :valign = valign, :َﻃّﻮﻕ = َﻃّﻮﻕ]
        aCellStyles + style
        
        return len(aCellStyles) - 1
    
    func createHeaderStyle
        return createStyle([:ﻋﺮﻳﺾ = 1, :bgColor = "4472C4", :fontColor = "FFFFFF", :ﻣﺤﺎﺫﺍﺓ = "center"])
    
    func createCurrencyStyle
        return createStyle([:numberFormat = EXCEL_FORMAT_CURRENCY])
    
    func createPercentageStyle
        return createStyle([:numberFormat = EXCEL_FORMAT_PERCENTAGE])
    
    func createDateStyle
        return createStyle([:numberFormat = EXCEL_FORMAT_DATE])
    
    # ========================================================================
    # Column && Row ﺍﻟﺘﻨﺴﻴﻖ
    # ========================================================================
    
    func setColumnWidth col, ﻋﺮﺽ
        if nCurrentSheet = 0 return self ok
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:colWidths] + [col, ﻋﺮﺽ]
        return self
    
    func setRowHeight row, ﺍﺭﺗﻔﺎﻉ
        if nCurrentSheet = 0 return self ok
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:RowHeights] + [row, ﺍﺭﺗﻔﺎﻉ]
        return self
    
    func autoFitColumn col
        # ﺗﻌﻴﻴﻦ ﺃ ﻣﻌﻘﻮﻝ auto-ﻣ﻿ﻼﺋﻢ ﻋﺮﺽ (ﺗﻘﺮﻳﺒﻲ)
        return setColumnWidth(col, 12)
    
    # ========================================================================
    # Merged ﺍﻟﺨ﻿ﻼﻳﺎ
    # ========================================================================
    
    func mergeCells row1, col1, row2, col2
        if nCurrentSheet = 0 return self ok
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:mergedCells] + [row1, col1, row2, col2]
        return self
    
    # ========================================================================
    # Auto ﻓﻠﺘﺮ
    # ========================================================================
    
    func setAutoFilter row1, col1, row2, col2
        if nCurrentSheet = 0 return self ok
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺗﻠﻘﺎﺋﻴﺔ_ﺗﺼﻔﻴﺔ] = [row1, col1, row2, col2]
        return self
    
    # ========================================================================
    # ﺗﺠﻤﻴﺪ ﺃﺟﺰﺍء
    # ========================================================================
    
    func freezePanes row, col
        /*
            ﺗﺠﻤﻴﺪ ﺻﻔﻮﻑ ﻓﻮﻕ && columns to ﺍﻝ left of ﺍﻝ ﻣﺤﺪﺩ ﺧﻠﻴﺔ
            freezePanes(2, 1) ﻳﺘﺠﻤﺪ ﺍﻝ ﺃﻭ﻿ًﻻ row
            freezePanes(1, 2) ﻳﺘﺠﻤﺪ ﺍﻝ ﺃﻭ﻿ًﻻ column
            freezePanes(2, 2) ﻳﺘﺠﻤﺪ ﺃﻭ﻿ًﻻ row && ﺃﻭ﻿ًﻻ column
        */
        if nCurrentSheet = 0 return self ok
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:ﺟﺰء_ﺗﺠﻤﻴﺪ] = [row, col]
        return self
    
    func TopRowﺗﺠﻤﻴﺪ
        return freezePanes(2, 1)
    
    func FirstColumnﺗﺠﻤﻴﺪ
        return freezePanes(1, 2)
    
    # ========================================================================
    # Images
    # ========================================================================
    
    func addImage imagePath, row, col, ﻋﺮﺽ, ﺍﺭﺗﻔﺎﻉ
        /*
            ﻳﻀﻴﻒ ﺍﻥ image to ﺍﻝ current sheet
            imagePath: ﻃﺮﻳﻖ to image ﻣﻠﻒ (png, jpg, bmp, gif)
            row, col: ﺧﻠﻴﺔ ﻣﻮﺿﻊ for ﺍﻝ image
            ﻋﺮﺽ: ﻋﺮﺽ in ﺍﻟﺨ﻿ﻼﻳﺎ (ﺗﻘﺼﻴﺮ 5)
            ﺍﺭﺗﻔﺎﻉ: ﺍﺭﺗﻔﺎﻉ in ﺍﻟﺨ﻿ﻼﻳﺎ (ﺗﻘﺼﻴﺮ 5)
        */
        if nCurrentSheet = 0 return self ok
        if ﻋﺮﺽ = NULL ﻋﺮﺽ = 5 ok
        if ﺍﺭﺗﻔﺎﻉ = NULL ﺍﺭﺗﻔﺎﻉ = 5 ok
        
        if !fexists(imagePath)
            ? "Warning: Image ﻣﻠﻒ ! ﻭﺟﺪ: " + imagePath
            return self
        ok
        
        imageData = read(imagePath)
        if len(imageData) = 0
            ? "Warning: Could ! read image ﻣﻠﻒ: " + imagePath
            return self
        ok
        
        ﺗﺤﻮﻳﻠﺔ = lower(excelGetImageExtension(imagePath))
        contentType = "image/png"
        
        ُﻳﺤّﻮﻝ ﺗﺤﻮﻳﻠﺔ
            on "png"
                contentType = "image/png"
            on "jpg"
                contentType = "image/jpeg"
            on "jpeg"
                contentType = "image/jpeg"
            on "gif"
                contentType = "image/gif"
            on "bmp"
                contentType = "image/bmp"
        off
        
        ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ++
        
        img = [
            :id = ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ,
            :ﺍﻟﻤﻠﻒ_ﺍﺳﻢ = "image" + ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ + "." + ﺗﺤﻮﻳﻠﺔ,
            :data = imageData,
            :contentType = contentType,
            :row = row,
            :col = col,
            :ﻋﺮﺽ = ﻋﺮﺽ,
            :ﺍﺭﺗﻔﺎﻉ = ﺍﺭﺗﻔﺎﻉ,
            :sheet = nCurrentSheet
        ]
        
        ﺻﻮﺭ + img
        ﺻﻔﺎﺋﺢ[nCurrentSheet][:images] + ﺍﻛﺘﺴﺒﺖ_ﻟﻘﺪ
        
        return self
    
    func addImageCentered imagePath, row, col, ﻋﺮﺽ, ﺍﺭﺗﻔﺎﻉ
        return addImage(imagePath, row, col, ﻋﺮﺽ, ﺍﺭﺗﻔﺎﻉ)
          
    # ========================================================================
    # ﻳﺤﻔﻆ ﻭﺛﻴﻘﺔ
    # ========================================================================
    
    func يحفظ ﺍﻟﻤﻠﻒ_ﺍﺳﻢ
        خطوة_مسار = خطوة_مسار()
        
        # Create ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ ﺩﻟﻴﻞ ﺑﻨﺎء
        tempDir = ﺍﻟﻤﻠﻒ_ﺍﺳﻢ + "_temp" + خطوة_مسار
        إكسل_إنشاء_مجلد(tempDir)
        إكسل_إنشاء_مجلد(tempDir + "_rels")
        إكسل_إنشاء_مجلد(tempDir + "docProps")
        إكسل_إنشاء_مجلد(tempDir + "xl")
        إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "_rels")
        إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "worksheets")
        
        # Create media ﺍﻟﻤﺠﻠﺪ if ﻧﺤﻦ ﻳﻤﻠﻚ images
        if len(ﺻﻮﺭ) > 0
            إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "media")
            إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "drawings")
            إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "drawings" + خطوة_مسار + "_rels")
        ok
        
        # Write ﺍﻟﺠﻤﻴﻊ XML ﻣﻠﻔﺎﺕ
        writeContentTypes(tempDir)
        writeRels(tempDir)
        writeWorkbookRels(tempDir)
        writeWorkbook(tempDir)
        writeSharedStrings(tempDir)
        writeStyles(tempDir)
        writeCore(tempDir)
        writeApp(tempDir)
        
        # Write worksheets
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            writeWorksheet(tempDir, ﺃﻧﺎ)
        next
        
        # Write drawings if ﻧﺤﻦ ﻳﻤﻠﻚ images
        if len(ﺻﻮﺭ) > 0
            writeDrawings(tempDir)
        ok
        
        # Create َﺃِﺯﻳﺰ ﻣﻠﻒ
        ﻧﺘﻴﺠﺔ = createZip(tempDir, ﺍﻟﻤﻠﻒ_ﺍﺳﻢ)
        
        # ﻳﻨﻈﻒ up ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ ﺩﻟﻴﻞ
        if isWindows()
            system('rmdir /s /q "' + tempDir + '" 2>nul')
        else
            system("rm -rf '" + tempDir + "'")
        ok
        
        return ﻧﺘﻴﺠﺔ
    
    # ========================================================================
    # Helper: ﻳﻀﻴﻒ ﻣﺸﺘﺮﻙ ﺧﻴﻂ
    # ========================================================================
    
    func addSharedString ﺷﺎﺭﻉ
        ﺷﺎﺭﻉ = "" + ﺷﺎﺭﻉ
        stringsLen = len(aSharedStrings)
        for ﺃﻧﺎ = 1 to stringsLen
            if aSharedStrings[ﺃﻧﺎ] = ﺷﺎﺭﻉ
                return ﺃﻧﺎ - 1
            ok
        next
        aSharedStrings + ﺷﺎﺭﻉ
        return len(aSharedStrings) - 1
    
    # ========================================================================
    # XML ﺟﻴﻞ Methods
    # ========================================================================
    
    func writeContentTypes tempDir
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        c += '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        c += '<Default Extension="xml" ContentType="application/xml"/>'
        
        # Image types
        imagesLen = len(ﺻﻮﺭ)
        hasPng = 0
        hasJpg = 0
        hasGif = 0
        hasBmp = 0
        
        for ﺃﻧﺎ = 1 to imagesLen
            ct = ﺻﻮﺭ[ﺃﻧﺎ][:contentType]
            if ct = "image/png" && !hasPng
                c += '<Default Extension="png" ContentType="image/png"/>'
                hasPng = 1
            ok
            if ct = "image/jpeg" && !hasJpg
                c += '<Default Extension="jpg" ContentType="image/jpeg"/>'
                c += '<Default Extension="jpeg" ContentType="image/jpeg"/>'
                hasJpg = 1
            ok
            if ct = "image/gif" && !hasGif
                c += '<Default Extension="gif" ContentType="image/gif"/>'
                hasGif = 1
            ok
            if ct = "image/bmp" && !hasBmp
                c += '<Default Extension="bmp" ContentType="image/bmp"/>'
                hasBmp = 1
            ok
        next
        
        c += '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        c += '<Override PartName="/xl/sharedStrings.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sharedStrings+xml"/>'
        c += '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
        c += '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
        c += '<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
        
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            c += '<Override PartName="/xl/worksheets/sheet' + ﺃﻧﺎ + '.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            
            # Drawing for this sheet if it ﻟﺪﻳﻪ images
            SheetImagesLen = len(ﺻﻔﺎﺋﺢ[ﺃﻧﺎ][:images])
            if SheetImagesLen > 0
                c += '<Override PartName="/xl/drawings/drawing' + ﺃﻧﺎ + '.xml" ContentType="application/vnd.openxmlformats-officedocument.drawing+xml"/>'
            ok
        next
        
        c += '</Types>'
        
        write(tempDir + "[Content_Types].xml", c)
    
    func writeRels tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        c += '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
        c += '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
        c += '<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>'
        c += '</Relationships>'
        
        write(tempDir + "_rels" + خطوة_مسار + ".rels", c)
    
    func writeWorkbookRels tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        
        relId = 1
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            c += '<Relationship Id="rId' + relId + '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet' + ﺃﻧﺎ + '.xml"/>'
            relId++
        next
        
        c += '<Relationship Id="rId' + relId + '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/sharedStrings" Target="sharedStrings.xml"/>'
        relId++
        c += '<Relationship Id="rId' + relId + '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
        
        c += '</Relationships>'
        
        write(tempDir + "xl" + خطوة_مسار + "_rels" + خطوة_مسار + "workbook.xml.rels", c)
    
    func writeWorkbook tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        c += '<sheets>'
        
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            c += '<sheet name="' + إكسل_تهيئة_الوصفية(ﺻﻔﺎﺋﺢ[ﺃﻧﺎ][:name]) + '" sheetId="' + ﺃﻧﺎ + '" r:id="rId' + ﺃﻧﺎ + '"/>'
        next
        
        c += '</sheets>'
        c += '</workbook>'
        
        write(tempDir + "xl" + خطوة_مسار + "workbook.xml", c)
    
    func writeSharedStrings tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        stringsLen = len(aSharedStrings)
        c += '<sst xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" count="' + stringsLen + '" uniqueCount="' + stringsLen + '">'
        
        for ﺃﻧﺎ = 1 to stringsLen
            c += '<si><t>' + إكسل_تهيئة_الوصفية(aSharedStrings[ﺃﻧﺎ]) + '</t></si>'
        next
        
        c += '</sst>'
        
        write(tempDir + "xl" + خطوة_مسار + "sharedStrings.xml", c)
    
    func writeStyles tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
        
        # ﺭﻗﻢ ﺍﻟﺘﻨﺴﻴﻘﺎﺕ
        numFmtsLen = len(ﺍ﻿ﻷﺭﻗﺎﻡ_ﺗﻨﺴﻴﻘﺎﺕ)
        if numFmtsLen > 0
            c += '<numFmts count="' + numFmtsLen + '">'
            for ﺃﻧﺎ = 1 to numFmtsLen
                c += '<numFmt numFmtId="' + ﺍ﻿ﻷﺭﻗﺎﻡ_ﺗﻨﺴﻴﻘﺎﺕ[ﺃﻧﺎ][:id] + '" formatCode="' + إكسل_تهيئة_الوصفية(ﺍ﻿ﻷﺭﻗﺎﻡ_ﺗﻨﺴﻴﻘﺎﺕ[ﺃﻧﺎ][:code]) + '"/>'
            next
            c += '</numFmts>'
        ok
        
        # ﺍﻟﺨﻄﻮﻁ
        FontsLen = len(ﺍﻟﺨﻄﻮﻁ)
        c += '<fonts count="' + FontsLen + '">'
        for ﺃﻧﺎ = 1 to FontsLen
            ﻭ = ﺍﻟﺨﻄﻮﻁ[ﺃﻧﺎ]
            c += '<font>'
            if ﻭ[:ﻋﺮﻳﺾ] c += '<ﺏ/>' ok
            if ﻭ[:italic] c += '<ﺃﻧﺎ/>' ok
            c += '<sz val="' + ﻭ[:size] + '"/>'
            c += '<color rgb="FF' + ﻭ[:color] + '"/>'
            c += '<name val="' + ﻭ[:name] + '"/>'
            c += '</font>'
        next
        c += '</fonts>'
        
        # ﻳﻤ﻿ﻸ
        Lenﻳﻤ﻿ﻸ = len(ﻳﻤ﻿ﻸ)
        c += '<fills count="' + Lenﻳﻤ﻿ﻸ + '">'
        for ﺃﻧﺎ = 1 to Lenﻳﻤ﻿ﻸ
            ﻭ = ﻳﻤ﻿ﻸ[ﺃﻧﺎ]
            c += '<fill>'
            if ﻭ[:pattern] = "solid"
                c += '<patternFill patternType="solid">'
                c += '<fgColor rgb="FF' + ﻭ[:color] + '"/>'
                c += '<bgColor indexed="64"/>'
                c += '</patternFill>'
            elseif ﻭ[:pattern] = "gray125"
                c += '<patternFill patternType="gray125"/>'
            else
                c += '<patternFill patternType="none"/>'
            ok
            c += '</fill>'
        next
        c += '</fills>'
        
        # ﺍﻟﺤﺪﻭﺩ
        borderLen = len(ﺍﻟﺤﺪﻭﺩ)
        c += '<borders count="' + borderLen + '">'
        for ﺃﻧﺎ = 1 to borderLen
            ﺏ = ﺍﻟﺤﺪﻭﺩ[ﺃﻧﺎ]
            c += '<border>'
            if len(ﺏ[:left]) > 0
                c += '<left style="' + ﺏ[:left] + '"><color auto="1"/></left>'
            else
                c += '<left/>'
            ok
            if len(ﺏ[:right]) > 0
                c += '<right style="' + ﺏ[:right] + '"><color auto="1"/></right>'
            else
                c += '<right/>'
            ok
            if len(ﺏ[:top]) > 0
                c += '<top style="' + ﺏ[:top] + '"><color auto="1"/></top>'
            else
                c += '<top/>'
            ok
            if len(ﺏ[:bottom]) > 0
                c += '<bottom style="' + ﺏ[:bottom] + '"><color auto="1"/></bottom>'
            else
                c += '<bottom/>'
            ok
            c += '<diagonal/>'
            c += '</border>'
        next
        c += '</borders>'
        
        # ﺧﻠﻴﺔ style XF_ﺳﻴﺎﺭﺍﺕ (ﺍﻟﺘﻨﺴﻴﻖ ﺍﻟﺴﺠ﻿ﻼﺕ)
        c += '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
        
        # ﺧﻠﻴﺔ XF_ﺳﻴﺎﺭﺍﺕ
        styleLen = len(aCellStyles)
        c += '<cellXfs count="' + styleLen + '">'
        for ﺃﻧﺎ = 1 to styleLen
            s = aCellStyles[ﺃﻧﺎ]
            c += '<xf numFmtId="' + s[:numFmtId] + '" fontId="' + s[:fontId] + '" fillId="' + s[:fillId] + '" borderId="' + s[:borderId] + '"'
            
            if s[:fontId] > 0 c += ' ApplyFont="1"' ok
            if s[:fillId] > 0 c += ' ApplyFill="1"' ok
            if s[:borderId] > 0 c += ' ApplyBorder="1"' ok
            if s[:numFmtId] > 0 c += ' ApplyNumberFormat="1"' ok
            
            if len(s[:ﻣﺤﺎﺫﺍﺓ]) > 0 || len(s[:valign]) > 0 || s[:َﻃّﻮﻕ]
                c += ' applicationAlignment="1">'
                c += '<alignment'
                if len(s[:ﻣﺤﺎﺫﺍﺓ]) > 0 c += ' ﺃﻓﻘﻲ="' + s[:ﻣﺤﺎﺫﺍﺓ] + '"' ok
                if len(s[:valign]) > 0 c += ' َﺭﺃِﺳّﻲ="' + s[:valign] + '"' ok
                if s[:َﻃّﻮﻕ] c += ' ﺍﻟﻨﺺ_ﺍﻟﺘﻔﺎﻑ="1"' ok
                c += '/>'
                c += '</xf>'
            else
                c += '/>'
            ok
        next
        c += '</cellXfs>'
        
        c += '<cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles>'
        c += '</styleSheet>'
        
        write(tempDir + "xl" + خطوة_مسار + "styles.xml", c)
    
    func writeCore tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
        c += 'xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" '
        c += 'xmlns:dcmitype="http://purl.org/dc/dcmitype/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
        c += '<dc:title>' + إكسل_تهيئة_الوصفية(العنوان) + '</dc:title>'
        c += '<dc:creator>' + إكسل_تهيئة_الوصفية(ﻣﺸﺎﺭﻙ_ﻣﺆﻟﻒ) + '</dc:creator>'
        c += '<cp:lastModifiedBy>' + إكسل_تهيئة_الوصفية(ﻣﺸﺎﺭﻙ_ﻣﺆﻟﻒ) + '</cp:lastModifiedBy>'
        c += '<dcterms:created xsi:type="dcterms:W3CDTF">2025-01-01T00:00:00Z</dcterms:created>'
        c += '<dcterms:modified xsi:type="dcterms:W3CDTF">2025-01-01T00:00:00Z</dcterms:modified>'
        c += '</cp:coreProperties>'
        
        write(tempDir + "docProps" + خطوة_مسار + "core.xml", c)
    
    func writeApp tempDir
        خطوة_مسار = خطوة_مسار()
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties">'
        c += '<Application>RingExcelLib</Application>'
        c += '<AppVersion>2.0</AppVersion>'
        if len(ﺳﻲ_ﺷﺮﻛﺔ) > 0
            c += '<Company>' + إكسل_تهيئة_الوصفية(ﺳﻲ_ﺷﺮﻛﺔ) + '</Company>'
        ok
        c += '</Properties>'
        
        write(tempDir + "docProps" + خطوة_مسار + "app.xml", c)
    
    func writeWorksheet tempDir, SheetIndex
        خطوة_مسار = خطوة_مسار()
        sheet = ﺻﻔﺎﺋﺢ[SheetIndex]
        ﺍﻟﺨ﻿ﻼﻳﺎ = sheet[:ﺍﻟﺨ﻿ﻼﻳﺎ]
        colWidths = sheet[:colWidths]
        RowHeights = sheet[:RowHeights]
        mergedCells = sheet[:mergedCells]
        filterData = sheet[:ﺗﻠﻘﺎﺋﻴﺔ_ﺗﺼﻔﻴﺔ]
        ﺟﺰء_ﺗﺠﻤﻴﺪ = sheet[:ﺟﺰء_ﺗﺠﻤﻴﺪ]
        SheetImages = sheet[:images]
        
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
        c += 'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        
        # ﺍﺣﺴﺐ ﺃﺑﻌﺎﺩ
        if len(ﺍﻟﺨ﻿ﻼﻳﺎ) > 0
            maxRow = 1
            maxCol = 1
            cellLen = len(ﺍﻟﺨ﻿ﻼﻳﺎ)
            for ﺃﻧﺎ = 1 to cellLen
                if ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:row] > maxRow maxRow = ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:row] ok
                if ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:col] > maxCol maxCol = ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:col] ok
            next
            c += '<dimension ref="A1:' + إكسل_العمود_إلى_حرف(maxCol) + maxRow + '"/>'
        ok
        
        # Sheet ﺍﻟﻨﻈﺮ_ﻭﺟﻬﺎﺕ (ﺗﺠﻤﻴﺪ ﺃﺟﺰﺍء)
        c += '<sheetViews><sheetView tabSelected="1" workbookViewId="0"'
        if ﺟﺰء_ﺗﺠﻤﻴﺪ != NULL
            c += '>'
            ﺍ﻿ﻻﺏ = ﺟﺰء_ﺗﺠﻤﻴﺪ[1]
            ﻧﺎﺩﻱ = ﺟﺰء_ﺗﺠﻤﻴﺪ[2]
            topLeft = إكسل_العمود_إلى_حرف(ﻧﺎﺩﻱ) + ﺍ﻿ﻻﺏ
            c += '<pane'
            if ﻧﺎﺩﻱ > 1 c += ' xSplit="' + (ﻧﺎﺩﻱ - 1) + '"' ok
            if ﺍ﻿ﻻﺏ > 1 c += ' ySplit="' + (ﺍ﻿ﻻﺏ - 1) + '"' ok
            c += ' topLeftCell="' + topLeft + '" activePane="bottomRight" ﻭ﻿ﻻﻳﺔ="frozen"/>'
            c += '</sheetView>'
        else
            c += '/>'
        ok
        c += '</sheetViews>'
        
        c += '<sheetFormatPr defaultRowHeight="15"/>'
        
        # Column ﺍ﻿ﻻﻋﺮﺍﺽ
        colWidthsLen = len(colWidths)
        if colWidthsLen > 0
            c += '<cols>'
            for ﺃﻧﺎ = 1 to colWidthsLen
                colNum = colWidths[ﺃﻧﺎ][1]
                colW = colWidths[ﺃﻧﺎ][2]
                c += '<col min="' + colNum + '" max="' + colNum + '" ﻋﺮﺽ="' + colW + '" customWidth="1"/>'
            next
            c += '</cols>'
        ok
        
        # Sheet data
        c += '<sheetData>'
        
        cellLen = len(ﺍﻟﺨ﻿ﻼﻳﺎ)
        if cellLen > 0
            # ﻣﺠﻤﻮﻋﺔ ﺍﻟﺨ﻿ﻼﻳﺎ ﺑﻮﺍﺳﻄﺔ row
            RowNums = []
            for ﺃﻧﺎ = 1 to cellLen
                ﺇﻥ_ﺁﺭ = ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:row]
                ﻭﺟﺪ = 0
                RowNumsLen = len(RowNums)
                for j = 1 to RowNumsLen
                    if RowNums[j] = ﺇﻥ_ﺁﺭ
                        ﻭﺟﺪ = 1
                        exit
                    ok
                next
                if !ﻭﺟﺪ
                    RowNums + ﺇﻥ_ﺁﺭ
                ok
            next
            
            # ﻧﻮﻉ row ﺃﺭﻗﺎﻡ
            RowNumsLen = len(RowNums)
            for ﺱ = 1 to RowNumsLen - 1
                for y = ﺱ + 1 to RowNumsLen
                    if RowNums[y] < RowNums[ﺱ]
                        ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ = RowNums[ﺱ]
                        RowNums[ﺱ] = RowNums[y]
                        RowNums[y] = ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ
                    ok
                next
            next
            
            # ﺍ﻿ﻹﺧﺮﺍﺝ ﺻﻔﻮﻑ
            for ﺭﻱ = 1 to RowNumsLen
                ﺇﻥ_ﺁﺭ = RowNums[ﺭﻱ]
                ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ = []
                
                for ﺃﻧﺎ = 1 to cellLen
                    if ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ][:row] = ﺇﻥ_ﺁﺭ
                        ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ + ﺍﻟﺨ﻿ﻼﻳﺎ[ﺃﻧﺎ]
                    ok
                next
                
                # ﻧﻮﻉ ﺍﻟﺨ﻿ﻼﻳﺎ ﺑﻮﺍﺳﻄﺔ column
                RowCellsLen = len(ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ)
                for ﺱ = 1 to RowCellsLen - 1
                    rcLen = len(ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ)
                    for y = ﺱ + 1 to rcLen
                        if ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[y][:col] < ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[ﺱ][:col]
                            ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ = ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[ﺱ]
                            ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[ﺱ] = ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[y]
                            ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[y] = ﺣﺮﺍﺭﺓ_ﺩﺭﺟﺔ
                        ok
                    next
                next
                
                # ﻳﻔﺤﺺ for custom row ﺍﺭﺗﻔﺎﻉ
                RowAttr = ""
                RowHeightsLen = len(RowHeights)
                for ﺃﻧﺎ = 1 to RowHeightsLen
                    if RowHeights[ﺃﻧﺎ][1] = ﺇﻥ_ﺁﺭ
                        RowAttr = ' ht="' + RowHeights[ﺃﻧﺎ][2] + '" customHeight="1"'
                        exit
                    ok
                next
                
                c += '<row r="' + ﺇﻥ_ﺁﺭ + '"' + RowAttr + '>'
                RowCellsLen = len(ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ)
                for ﺃﻧﺎ = 1 to RowCellsLen
                    ﺧﻠﻴﺔ = ﺍﻟﺼﻒ_ﺧ﻿ﻼﻳﺎ[ﺃﻧﺎ]
                    cellCol = ﺧﻠﻴﺔ[:col]
                    cellRow = ﺧﻠﻴﺔ[:row]
                    ﺍﻟﺨﻠﻴﺔ_ﻣﺮﺟﻊ = إكسل_العمود_إلى_حرف(cellCol) + "" + cellRow
                    
                    c += '<c r="' + ﺍﻟﺨﻠﻴﺔ_ﻣﺮﺟﻊ + '"'
                    cellStyleId = ﺧﻠﻴﺔ[:ﺍﻟﻨﻤﻂ_ﻣﻌﺮﻑ]
                    if isNumber(cellStyleId) && cellStyleId > 0
                        c += ' s="' + cellStyleId + '"'
                    ok
                    
                    cellValue = ﺧﻠﻴﺔ[:ﻗﻴﻤﺔ]
                    ﺍﻟﺨﻠﻴﺔ_ﻧﻮﻉ = ﺧﻠﻴﺔ[:type]
                    
                    # Convert ﻗﻴﻤﺔ to ﺧﻴﻂ ﺑﺄﻣﺎﻥ
                    if isNumber(cellValue)
                        cellValueStr = "" + cellValue
                    elseif isString(cellValue)
                        cellValueStr = cellValue
                    else
                        cellValueStr = ""
                    ok
                    
                    if ﺍﻟﺨﻠﻴﺔ_ﻧﻮﻉ = "ﺧﻴﻂ"
                        c += ' t="s"><v>' + cellValueStr + '</v></c>'
                    elseif ﺍﻟﺨﻠﻴﺔ_ﻧﻮﻉ = "ﺭﻗﻢ"
                        c += '><v>' + cellValueStr + '</v></c>'
                    elseif ﺍﻟﺨﻠﻴﺔ_ﻧﻮﻉ = "ﺻﻴﻐﺔ"
                        cellFormula = ﺧﻠﻴﺔ[:ﺻﻴﻐﺔ]
                        if isString(cellFormula)
                            c += '><ﻭ>' + إكسل_تهيئة_الوصفية(cellFormula) + '</ﻭ></c>'
                        else
                            c += '/>'
                        ok
                    else
                        c += '/>'
                    ok
                next
                c += '</row>'
            next
        ok
        
        c += '</sheetData>'
        
        # Auto ﻓﻠﺘﺮ (must come ﻗﺒﻞ mergeCells per ECMA-376)
        if isList(filterData) && len(filterData) = 4
            c += '<ﺗﻠﻘﺎﺋﻴﺔ_ﺗﺼﻔﻴﺔ ref="' + إكسل_العمود_إلى_حرف(filterData[2]) + filterData[1] + ':' + إكسل_العمود_إلى_حرف(filterData[4]) + filterData[3] + '"/>'
        ok
        
        # Merged ﺍﻟﺨ﻿ﻼﻳﺎ (must come ﺑﻌﺪ ﺗﻠﻘﺎﺋﻴﺔ_ﺗﺼﻔﻴﺔ)
        mergedLen = len(mergedCells)
        if mergedLen > 0
            c += '<mergeCells count="' + mergedLen + '">'
            for ﺃﻧﺎ = 1 to mergedLen
                m = mergedCells[ﺃﻧﺎ]
                c += '<mergeCell ref="' + إكسل_العمود_إلى_حرف(m[2]) + m[1] + ':' + إكسل_العمود_إلى_حرف(m[4]) + m[3] + '"/>'
            next
            c += '</mergeCells>'
        ok
        
        # ﺻﻔﺤﺔ margins MUST come ﻗﺒﻞ drawing
        c += '<pageMargins left="0.7" right="0.7" top="0.75" bottom="0.75" header="0.3" footer="0.3"/>'
        
        # Drawing reference if sheet ﻟﺪﻳﻪ images (MUST come ﺑﻌﺪ pageMargins)
        SheetImagesLen = len(SheetImages)
        if SheetImagesLen > 0
            c += '<drawing r:id="rId1"/>'
        ok
        
        c += '</worksheet>'
        
        write(tempDir + "xl" + خطوة_مسار + "worksheets" + خطوة_مسار + "sheet" + SheetIndex + ".xml", c)
        
        # Write worksheet relationships if ﻫﻨﺎﻙ ﻧﻜﻮﻥ images
        if SheetImagesLen > 0
            writeWorksheetRels(tempDir, SheetIndex)
        ok
    
    func writeWorksheetRels tempDir, SheetIndex
        خطوة_مسار = خطوة_مسار()
        
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        c += '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/drawing" Target="../drawings/drawing' + SheetIndex + '.xml"/>'
        c += '</Relationships>'
        
        # Create worksheets/_rels ﺍﻟﻤﺠﻠﺪ if needed
        إكسل_إنشاء_مجلد(tempDir + "xl" + خطوة_مسار + "worksheets" + خطوة_مسار + "_rels")
        write(tempDir + "xl" + خطوة_مسار + "worksheets" + خطوة_مسار + "_rels" + خطوة_مسار + "sheet" + SheetIndex + ".xml.rels", c)
    
    func writeDrawings tempDir
        خطوة_مسار = خطوة_مسار()
        
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for SheetIdx = 1 to Lenﺻﻔﺎﺋﺢ
            SheetImages = ﺻﻔﺎﺋﺢ[SheetIdx][:images]
            SheetImagesLen = len(SheetImages)
            
            if SheetImagesLen > 0
                # Write drawing XML
                c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
                c += '<xdr:wsDr xmlns:xdr="http://schemas.openxmlformats.org/drawml/2006/spreadsheetDrawing" '
                c += 'xmlns:ﺃ="http://schemas.openxmlformats.org/drawml/2006/main" '
                c += 'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
                
                relId = 1
                for ﺃﻧﺎ = 1 to SheetImagesLen
                    imgId = SheetImages[ﺃﻧﺎ]
                    
                    # ﻳﺠﺪ image info
                    img = NULL
                    imagesLen = len(ﺻﻮﺭ)
                    for j = 1 to imagesLen
                        if ﺻﻮﺭ[j][:id] = imgId
                            img = ﺻﻮﺭ[j]
                            exit
                        ok
                    next
                    
                    if img != NULL
                        c += '<xdr:twoCellAnchor>'
                        c += '<xdr:from><xdr:col>' + (img[:col] - 1) + '</xdr:col><xdr:colOff>0</xdr:colOff>'
                        c += '<xdr:row>' + (img[:row] - 1) + '</xdr:row><xdr:rowOff>0</xdr:rowOff></xdr:from>'
                        c += '<xdr:to><xdr:col>' + (img[:col] + img[:ﻋﺮﺽ] - 1) + '</xdr:col><xdr:colOff>0</xdr:colOff>'
                        c += '<xdr:row>' + (img[:row] + img[:ﺍﺭﺗﻔﺎﻉ] - 1) + '</xdr:row><xdr:rowOff>0</xdr:rowOff></xdr:to>'
                        c += '<xdr:pic>'
                        c += '<xdr:nvPicPr>'
                        c += '<xdr:cNvPr id="' + img[:id] + '" name="Picture ' + img[:id] + '"/>'
                        c += '<xdr:cNvPicPr><ﺃ:picLocks noChangeAspect="1"/></xdr:cNvPicPr>'
                        c += '</xdr:nvPicPr>'
                        c += '<xdr:blipFill>'
                        c += '<ﺃ:blip xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" r:embed="rId' + relId + '"/>'
                        c += '<ﺃ:stretch><ﺃ:fillRect/></ﺃ:stretch>'
                        c += '</xdr:blipFill>'
                        c += '<xdr:spPr>'
                        c += '<ﺃ:xfrm><ﺃ:off ﺱ="0" y="0"/><ﺃ:ﺗﺤﻮﻳﻠﺔ cx="0" cy="0"/></ﺃ:xfrm>'
                        c += '<ﺃ:prstGeom ﺇﺻﺒﻊ="rect"><ﺃ:avLst/></ﺃ:prstGeom>'
                        c += '</xdr:spPr>'
                        c += '</xdr:pic>'
                        c += '<xdr:clientData/>'
                        c += '</xdr:twoCellAnchor>'
                        
                        relId++
                    ok
                next
                
                c += '</xdr:wsDr>'
                
                write(tempDir + "xl" + خطوة_مسار + "drawings" + خطوة_مسار + "drawing" + SheetIdx + ".xml", c)
                
                # Write drawing relationships
                writeDrawingRels(tempDir, SheetIdx)
            ok
        next
    
    func writeDrawingRels tempDir, SheetIdx
        خطوة_مسار = خطوة_مسار()
        SheetImages = ﺻﻔﺎﺋﺢ[SheetIdx][:images]
        
        c = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        c += '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        
        relId = 1
        SheetImagesLen = len(SheetImages)
        for ﺃﻧﺎ = 1 to SheetImagesLen
            imgId = SheetImages[ﺃﻧﺎ]
            
            # ﻳﺠﺪ image info
            imagesLen = len(ﺻﻮﺭ)
            for j = 1 to imagesLen
                if ﺻﻮﺭ[j][:id] = imgId
                    c += '<Relationship Id="rId' + relId + '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/image" Target="../media/' + ﺻﻮﺭ[j][:ﺍﻟﻤﻠﻒ_ﺍﺳﻢ] + '"/>'
                    relId++
                    exit
                ok
            next
        next
        
        c += '</Relationships>'
        
        write(tempDir + "xl" + خطوة_مسار + "drawings" + خطوة_مسار + "_rels" + خطوة_مسار + "drawing" + SheetIdx + ".xml.rels", c)
    
    func createZip tempDir, ﺍﻟﻤﻠﻒ_ﺍﺳﻢ
        خطوة_مسار = خطوة_مسار()
        
        fileList = []
        
        fileList + ["[Content_Types].xml", read(tempDir + "[Content_Types].xml")]
        fileList + ["_rels/.rels", read(tempDir + "_rels" + خطوة_مسار + ".rels")]
        fileList + ["docProps/core.xml", read(tempDir + "docProps" + خطوة_مسار + "core.xml")]
        fileList + ["docProps/app.xml", read(tempDir + "docProps" + خطوة_مسار + "app.xml")]
        fileList + ["xl/workbook.xml", read(tempDir + "xl" + خطوة_مسار + "workbook.xml")]
        fileList + ["xl/_rels/workbook.xml.rels", read(tempDir + "xl" + خطوة_مسار + "_rels" + خطوة_مسار + "workbook.xml.rels")]
        fileList + ["xl/styles.xml", read(tempDir + "xl" + خطوة_مسار + "styles.xml")]
        fileList + ["xl/sharedStrings.xml", read(tempDir + "xl" + خطوة_مسار + "sharedStrings.xml")]
        
        Lenﺻﻔﺎﺋﺢ = len(ﺻﻔﺎﺋﺢ)
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            sheetPath = "xl/worksheets/sheet" + ﺃﻧﺎ + ".xml"
            localPath = tempDir + "xl" + خطوة_مسار + "worksheets" + خطوة_مسار + "sheet" + ﺃﻧﺎ + ".xml"
            fileList + [sheetPath, read(localPath)]
            
            # Worksheet relationships if ﻣﻮﺟﻮﺩ
            relsPath = tempDir + "xl" + خطوة_مسار + "worksheets" + خطوة_مسار + "_rels" + خطوة_مسار + "sheet" + ﺃﻧﺎ + ".xml.rels"
            if fexists(relsPath)
                fileList + ["xl/worksheets/_rels/sheet" + ﺃﻧﺎ + ".xml.rels", read(relsPath)]
            ok
        next
        
        # ﻳﻀﻴﻒ drawings
        for ﺃﻧﺎ = 1 to Lenﺻﻔﺎﺋﺢ
            drawPath = tempDir + "xl" + خطوة_مسار + "drawings" + خطوة_مسار + "drawing" + ﺃﻧﺎ + ".xml"
            if fexists(drawPath)
                fileList + ["xl/drawings/drawing" + ﺃﻧﺎ + ".xml", read(drawPath)]
            ok
            
            drawRelsPath = tempDir + "xl" + خطوة_مسار + "drawings" + خطوة_مسار + "_rels" + خطوة_مسار + "drawing" + ﺃﻧﺎ + ".xml.rels"
            if fexists(drawRelsPath)
                fileList + ["xl/drawings/_rels/drawing" + ﺃﻧﺎ + ".xml.rels", read(drawRelsPath)]
            ok
        next
        
        # ﻳﻀﻴﻒ images
        imagesLen = len(ﺻﻮﺭ)
        for ﺃﻧﺎ = 1 to imagesLen
            fileList + ["xl/media/" + ﺻﻮﺭ[ﺃﻧﺎ][:ﺍﻟﻤﻠﻒ_ﺍﺳﻢ], ﺻﻮﺭ[ﺃﻧﺎ][:data]]
        next
        
        return إكسل_إنشاء_ملف_مضغوط(ﺍﻟﻤﻠﻒ_ﺍﺳﻢ, fileList)
