local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local BoostedOrderedDataStore = DataStoreService:GetOrderedDataStore("BoostedServers")
local OrderedDataStore = DataStoreService:GetOrderedDataStore("Servers")
local ServersInfoDataStore = DataStoreService:GetDataStore("ServersInfo")

local ServerKey = game.PrivateServerId
local DataStoreCooldown = 15

Players.PlayerAdded:Once(function(Player)
    local Data = Player:GetJoinData().TeleportData -- 95% chance this will return nil, double check
    if Data then
        _G.GameSettings = Data
        _G.Leader = Player

        Player.AncestryChanged:Once(function()
            local PlayersIn = Players:GetPlayers()
            if #PlayersIn ~= 0 then
                -- Change this to some kind of algorithim later
                _G.Leader = PlayersIn[math.random(1, #PlayersIn)]
            end
        end)
    else
        Player:Kick("Your TeleportData was invalid. Try again, probably wasn't your fault")
    end
end)

if not _G.GameSettings then return end

local function ReturnAllUserIds()
    local PlayersIn = {}

    for Index, Player in pairs(Players:GetPlayers()) do
        table.insert(PlayersIn, Player.UserId)
    end

    return PlayersIn
end

local function RemoveServerFromDataStores()
    if OrderedDataStore:GetAsync(ServerKey) then
        OrderedDataStore:RemoveAsync(ServerKey)

    end
    if BoostedOrderedDataStore:GetAsync(ServerKey) then
        BoostedOrderedDataStore:RemoveAsync(ServerKey)
    end

    if ServersInfoDataStore:GetAsync(ServerKey) then
        ServersInfoDataStore:RemoveAsync(ServerKey)

    end
end

local function SetDataStores()
    if _G.Boosted == true then
        BoostedOrderedDataStore:SetAsync(ServerKey, #Players:GetPlayers())

        if OrderedDataStore:GetAsync(ServerKey) then
            OrderedDataStore:RemoveAsync(ServerKey)
        end
    else
        BoostedOrderedDataStore:SetAsync(ServerKey, #Players:GetPlayers())

        if BoostedOrderedDataStore:GetAsync(ServerKey) then
            BoostedOrderedDataStore:RemoveAsync(ServerKey)
        end
        
    end
    
    ServersInfoDataStore:SetAsync(ServerKey, {
        Settings = _G.GameSettings,
        PlayersIn = ReturnAllUserIds(),
        LeaderId = _G.Leader.UserId
    })
end

task.spawn(function()
    while true do
        SetDataStores()


        task.wait(DataStoreCooldown)
    end
end)

game:BindToClose(function()
    RemoveServerFromDataStores()
end)