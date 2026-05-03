local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Criar GUI
local PlayerGui = player:WaitForChild("PlayerGui")
local AlignGui = Instance.new("ScreenGui")
AlignGui.Name = "AlignGui"
AlignGui.ResetOnSpawn = false
AlignGui.Parent = PlayerGui

-- Botão
local Button = Instance.new("TextButton")
Button.Name = "AlignButton"
Button.Size = UDim2.new(0, 100, 0, 50)
Button.Position = UDim2.new(0.05, 0, 0.9, 0)
Button.Text = "Align"
Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Font = Enum.Font.SourceSansBold
Button.TextSize = 18
Button.Parent = AlignGui

-- Menu
local Menu = Instance.new("Frame")
Menu.Name = "AlignMenu"
Menu.Size = UDim2.new(0, 200, 0, 150)
Menu.Position = UDim2.new(0.5, -100, 0.5, -75)
Menu.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Menu.BackgroundTransparency = 0.3
Menu.BorderSizePixel = 0
Menu.Visible = false
Menu.Parent = AlignGui

-- Título do menu
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.Text = "Align Menu"
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = Menu

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 30)
Status.Position = UDim2.new(0, 0, 0, 40)
Status.Text = "Status: Off"
Status.BackgroundTransparency = 1
Status.TextColor3 = Color3.fromRGB(255, 255, 255)
Status.Font = Enum.Font.SourceSans
Status.TextSize = 14
Status.Parent = Menu

-- Botão de toggle no menu
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 80, 0, 30)
ToggleButton.Position = UDim2.new(0.5, -40, 0, 80)
ToggleButton.Text = "Toggle Align"
ToggleButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSans
ToggleButton.TextSize = 14
ToggleButton.Parent = Menu

local TargetPoint = workspace:WaitForChild("TargetPoint")
local Aligning = false

-- Função para mostrar/ocultar menu
Button.MouseButton1Click:Connect(function()
    Menu.Visible = not Menu.Visible
end)

-- Função de alinhamento
local function Align()
    while Aligning do
        local Character = player.Character
        if Character then
            local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
            local TargetPosition = TargetPoint.Position
            local Direction = (TargetPosition - HumanoidRootPart.Position).Unit
            local Distance = (TargetPosition - HumanoidRootPart.Position).Magnitude
            if Distance > 1 then
                HumanoidRootPart.Velocity = Direction * 50
            else
                HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            end
        end
        RunService.Heartbeat:Wait()
    end
end

-- Toggle alinhamento
ToggleButton.MouseButton1Click:Connect(function()
    Aligning = not Aligning
    Status.Text = "Status: " .. (Aligning and "On" or "Off")
    if Aligning then
        Align()
    end
end)
