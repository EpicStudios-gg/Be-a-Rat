local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local Rewards = require(ReplicatedStorage.Shared.DailyRewards)

local DefaultRewards = {
    [1] = {
        Unlocked = true,
        Claimed = false,
    },
    [2] = {
        Unlocked = false,
        Claimed = false,
    },
    [3] = {
        Unlocked = false,
        Claimed = false,
    },
    [4] = {
        Unlocked = false,
        Claimed = false,
    },
    [5] = {
        Unlocked = false,
        Claimed = false,
    }
}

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
    local LastLoginDay = select(2, DataService:GetKey(Player, "LastLoginDay"):await())
    local Streak = select(2, DataService:GetKey(Player, "LoginStreak"):await())
    local RewardsToClaim = select(2, DataService:GetKey(Player, "RewardsToClaim"):await())

    local Today = os.time() // 86400
    if LastLoginDay == Today - 86400 then
        print("Player logged in yesterday")
        if Streak < 5 then
            Streak += 1
            RewardsToClaim[Streak].Unlocked = true
            LastLoginDay = Today
    
            DataService:SetKey(Player, "RewardsToClaim", DefaultRewards)
            DataService:SetKey(Player, "LoginStreak", 1)
            DataService:SetKey(Player, "LastLoginDay", Today)
        else
            DataService:SetKey(Player, "RewardsToClaim", DefaultRewards)
            DataService:SetKey(Player, "LoginStreak", 1)
            DataService:SetKey(Player, "LastLoginDay", Today)
        end
    elseif LastLoginDay < Today then
        print("Player hasn't logged in yet, streak should be 1.")

        DataService:SetKey(Player, "RewardsToClaim", DefaultRewards)
        DataService:SetKey(Player, "LoginStreak", 1)
        DataService:SetKey(Player, "LastLoginDay", Today)
    else
        print("Player has already logged in")
    end
end

function DailyRewardsService.Client:ClaimReward(Player: Player, Day: number)
    local RewardsToClaim = select(2, DataService:GetKey(Player, "RewardsToClaim"):await())
    local Gems = select(2, DataService:GetKey(Player, "Gems"):await())

    if RewardsToClaim[Day].Unlocked and not RewardsToClaim[Day].Claimed then
        Gems += Rewards[Day]
        DataService:SetKey(Player, "Gems", Gems)
        RewardsToClaim[Day].Claimed = true
        DataService:SetKey(Player, "RewardsToClaim", RewardsToClaim)
        return true
    end
    return false
end

return DailyRewardsService