local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local LeaderboardService = Knit.CreateService{
    Name = "LeaderboardService",
    Client = {

    }
}

function LeaderboardService:KnitStart()
    local function CreateLeaderstats(Player: Player)
        local Folder = Instance.new("Folder")
        Folder.Name = "leaderstats"
        local Size = Instance.new("IntValue")
        Size.Name = "Size"
        Size.Parent = Folder
        Folder.Parent = Player
    end

    for _,Player in (Players:GetPlayers()) do
        CreateLeaderstats(Player)
    end

    Players.PlayerAdded:Connect(CreateLeaderstats)
end

return LeaderboardService