```lua
-- GUI
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 500)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
mainFrame.Visible = false
mainFrame.Parent = screenGui

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Text = "Toggle GUI"
toggleButton.Size = UDim2.new(1, 0, 0, 50)
toggleButton.Position = UDim2.new(0, 0, 0, 0)
toggleButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
toggleButton.Parent = mainFrame

local hitboxButton = Instance.new("TextButton")
hitboxButton.Name = "HitboxButton"
hitboxButton.Text = "Increase Hitbox"
hitboxButton.Size = UDim2.new(1, 0, 0, 50)
hitboxButton.Position = UDim2.new(0, 0, 0, 60)
hitboxButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
hitboxButton.Parent = mainFrame

local espButton = Instance.new("TextButton")
espButton.Name = "ESPButton"
espButton.Text = "Toggle ESP"
espButton.Size = UDim2.new(1, 0, 0, 50)
espButton.Position = UDim2.new(0, 0, 0, 120)
espButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
espButton.Parent = mainFrame

local combatFrame = Instance.new("Frame")
combatFrame.Name = "CombatFrame"
combatFrame.Size = UDim2.new(1, 0, 0, 300)
combatFrame.Position = UDim2.new(0, 0, 0, 50)
combatFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
combatFrame.Visible = false
combatFrame.Parent = mainFrame

local aimButton = Instance.new("TextButton")
aimButton.Name = "AimButton"
aimButton.Text = "Toggle AIM"
aimButton.Size = UDim2.new(1, 0, 0, 50)
aimButton.Position = UDim2.new(0, 0, 0, 50)
aimButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
aimButton.Parent = combatFrame
```

### Функции для GUI

```lua
local isESPVisible = false
local aimEnabled = false

local function toggleGUI()
    mainFrame.Visible = not mainFrame.Visible
end

local function increaseHitbox()
    local character = player.Character or player.CharacterAdded:Wait()
    for _, part in pairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Size = part.Size + Vector3.new(1, 1, 1)
        end
    end
end

local function toggleESP()
    isESPVisible = not isESPVisible
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= player then
            local character = player.Character or player.CharacterAdded:Wait()
            local hitbox = character:FindFirstChild("Hitbox")
            if hitbox then
                hitbox.Visible = isESPVisible
            end
        end
    end
end

local function toggleAim()
    aimEnabled = not aimEnabled
end

toggleButton.MouseButton1Click:Connect(toggleGUI)
hitboxButton.MouseButton1Click:Connect(increaseHitbox)
espButton.MouseButton1Click:Connect(toggleESP)
aimButton.MouseButton1Click:Connect(toggleAim)
```

### Обработка нажатия Right Shift

```lua
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightShift and not gameProcessed then
        toggleGUI()
    end
end)
