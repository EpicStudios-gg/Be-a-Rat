local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local DailyRewardsService = Knit.CreateService{
    Name = "DailyRewardsService",
    Client = {

    }
}

function DailyRewardsService:KnitStart()
    DataService = Knit.GetService("DataService")

    for _,Player in (Players:GetPlayers()) do
        self:UpdateDailyRewards(Player)
    end

    Players.PlayerAdded:Connect(function(Player)
        self:UpdateDailyRewards(Player)
    end)
end

function DailyRewardsService:UpdateDailyRewards(Player: Player)
    local LastLoginDay = select(2, DataService:GetKey())
end

function DailyRewardsService.Client:ClaimReward(Player: Player, Day: number)
    
end

return DailyRewardsService