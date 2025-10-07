local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RemoteEvents = ReplicatedStorage.RemoteEvents

local GetServers : RemoteEvent = RemoteEvents.GetServers

local ServerLoader = {}

ServerLoader.__index = ServerLoader

function ServerLoader:GetServersBasedOffRegion()
    
end

function ServerLoader:GetServerCommunication()
    GetServers.OnClientEvent:Connect(function(Servers)
        self.Servers = Servers
    end)
end

function ServerLoader.new()
    local self = setmetatable({
        Servers = {}
    }, ServerLoader)

    self:GetServerCommunication()

    return ServerLoader
end

return ServerLoader