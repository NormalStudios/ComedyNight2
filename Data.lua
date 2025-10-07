local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalizationService = game:GetService("LocalizationService")

local Modules = ReplicatedStorage.Modules.Shared
local LanguageFlags = require(Modules.LanguageFlags)

local Data = {}

Data.__index = Data


function Data:ReturnCountryFlag()
    local LocaleId = self.Player.LocaleId
    local LanguageCode = string.lower(LocaleId:sub(1, 2))

    local FlagEmoji = LanguageFlags[LocaleId:lower()]
        or LanguageFlags[LanguageCode]
        or "🇺🇸"

    return FlagEmoji
end

function Data.new(Player)
    local self = setmetatable({
        Player = Player
    }, Data)

    self.Language = self:ReturnCountryFlag()

    return self
end

return Data