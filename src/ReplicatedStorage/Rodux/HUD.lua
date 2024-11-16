local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)

local DefaultState = {
    Sidebar = true,
    BottomBar = true,
    PlayButton = true,
}

local function Reducer(State, action)
    State = State or DefaultState

    --> Any action reducers here.
    if action.type == 'Update' then
        State.Sidebar = action.Sidebar
        State.BottomBar = action.BottomBar
        State.PlayButton = action.PlayButton
    end
    
    return State
end

local Store = Rodux.Store.new(Reducer)

return Store