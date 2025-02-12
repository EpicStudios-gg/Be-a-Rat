local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Abbrieviate = require(ReplicatedStorage.Shared.Abbrieviate)

local AutoFarmRodux = require(ReplicatedStorage.Client.Rodux.AutoFarm)

local Options = {
    ["Cash"] = "rbxassetid://103682553516230",
    ["Nukes"] = "rbxassetid://71119774646288",
    ["DoubleSizes"] = "rbxassetid://92606636749198",
    ["Shields"] = "rbxassetid://103576440502718",
    ["Gems"] = "rbxassetid://122277774979051",
}

local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding

local AutoFarmButton = Roact.PureComponent:extend("AutoFarmButton")

AutoFarmButton.defaultProps = {
    AutoFarm = false,
}

function AutoFarmButton:init(props)
    
end

function AutoFarmButton:didMount()

end

function AutoFarmButton:willUpdate(nextProps, nextState)

end

function AutoFarmButton:render()
    
    return Create("Frame", {
        Size = UDim2.fromScale(0.075, 0.05),
        Position = UDim2.fromScale(0.92, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = if self.props.AutoFarm then Color3.fromRGB(0, 255, 0) else Color3.fromRGB(255, 0, 0),

    }, {
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        }),
        Stroke = Create("UIStroke", {
            Thickness = 2
        }),
        Button = Create("TextButton", {
            Size = UDim2.fromScale(0.9, 0.9),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Text = "AUTO FARM",
            TextScaled = true,
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextColor3 = Color3.fromRGB(0, 0, 0),

            [Roact.Event.Activated] = function()
                AutoFarmRodux:dispatch{
                    type = 'Autofarm'
                }
            end,
        })
    })
end


AutoFarmButton = RoactRodux.connect(
    function(state, props)
        return {
            AutoFarm = state.AutoFarm
        }
    end,
    function(dispatch)
        return {

        }
    end
)(AutoFarmButton)

return AutoFarmButton