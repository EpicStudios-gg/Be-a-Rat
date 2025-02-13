local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)

local DefaultState = {
    LastLoginDay = 0,
    LoginStreak = 0,
    RewardsToClaim = {}
}

local function Reducer(State, action)
    State = State or DefaultState

    --> Any action reducers here.
    if action.type == "Update" then
        State.RewardsToClaim = action.RewardsToClaim
        State.LoginStreak = action.LoginStreak
        State.LastLoginDay = action.LastLoginDay
    end

    return State
end

local Store = Rodux.Store.new(Reducer)

return Store