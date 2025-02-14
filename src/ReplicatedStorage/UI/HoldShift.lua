local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Knit = require(Packages.knit)

local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding

local Stamina = Roact.PureComponent:extend("Stamina")

Stamina.defaultProps = {

}

local CharacterController = Knit.GetController("CharacterController")

function Stamina:init(props)
    self.BarRef = Ref()
end

function Stamina:didMount()
    self.StaminaConnection = UserInputService.InputBegan:Connect(function(Input, Processed)
        if Processed then return end
        if CharacterController.Stamina <= 10 then return end
        if Input.KeyCode == Enum.KeyCode.LeftShift then
            CharacterController.Sprinting = true
        end
    end)

    self.StaminaConnection2 = UserInputService.InputEnded:Connect(function(Input, Processed)
        if Processed then return end
        if Input.KeyCode == Enum.KeyCode.LeftShift then
            CharacterController.Sprinting = false
        end
    end)

    self.MoveConnection = self.props.Changed.Event:Connect(function(NewStamina)
        TweenService:Create(
            self.BarRef:getValue(),
            TweenInfo.new(0.1),
            {
                Size = UDim2.fromScale(NewStamina/100, 1)
            }
        ):Play()
    end)
end

function Stamina:willUpdate(nextProps, nextState)

end

function Stamina:willUnmount()
    self.StaminaConnection:Disconnect()
    self.StaminaConnection2:Disconnect()
    self.MoveConnection:Disconnect()
end

function Stamina:render()
    return Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
      }, {
        frame = Create("CanvasGroup", {
          AnchorPoint = Vector2.new(0, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.873, 0.6),
          Size = UDim2.fromScale(0.125, 0.05),
        }, {
          corner = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
          }),
      
          stroke = Create("UIStroke", {
            Thickness = 3,
          }),
      
          filler = Create("Frame", {
            BackgroundColor3 = Color3.fromRGB(0, 251, 255),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),

            [Roact.Ref] = self.BarRef
          }),
      
          instruction = Create("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            Text = "Hold or press 'SHIFT' to sprint",
            TextColor3 = Color3.fromRGB(0, 0, 0),
            TextScaled = true,
            TextSize = 14,
            TextWrapped = true,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 2,
          }),
      
          activate = Create("TextButton", {
            FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"),
            Text = "",
            TextColor3 = Color3.fromRGB(0, 0, 0),
            TextSize = 14,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 3,

            [Roact.Event.MouseButton1Down] = function()
                if CharacterController.Stamina <= 10 then return end
                CharacterController.Sprinting = true
            end,

            [Roact.Event.MouseButton1Up] = function()
                CharacterController.Sprinting = false
            end,
          }),
        }),
      })
end

return Stamina