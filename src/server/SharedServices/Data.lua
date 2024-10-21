local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local profilestore = require(Packages.profilestore)
local promise = require(Packages.promise)
local PacketLibrary = require(ReplicatedStorage.Shared.Communicate)
local DataTemplate = require(ReplicatedStorage.Shared.DataTemplate)

local Data = {}

local StoreName = "TEST"
local PlayerStore = profilestore.New(StoreName, DataTemplate)

Data.Profiles = {}

function Data:Load(Player: Player)
    local Profile = PlayerStore:StartSessionAsync(`{Player.UserId}`, {
        Cancel = function()
            return Player.Parent ~= Players
        end,
    })

    if Profile then
        Profile:AddUserId(Player.UserId)
        Profile:Reconcile()

        Profile.OnSessionEnd:Connect(function()
            Data.Profiles[Player] = nil
            Player:Kick(`Profile session ended - please rejoin!`)
        end)

        if Player.Parent == Players then
            Data.Profiles[Player] = Profile
            print(`Profile loaded for {Player.DisplayName}`)
        else
            Profile:EndSession()
        end
    else
        Player:Kick(`Profile load failed - please rejoin!`)
    end
end

function Data:UpdateKey(Player: Player, Key: string, Value: any)
    return promise.new(function(resolve, reject)
        if not Data.Profiles[Player][Key] then
            reject(`Key doesn't exist`)
        else
            Data.Profiles[Player][Key] = Value
            --> Force update elsewhere underneath
            resolve(Value)
        end
    end)
end

function Data:GetKey(Player: Player, Key: string)
    return promise.new(function(resolve, reject)
        if not Data.Profiles[Player][Key] then
            reject(`No data`)
        else
            resolve(Data.Profiles[Player][Key])
        end
    end)
end


return Data