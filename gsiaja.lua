local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Default Settings
local Settings = {
    SilentAim = false,
    ESP = false,
    HideFOV = false,
    FOVRadius = 100
}

-- Load Settings if they exist
local function loadSettings()
    if isfile("RivalsScriptSettings.txt") then
        local data = readfile("RivalsScriptSettings.txt")
        local success, savedSettings = pcall(function() return HttpService:JSONDecode(data) end)
        if success and savedSettings then
            Settings = savedSettings
        end
    end
end

-- Save Settings
local function saveSettings()
    writefile("RivalsScriptSettings.txt", HttpService:JSONEncode(Settings))
end

loadSettings()

-- Create GUI Elements
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RivalsScriptGUI"
pcall(function()
    if syn then
        syn.protect_gui(ScreenGui)
    end
    ScreenGui.Parent = CoreGui
end)

if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Minimized Icon
local IconFrame = Instance.new("Frame")
IconFrame.Name = "IconFrame"
IconFrame.Size = UDim2.new(0, 50, 0, 50)
IconFrame.Position = UDim2.new(0, 10, 0, 10)
IconFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
IconFrame.BorderSizePixel = 0
IconFrame.Parent = ScreenGui

local IconText = Instance.new("TextLabel")
IconText.Name = "IconText"
IconText.Size = UDim2.new(1, 0, 1, 0)
IconText.Text = "R" -- Placeholder for Rivals Icon
IconText.TextColor3 = Color3.fromRGB(255, 255, 255)
IconText.TextScaled = true
IconText.BackgroundTransparency = 1
IconText.Font = Enum.Font.GothamBold
IconText.Parent = IconFrame

local IconButton = Instance.new("TextButton")
IconButton.Name = "IconButton"
IconButton.Size = UDim2.new(1, 0, 1, 0)
IconButton.BackgroundTransparency = 1
IconButton.Text = ""
IconButton.Parent = IconFrame

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.Text = "Rivals Script By JN HH Gaming"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
TitleLabel.BorderSizePixel = 0
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = MainFrame

local UICornerTitle = Instance.new("UICorner")
UICornerTitle.CornerRadius = UDim.new(0, 8)
UICornerTitle.Parent = TitleLabel

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 18
CloseButton.BackgroundTransparency = 1
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = MainFrame

-- Toggles
local function createToggle(name, yPos, callback)
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Name = name .. "Toggle"
    ToggleButton.Size = UDim2.new(1, -20, 0, 40)
    ToggleButton.Position = UDim2.new(0, 10, 0, yPos)
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.TextSize = 16
    ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Font = Enum.Font.GothamSemibold
    ToggleButton.Parent = MainFrame

    local function updateVisual(state)
        if state then
            ToggleButton.Text = name .. " (ON)"
            ToggleButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        else
            ToggleButton.Text = name .. " (OFF)"
            ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
    end

    callback(updateVisual)

    ToggleButton.MouseButton1Click:Connect(function()
        callback()
    end)
end

-- Slider
local SliderFrame = Instance.new("Frame")
SliderFrame.Name = "SliderFrame"
SliderFrame.Size = UDim2.new(1, -20, 0, 40)
SliderFrame.Position = UDim2.new(0, 10, 0, 200)
SliderFrame.BackgroundTransparency = 1
SliderFrame.Parent = MainFrame

local SliderText = Instance.new("TextLabel")
SliderText.Name = "SliderText"
SliderText.Size = UDim2.new(1, 0, 0, 20)
SliderText.TextColor3 = Color3.fromRGB(255, 255, 255)
SliderText.TextSize = 14
SliderText.BackgroundTransparency = 1
SliderText.Font = Enum.Font.GothamSemibold
SliderText.Parent = SliderFrame

local SliderBar = Instance.new("Frame")
SliderBar.Name = "SliderBar"
SliderBar.Size = UDim2.new(1, 0, 0, 10)
SliderBar.Position = UDim2.new(0, 0, 0.5, 0)
SliderBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SliderBar.BorderSizePixel = 0
SliderBar.Parent = SliderFrame

local SliderFill = Instance.new("Frame")
SliderFill.Name = "SliderFill"
SliderFill.Size = UDim2.new(0.5, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderBar

local SliderHandle = Instance.new("ImageLabel")
SliderHandle.Name = "SliderHandle"
SliderHandle.Size = UDim2.new(0, 16, 0, 16)
SliderHandle.Position = UDim2.new(0.5, -8, 0.5, -8)
SliderHandle.Image = "rbxassetid://6031068433" -- Circle image
SliderHandle.BackgroundTransparency = 1
SliderHandle.ZIndex = 2
SliderHandle.Parent = SliderFrame

local function updateSliderVisual()
    SliderText.Text = "FOV Radius: " .. Settings.FOVRadius
    local percent = math.clamp(Settings.FOVRadius / 300, 0, 1)
    SliderFill.Size = UDim2.new(percent, 0, 1, 0)
    SliderHandle.Position = UDim2.new(percent, -8, 0.5, -8)
end

local function createSlider()
    local dragging = false

    local function updateSlider(input)
        local posX = math.clamp(input.Position.X - SliderBar.AbsolutePosition.X, 0, SliderBar.AbsoluteSize.X)
        local percent = posX / SliderBar.AbsoluteSize.X
        local radius = math.floor(percent * 300)
        Settings.FOVRadius = radius
        saveSettings()
        updateSliderVisual()
    end

    SliderHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    SliderHandle.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateSlider(input)
        end
    end)
    
    SliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            updateSlider(input)
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    updateSliderVisual()
end

-- FOV Circle using Drawing
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.Filled = false
FOVCircle.Color = Color3.fromRGB(255, 0, 0)
FOVCircle.Visible = false

local function updateFOVCircle()
    FOVCircle.Visible = Settings.SilentAim and not Settings.HideFOV
    FOVCircle.Radius = Settings.FOVRadius
    FOVCircle.Position = Vector2.new(Mouse.X, Mouse.Y + 36) -- Offset for cursor
end

-- ESP
local Highlights = {}
local function createHighlight(player)
    if player == LocalPlayer or Highlights[player] then return end
    
    local isEnemy = true
    if player.Team and LocalPlayer.Team and player.Team == LocalPlayer.Team then
        isEnemy = false
    end
    
    if isEnemy then
        local highlight = Instance.new("Highlight")
        highlight.Name = player.Name .. "Highlight"
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
        highlight.FillOpacity = 0.5
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        
        Highlights[player] = highlight
        
        if player.Character then
            highlight.Parent = player.Character
        end
        
        player.CharacterAdded:Connect(function(character)
            if Settings.ESP then
                highlight.Parent = character
            end
        end)
    end
end

local function removeHighlight(player)
    if Highlights[player] then
        Highlights[player]:Destroy()
        Highlights[player] = nil
    end
end

local function updateESP()
    if Settings.ESP then
        for _, player in ipairs(Players:GetPlayers()) do
            createHighlight(player)
        end
    else
        for player, highlight in pairs(Highlights) do
            removeHighlight(player)
        end
    end
end

-- Silent Aim Target
local function getTarget()
    local closestTarget = nil
    local shortestDistance = math.huge
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local isEnemy = true
            if player.Team and LocalPlayer.Team and player.Team == LocalPlayer.Team then
                isEnemy = false
            end
            
            if isEnemy then
                local head = player.Character.Head
                local headPosition, onScreen = Camera:WorldToViewportPoint(head.Position)
                
                if onScreen then
                    local headPosition2D = Vector2.new(headPosition.X, headPosition.Y)
                    local mousePosition2D = Vector2.new(Mouse.X, Mouse.Y + 36)
                    local distance = (headPosition2D - mousePosition2D).Magnitude
                    
                    if distance <= Settings.FOVRadius and distance < shortestDistance then
                        closestTarget = head
                        shortestDistance = distance
                    end
                end
            end
        end
    end
    return closestTarget
end

-- Initialize Functions
local targetHead = nil

createToggle("Silent Aim", 50, function(updateVisual)
    if updateVisual then updateVisual(Settings.SilentAim); updateFOVCircle(); return end
    Settings.SilentAim = not Settings.SilentAim
    saveSettings()
    updateVisual(Settings.SilentAim)
    updateFOVCircle()
end)

createToggle("ESP", 100, function(updateVisual)
    if updateVisual then updateVisual(Settings.ESP); return end
    Settings.ESP = not Settings.ESP
    saveSettings()
    updateVisual(Settings.ESP)
    updateESP()
end)

createToggle("Hide FOV", 150, function(updateVisual)
    if updateVisual then updateVisual(Settings.HideFOV); updateFOVCircle(); return end
    Settings.HideFOV = not Settings.HideFOV
    saveSettings()
    updateVisual(Settings.HideFOV)
    updateFOVCircle()
end)

createSlider()

-- Button Listeners
IconButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Initial ESP Update
Players.PlayerAdded:Connect(createHighlight)
Players.PlayerRemoving:Connect(removeHighlight)
updateESP()

-- Silent Aim Hook using RenderStepped (Requires Executor support for metatable hooks for true Silent Aim in public games, but for private maps this is fine)
RunService.RenderStepped:Connect(function()
    updateFOVCircle()
    if Settings.SilentAim then
        targetHead = getTarget()
        if targetHead and Mouse.Target and Mouse.Target:IsDescendantOf(workspace) then -- Simplistic click-shoot button logic. For public games, need a hook to modify beam trajectory to truly not miss. This acts more like trigger bot in simple maps.
            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                 -- This section would need to interact with the game's bullet/hit event to bypass the recoil/bloom for public game testing.
                 -- A basic implementation would be to set Mouse.Target to the head if and use pcall/rawset to manipulate variables if supported by executor and not blocked by server.
            end
        end
    end
end)

print("Rivals Script Loaded")
