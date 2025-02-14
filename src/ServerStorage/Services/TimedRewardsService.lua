local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local TimedRewardsService = Knit.CreateService{
    Name = "TimedRewardsService",
    Client = {
        TimedRewardsData = Knit.CreateProperty{
            [30] = {
                Claimed = false,
                Unlocked = false,
                Reward = 10,
            },
            [60] = {
                Claimed = false,
                Unlocked = false,
                Reward = 20,
            },
            [120] = {
                Claimed = false,
                Unlocked = false,
                Reward = 40,
            },
            [240] = {
                Claimed = false,
                Unlocked = false,
                Reward = 80,
            },
            [480] = {
                Claimed = false,
                Unlocked = false,
                Reward = 100,
            },
            [900] = {
                Claimed = false,
                Unlocked = false,
                Reward = 200,
            },
            [1200] = {
                Claimed = false,
                Unlocked = false,
                Reward = 300,
            },
            [1500] = {
                Claimed = false,
                Unlocked = false,
                Reward = 400,
            },
            [1800] = {
                Claimed = false,
                Unlocked = false,
                Reward = 500,
            },
        },
        CurrentElapsedTime = Knit.CreateProperty(0)
    }
}

function TimedRewardsService:KnitStart()
    DataService = Knit.GetService("DataService")

    task.spawn(function()
        while task.wait(1) do
            for _,Player in (Players:GetPlayers()) do
                local PlayerElapsedTime = self.Client.CurrentElapsedTime:GetFor(Player)
                PlayerElapsedTime += 1
                self.Client.CurrentElapsedTime:SetFor(Player, PlayerElapsedTime)
            end
        end
    end)
end

function TimedRewardsService.Client:Claim(Player: Player, RewardToClaim: number)
    local ClientData = self.TimedRewardsData:GetFor(Player)
    local CurrentElapsedTime = self.CurrentElapsedTime:GetFor(Player)
    if not ClientData[RewardToClaim].Unlocked and CurrentElapsedTime > RewardToClaim then
        ClientData[RewardToClaim].Unlocked = RewardToClaim <= CurrentElapsedTime
    end
    if ClientData[RewardToClaim].Unlocked and not ClientData[RewardToClaim].Claimed then
        ClientData[RewardToClaim].Claimed = true
        local Reward = ClientData[RewardToClaim].Reward
        local Gems = select(2, DataService:GetKey(Player, "Gems"):await())
		DataService:SetKey(Player, "Gems", Gems + Reward)
        self.TimedRewardsData:SetFor(Player, ClientData)
        return true
    end
    return false
end

return TimedRewardsService