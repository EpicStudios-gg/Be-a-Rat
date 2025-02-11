local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Knit = require(Packages.knit)

local RatImage = Roact.PureComponent:extend("RatImage")

local Create = Roact.createElement
local Ref = Roact.createRef

local NotificationController = Knit.GetController("NotificationController")

RatImage.defaultProps = {
    RatName = "Basic",
    RatModel = ReplicatedStorage.Assets.Rats.BasicRat,
}


function RatImage:init(props)
    self:setState{
        object = props.RatModel:Clone(),
    }
    self.CamRef = Ref()
    self.ViewportRef = Ref()
    self.ViewportFrameRef = Ref()
    self.Checkmark = Ref()
    self.rotation = 0
end

function RatImage:didMount()
    if self.state.object then
        self.state.object.Parent = self.ViewportRef:getValue()
        self.state.object:PivotTo(CFrame.new(0, 0, 0))
        self.CFrameValue = Instance.new("CFrameValue")

        self.connect = RunService.RenderStepped:Connect(function(dt)
            self.rotation += 0.0025
            self.CFrameValue.Value = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, self.rotation, 0)
        end)

        self.CFrameValue.Changed:Connect(function()
            self.state.object:PivotTo(self.CFrameValue.Value)
        end)
    end
end

function RatImage:willUnmount()
    self.CFrameValue:Destroy()
    self.connect:Disconnect()
end

function RatImage:willUpdate(nextProps, nextState)

end

function RatImage:render()
    return Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(50,50,50),
    }, {
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.25, 0),
        }),
        Stroke = Create("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(0, 0, 0),
        }),
        SkinName = Create("TextLabel", {
            Size = UDim2.fromScale(0.7, 0.2),
            Position = UDim2.fromScale(0.15, -0.05),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextScaled = true,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Text = self.props.RatName,
            BackgroundTransparency = 1,
        }),
        SkinChance = Create("TextLabel", {
            Size = UDim2.fromScale(0.7, 0.2),
            Position = UDim2.fromScale(0.15, 0.8),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextScaled = true,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Text = `{self.props.RatChance}%`,
            BackgroundTransparency = 1,
        }),
        Camera = Create("Camera", {
            [Roact.Ref] = self.CamRef,
            CFrame = CFrame.new(Vector3.new(0, 1.5, -6), Vector3.new(0, 1, 0)),
        }),
        ViewportFrame = Create("ViewportFrame", {
            Size = UDim2.fromScale(0.75, 0.75),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 1,
            CurrentCamera = self.CamRef,
            BackgroundTransparency = 1,
            [Roact.Ref] = self.ViewportFrameRef
        }, {
            WorldModel = Create("WorldModel", {
                [Roact.Ref] = self.ViewportRef,
            }, {

            })
        }),
    })
end

return RatImage