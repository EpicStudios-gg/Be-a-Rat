local Players = game:GetService("Players")
local Services = require(script.Loader)

Players.PlayerAdded:Connect(function(Player: Player)
    Services.Data:Load(Player)
end)