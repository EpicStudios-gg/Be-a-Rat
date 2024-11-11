local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)

local DefaultState = {
    Sidebar = true,
    BottomBar = true,
    PlayButton = true,
}

local function Reducer(action, State)
    State = State or DefaultState

    --> Any action reducers here.
    
    return State
end

local Store = Rodux.Store.new(Reducer)

return Store