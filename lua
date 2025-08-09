-- 🐾 Pet Enlarger GUI (Proportional Scaling + Weight in KG)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- 📝 Settings
local baseWeight = 5 -- base pet weight in kg before scaling
local scaleFactor = 20 -- default enlarge multiplier
local currentScale = 1 -- starts at original size

-- 📌 Create GUI
local gui = Instance.new("ScreenGui")
gui.Name = "PetEnlargerGUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

-- 📦 Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 130)
frame.Position = UDim2.new(0.5, -125, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- 📌 Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "🐾 Pet Enlarger"
title.Font = Enum.Font.FredokaOne
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = frame

-- 📌 Enlarge Button
local enlargeBtn = Instance.new("TextButton")
enlargeBtn.Size = UDim2.new(0.8, 0, 0, 40)
enlargeBtn.Position = UDim2.new(0.1, 0, 0.35, 0)
enlargeBtn.BackgroundColor3 = Color3.fromRGB(60, 120, 60)
enlargeBtn.Text = "Enlarge Pet x" .. scaleFactor
enlargeBtn.Font = Enum.Font.FredokaOne
enlargeBtn.TextSize = 18
enlargeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
enlargeBtn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = enlargeBtn

-- 📌 Weight Label
local weightLabel = Instance.new("TextLabel")
weightLabel.Size = UDim2.new(1, 0, 0, 30)
weightLabel.Position = UDim2.new(0, 0, 0.75, 0)
weightLabel.BackgroundTransparency = 1
weightLabel.Font = Enum.Font.FredokaOne
weightLabel.TextSize = 18
weightLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
weightLabel.Text = "Weight: " .. baseWeight .. " kg"
weightLabel.Parent = frame

-- 🔄 Hover effect
enlargeBtn.MouseEnter:Connect(function()
    TweenService:Create(enlargeBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 160, 80)}):Play()
end)
enlargeBtn.MouseLeave:Connect(function()
    TweenService:Create(enlargeBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 120, 60)}):Play()
end)

-- 📏 Proportional enlargement
local function enlargePet(petTool)
    if petTool:IsA("Model") then
        petTool:ScaleTo(scaleFactor)
    elseif petTool:IsA("Tool") then
        for _, obj in ipairs(petTool:GetChildren()) do
            if obj:IsA("Model") then
                obj:ScaleTo(scaleFactor)
            elseif obj:IsA("BasePart") then
                local mesh = obj:FindFirstChildOfClass("SpecialMesh")
                if mesh then
                    mesh.Scale = mesh.Scale * scaleFactor
                else
                    obj.Size = obj.Size * scaleFactor
                end
            end
        end
    end
end

-- 📊 Update weight display
local function updateWeight()
    local newWeight = baseWeight * (currentScale ^ 3) -- volume scaling
    weightLabel.Text = string.format("Weight: %.1f kg", newWeight)
end

-- 🖱 Button click
enlargeBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool") or player.Backpack:FindFirstChildOfClass("Tool")
    if tool then
        currentScale = currentScale * scaleFactor
        enlargePet(tool)
        updateWeight()
    else
        warn("⚠ No pet/tool equipped to enlarge!")
    end
end)

-- Initial weight display
updateWeight()
