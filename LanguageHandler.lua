local Flags = {
    ["en"] = { FlagEmoji = "🇺🇸", LanguageText = "English" },
    ["es"] = { FlagEmoji = "🇪🇸", LanguageText = "Spanish" },
    ["fr"] = { FlagEmoji = "🇫🇷", LanguageText = "French" },
    ["de"] = { FlagEmoji = "🇩🇪", LanguageText = "German" },
    ["pt"] = { FlagEmoji = "🇵🇹", LanguageText = "Portuguese (Portugal)" },
    ["pt-br"] = { FlagEmoji = "🇧🇷", LanguageText = "Portuguese (Brazil)" },
    ["ru"] = { FlagEmoji = "🇷🇺", LanguageText = "Russian" },
    ["zh-cn"] = { FlagEmoji = "🇨🇳", LanguageText = "Chinese (Simplified)" },
    ["zh-tw"] = { FlagEmoji = "🇹🇼", LanguageText = "Chinese (Traditional)" },
    ["ja"] = { FlagEmoji = "🇯🇵", LanguageText = "Japanese" },
    ["ko"] = { FlagEmoji = "🇰🇷", LanguageText = "Korean" },
    ["ar"] = { FlagEmoji = "🇸🇦", LanguageText = "Arabic" },
    ["hi"] = { FlagEmoji = "🇮🇳", LanguageText = "Hindi" },
}

local LanguageHandler = {}

function LanguageHandler.GetLanguageFromPlayersSettings(Player)
    local LocaleId = Player.LocaleId
    local LanguageCode = string.lower(LocaleId:sub(1, 2))

    local FlagEmoji

    for Index, FlagTable in pairs(Flags) do
        
        if not (FlagTable.FlagEmoji == LocaleId:lower()) or (FlagTable.FlagEmoji == LanguageCode) then continue end
        FlagEmoji = LocaleId:lower() or FlagTable.FlagEmoji == LanguageCode

    end
    FlagEmoji = FlagEmoji or "🇺🇸"
    

    return FlagEmoji
end

function LanguageHandler.ReturnFullTextFromFlag()
    
end

return LanguageHandler