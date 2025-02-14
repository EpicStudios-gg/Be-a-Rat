local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)

local DefaultState = {
    Visible = false,
    Rewards = {},
    ElapsedTime = 0,
}

local function Reducer(State, Action)
    State = State or DefaultState

    --> Any action reducers here.
    if Action.type == "Visible" then
        State.Visible = Action.Visible
    elseif Action.type == "ButtonPress" then
        State.Visible = not State.Visible
    elseif Action.type == "UpdateRewards" then
        State.Rewards = Action.Rewards
    elseif Action.type == "UpdateTime" then
        State.ElapsedTime = Action.ElapsedTime
    end

    return State
end

local Store = Rodux.Store.new(Reducer)

return Store