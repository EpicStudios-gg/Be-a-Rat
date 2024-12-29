local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)
local Knit = require(Packages.knit)


local DefaultState = {
    Sidebar = true,
    BottomBar = true,
    PlayButton = true,
    Nukes = 0,
    Shields = 0,
    DoubleSizes = 0,
    Cash = 0,
    Gems = 0,
}

local function Reducer(State, action)
    State = State or DefaultState

    --> Any action reducers here.
    if action.type == 'Update' then
        State.Sidebar = action.Sidebar
        State.BottomBar = action.BottomBar
        State.PlayButton = action.PlayButton
    elseif action.type == 'Items' then
        State.Nukes = action.Nukes
        State.Shields = action.Shields
        State.DoubleSizes = action.DoubleSizes
    elseif action.type == 'Currency' then
        State.Cash = action.Cash
        State.Gems = action.Gems
    end
    
    return State
end

local Store = Rodux.Store.new(Reducer)

return Store