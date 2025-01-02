local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Rodux = require(Packages.rodux)
local TblUtil = require(Packages["table-util"])

local DefaultState = {
    Visible = false,
    Inventory = {},
    Equipped = "Basic",
}

local function Reducer(State, action)
    State = State or DefaultState
    
    --> Any action reducers here.
    if action.type == "Update" then
        State.Visible = action.Visible
    elseif action.type == "ButtonPress" then
        State.Visible = not State.Visible
    elseif action.type == "UpdateSkins" then
        State.Inventory = TblUtil.Copy(action.Inventory)
    elseif action.type == "Equipped" then
        State.Equipped = action.Equipped
    end

    return State
end

local Store = Rodux.Store.new(Reducer)

return Store