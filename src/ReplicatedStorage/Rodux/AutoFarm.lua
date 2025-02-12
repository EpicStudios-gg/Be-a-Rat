local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)
local Knit = require(Packages.knit)

local MoveTo = require(ReplicatedStorage.Shared.MoveToNearestThingy)


local DefaultState = {
    AutoFarm = false
}

local function Reducer(State, action)
    State = State or DefaultState

    --> Any action reducers here.
    if action.type == 'Autofarm' then
        State.AutoFarm = not State.AutoFarm
    end
    
    return State
end

local Store = Rodux.Store.new(Reducer)

local enabled = false

task.spawn(function()
    while task.wait(0.2) do
        if enabled then
            MoveTo.NearestFood(Players.LocalPlayer):catch(warn):await()
        end
    end
end)

Store.changed:connect(function(newState, oldState)
    enabled = newState.AutoFarm
end)

return Store