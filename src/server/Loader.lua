local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local _Services = ServerScriptService.Server.SharedServices

local Services = {}

for I,Service in ipairs (_Services:GetChildren()) do
    Services[Service.Name] = require(Service)
end

return Services