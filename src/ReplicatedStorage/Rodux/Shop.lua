local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)

local DefaultState = {
    Visible = false,
}

local function Reducer(State, action)
    State = State or DefaultState
    
    --> Any action reducers here.
    if action.type == "Update" then
        State.Visible = action.Visible
    elseif action.type == "ButtonPress" then
        State.Visible = not State.Visible
    end

    return State
end

local Store = Rodux.Store.new(Reducer)

return Store