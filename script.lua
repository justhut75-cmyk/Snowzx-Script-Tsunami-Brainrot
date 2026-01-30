-- Snowzx Scripts - Tsunami Brainrot
-- Delta Executor Compatible

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

local GodModEnabled = false
local NoClipEnabled = false
local InstantClickEnabled = false
local AutoCollectMoney = false
local AutoUpgradeAll = false

local function CreateGUI()
    local ScreenGui = Instance.new("ScreenGui")
    local MainFrame = Instance.new("Frame")
    local Title = Instance.new("TextLabel")
    local Subtitle = Instance.new("TextLabel")
    
    ScreenGui.Name = "SnowzxScriptsGUI"
    ScreenGui.Parent = game.CoreGui
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    MainFrame.BorderSizePixel = 0
    MainFrame.Position = UDim2.new(0.35, 0, 0.15, 0)
    MainFrame.Size = UDim2.new(0, 370, 0, 500)
    MainFrame.Active = true
    MainFrame.Draggable = true
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = MainFrame
    
    Title.Name = "Title"
    Title.Parent = MainFrame
    Title.BackgroundColor3 = Color3.fromRGB(40, 120, 255)
    Title.BorderSizePixel = 0
    Title.Size = UDim2.new(1, 0, 0, 50)
    Title.Font = Enum.Font.GothamBold
    Title.Text = "❄️ Snowzx Scripts"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 20
    
    local TitleCorner = Instance.new("UICorner")
    TitleCorner.CornerRadius = UDim.new(0, 12)
    TitleCorner.Parent = Title
    
    Subtitle.Name = "Subtitle"
    Subtitle.Parent = MainFrame
    Subtitle.BackgroundTransparency = 1
    Subtitle.Position = UDim2.new(0, 0, 0, 52)
    Subtitle.Size = UDim2.new(1, 0, 0, 25)
    Subtitle.Font = Enum.Font.Gotham
    Subtitle.Text = "Tsunami Brainrot v1.0"
    Subtitle.TextColor3 = Color3.fromRGB(180, 180, 180)
    Subtitle.TextSize = 13
    
    local function CreateButton(name, text, position)
        local button = Instance.new("TextButton")
        button.Name = name
        button.Parent = MainFrame
        button.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        button.BorderSizePixel = 0
        button.Position = position
        button.Size = UDim2.new(0, 320, 0, 42)
        button.Font = Enum.Font.GothamSemibold
        button.Text = text
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.TextSize = 14
        
        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 8)
        buttonCorner.Parent = button
        
        button.MouseEnter:Connect(function()
            button.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
        end)
        
        button.MouseLeave:Connect(function()
            if button.BackgroundColor3 ~= Color3.fromRGB(50, 200, 50) then
                button.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
            end
        end)
        
        return button
    end
    
    local GodModButton = CreateButton("GodMod", "🛡️ GodMod: OFF", UDim2.new(0, 25, 0, 90))
    local NoClipButton = CreateButton("NoClip", "👻 NoClip: OFF", UDim2.new(0, 25, 0, 145))
    local InstantClickButton = CreateButton("InstantClick", "⚡ Click Instantâneo: OFF", UDim2.new(0, 25, 0, 200))
    local TPAreaButton = CreateButton("TPArea", "🌍 TP - Área", UDim2.new(0, 25, 0, 255))
    local TPBaseButton = CreateButton("TPBase", "🏠 TP - Base", UDim2.new(0, 25, 0, 310))
    local CollectMoneyButton = CreateButton("CollectMoney", "💰 Coletar Dinheiro: OFF", UDim2.new(0, 25, 0, 365))
    local AllUpgradeButton = CreateButton("AllUpgrade", "⬆️ All Upgrade: OFF", UDim2.new(0, 25, 0, 420))
    
    local CloseButton = Instance.new("TextButton")
    CloseButton.Name = "CloseButton"
    CloseButton.Parent = MainFrame
    CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    CloseButton.BorderSizePixel = 0
    CloseButton.Position = UDim2.new(0.87, 0, 0, 10)
    CloseButton.Size = UDim2.new(0, 35, 0, 35)
    CloseButton.Font = Enum.Font.GothamBold
    CloseButton.Text = "X"
    CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseButton.TextSize = 18
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = CloseButton
    
    return {
        ScreenGui = ScreenGui,
        MainFrame = MainFrame,
        GodModButton = GodModButton,
        NoClipButton = NoClipButton,
        InstantClickButton = InstantClickButton,
        TPAreaButton = TPAreaButton,
        TPBaseButton = TPBaseButton,
        CollectMoneyButton = CollectMoneyButton,
        AllUpgradeButton = AllUpgradeButton,
        CloseButton = CloseButton
    }
end

local GUI = CreateGUI()

local function ToggleGodMod()
    GodModEnabled = not GodModEnabled
    if GodModEnabled then
        GUI.GodModButton.Text = "🛡️ GodMod: ON"
        GUI.GodModButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        if Humanoid then
            Humanoid.MaxHealth = math.huge
            Humanoid.Health = math.huge
        end
    else
        GUI.GodModButton.Text = "🛡️ GodMod: OFF"
        GUI.GodModButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        if Humanoid then
            Humanoid.MaxHealth = 100
            Humanoid.Health = 100
        end
    end
end

local NoClipConnection
local function ToggleNoClip()
    NoClipEnabled = not NoClipEnabled
    if NoClipEnabled then
        GUI.NoClipButton.Text = "👻 NoClip: ON"
        GUI.NoClipButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        NoClipConnection = RunService.Stepped:Connect(function()
            if Character and NoClipEnabled then
                for _, part in pairs(Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        for _, wave in pairs(workspace:GetDescendants()) do
                            if wave:IsA("BasePart") and (wave.Name:lower():find("wave") or wave.Name:lower():find("onda") or wave.Name:lower():find("tsunami") or wave.Name:lower():find("water")) then
                                part.CanCollide = false
                            end
                        end
                    end
                end
            end
        end)
    else
        GUI.NoClipButton.Text = "👻 NoClip: OFF"
        GUI.NoClipButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        if NoClipConnection then
            NoClipConnection:Disconnect()
        end
        if Character then
            for _, part in pairs(Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

local function ToggleInstantClick()
    InstantClickEnabled = not InstantClickEnabled
    if InstantClickEnabled then
        GUI.InstantClickButton.Text = "⚡ Click Instantâneo: ON"
        GUI.InstantClickButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    else
        GUI.InstantClickButton.Text = "⚡ Click Instantâneo: OFF"
        GUI.InstantClickButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    end
end

local Mouse = LocalPlayer:GetMouse()
Mouse.Button1Down:Connect(function()
    if InstantClickEnabled then
        local target = Mouse.Target
        if target then
            local brainrot = target.Parent or target
            if brainrot:FindFirstChild("ClickDetector") then
                fireclickdetector(brainrot.ClickDetector)
            end
            if brainrot:IsA("Model") and brainrot.PrimaryPart and Character:FindFirstChild("Right Arm") then
                brainrot:SetPrimaryPartCFrame(Character["Right Arm"].CFrame)
            elseif brainrot:IsA("BasePart") and Character:FindFirstChild("Right Arm") then
                brainrot.CFrame = Character["Right Arm"].CFrame
            end
        end
    end
end)

local Areas = {
    {Name = "⚪ Área Comum", Position = Vector3.new(0, 5, 0), Color = Color3.fromRGB(150, 150, 150)},
    {Name = "🟢 Área Incomum", Position = Vector3.new(200, 5, 0), Color = Color3.fromRGB(100, 200, 100)},
    {Name = "🔵 Área Rara", Position = Vector3.new(400, 5, 0), Color = Color3.fromRGB(100, 150, 255)},
    {Name = "🟣 Área Épica", Position = Vector3.new(600, 5, 0), Color = Color3.fromRGB(180, 100, 255)},
    {Name = "🟠 Área Lendária", Position = Vector3.new(800, 5, 0), Color = Color3.fromRGB(255, 180, 50)},
    {Name = "🔴 Área Mítica", Position = Vector3.new(1000, 5, 0), Color = Color3.fromRGB(255, 80, 80)},
    {Name = "🌌 Área Cósmica", Position = Vector3.new(1200, 100, 0), Color = Color3.fromRGB(150, 50, 200)},
    {Name = "🔒 Área Secreta", Position = Vector3.new(0, 5, 1000), Color = Color3.fromRGB(50, 50, 50)},
    {Name = "✨ Área Celestial", Position = Vector3.new(0, 200, 500), Color = Color3.fromRGB(255, 255, 150)},
}

local function ShowTPAreaMenu()
    local AreaGui = Instance.new("ScreenGui")
    local AreaFrame = Instance.new("Frame")
    local AreaTitle = Instance.new("TextLabel")
    local ScrollFrame = Instance.new("ScrollingFrame")
    
    AreaGui.Name = "AreaTPGui"
    AreaGui.Parent = game.CoreGui
    
    AreaFrame.Name = "AreaFrame"
    AreaFrame.Parent = AreaGui
    AreaFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    AreaFrame.BorderSizePixel = 0
    AreaFrame.Position = UDim2.new(0.38, 0, 0.2, 0)
    AreaFrame.Size = UDim2.new(0, 300, 0, 480)
    
    local AreaCorner = Instance.new("UICorner")
    AreaCorner.CornerRadius = UDim.new(0, 12)
    AreaCorner.Parent = AreaFrame
    
    AreaTitle.Name = "AreaTitle"
    AreaTitle.Parent = AreaFrame
    AreaTitle.BackgroundColor3 = Color3.fromRGB(40, 120, 255)
    AreaTitle.Size = UDim2.new(1, 0, 0, 50)
    AreaTitle.Font = Enum.Font.GothamBold
    AreaTitle.Text = "🌍 Selecione a Área"
    AreaTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    AreaTitle.TextSize = 18
    
    local TitleCorner = Instance.new("UICorner")
    TitleCorner.CornerRadius = UDim.new(0, 12)
    TitleCorner.Parent = AreaTitle
    
    ScrollFrame.Parent = AreaFrame
    ScrollFrame.BackgroundTransparency = 1
    ScrollFrame.Position = UDim2.new(0, 0, 0, 55)
    ScrollFrame.Size = UDim2.new(1, 0, 1, -55)
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, #Areas * 55)
    ScrollFrame.ScrollBarThickness = 6
    ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(40, 120, 255)
    
    for i, area in ipairs(Areas) do
        local areaButton = Instance.new("TextButton")
        areaButton.Parent = ScrollFrame
        areaButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        areaButton.BorderSizePixel = 0
        areaButton.Position = UDim2.new(0, 15, 0, (i - 1) * 55 + 5)
        areaButton.Size = UDim2.new(0, 270, 0, 45)
        areaButton.Font = Enum.Font.GothamSemibold
        areaButton.Text = area.Name
        areaButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        areaButton.TextSize = 14
        areaButton.TextXAlignment = Enum.TextXAlignment.Center
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 8)
        btnCorner.Parent = areaButton
        
        local colorBar = Instance.new("Frame")
        colorBar.Parent = areaButton
        colorBar.BackgroundColor3 = area.Color
        colorBar.BorderSizePixel = 0
        colorBar.Size = UDim2.new(0, 5, 1, 0)
        colorBar.Position = UDim2.new(0, 0, 0, 0)
        
        local barCorner = Instance.new("UICorner")
        barCorner.CornerRadius = UDim.new(0, 8)
        barCorner.Parent = colorBar
        
        areaButton.MouseEnter:Connect(function()
            areaButton.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
        end)
        
        areaButton.MouseLeave:Connect(function()
            areaButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        end)
        
        areaButton.MouseButton1Click:Connect(function()
            if RootPart then
                RootPart.CFrame = CFrame.new(area.Position)
                game.StarterGui:SetCore("SendNotification", {
                    Title = "Snowzx Scripts";
                    Text = "Teleportado para " .. area.Name;
                    Duration = 3;
                })
            end
            AreaGui:Destroy()
        end)
    end
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Parent = AreaFrame
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    closeBtn.Position = UDim2.new(0.85, 0, 0, 10)
    closeBtn.Size = UDim2.new(0, 35, 0, 35)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextSize = 18
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeBtn
    
    closeBtn.MouseButton1Click:Connect(function()
        AreaGui:Destroy()
    end)
end

local function TPToBase()
    local spawnLocation = workspace:FindFirstChild("SpawnLocation") or workspace:FindFirstChild("Spawn")
    if spawnLocation and spawnLocation:IsA("BasePart") then
        RootPart.CFrame = spawnLocation.CFrame + Vector3.new(0, 5, 0)
    else
        RootPart.CFrame = CFrame.new(0, 5, 0)
    end
    game.StarterGui:SetCore("SendNotification", {
        Title = "Snowzx Scripts";
        Text = "Teleportado para a Base!";
        Duration = 3;
    })
end

local CollectMoneyConnection
local function ToggleCollectMoney()
    AutoCollectMoney = not AutoCollectMoney
    if AutoCollectMoney then
        GUI.CollectMoneyButton.Text = "💰 Coletar Dinheiro: ON"
        GUI.CollectMoneyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        
        CollectMoneyConnection = RunService.Heartbeat:Connect(function()
            if AutoCollectMoney then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj.Name:lower():find("coin") or obj.Name:lower():find("money") or obj.Name:lower():find("cash") or obj.Name:lower():find("dollar") or obj.Name:lower():find("dinheiro") then
                        if obj:IsA("BasePart") and obj.Parent then
                            obj.CFrame = RootPart.CFrame
                        end
                    end
                end
            end
        end)
    else
        GUI.CollectMoneyButton.Text = "💰 Coletar Dinheiro: OFF"
        GUI.CollectMoneyButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        
        if CollectMoneyConnection then
            CollectMoneyConnection:Disconnect()
        end
    end
end

local UpgradeConnection
local function ToggleAllUpgrade()
    AutoUpgradeAll = not AutoUpgradeAll
    if AutoUpgradeAll then
        GUI.AllUpgradeButton.Text = "⬆️ All Upgrade: ON"
        GUI.AllUpgradeButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        
        UpgradeConnection = RunService.Heartbeat:Connect(function()
            if AutoUpgradeAll then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj.Name:lower():find("upgrade") or obj.Name:lower():find("evolve") or obj.Name:lower():find("evoluir") or obj.Name:lower():find("evolution") then
                        if obj:FindFirstChild("ClickDetector") then
                            fireclickdetector(obj.ClickDetector)
                        end
                    end
                end
            end
        end)
    else
        GUI.AllUpgradeButton.Text = "⬆️ All Upgrade: OFF"
        GUI.AllUpgradeButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        
        if UpgradeConnection then
            UpgradeConnection:Disconnect()
        end
    end
end

GUI.GodModButton.MouseButton1Click:Connect(ToggleGodMod)
GUI.NoClipButton.MouseButton1Click:Connect(ToggleNoClip)
GUI.InstantClickButton.MouseButton1Click:Connect(ToggleInstantClick)
GUI.TPAreaButton.MouseButton1Click:Connect(ShowTPAreaMenu)
GUI.TPBaseButton.MouseButton1Click:Connect(TPToBase)
GUI.CollectMoneyButton.MouseButton1Click:Connect(ToggleCollectMoney)
GUI.AllUpgradeButton.MouseButton1Click:Connect(ToggleAllUpgrade)

GUI.CloseButton.MouseButton1Click:Connect(function()
    GUI.ScreenGui:Destroy()
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")
    RootPart = char:WaitForChild("HumanoidRootPart")
  
    if GodModEnabled then
        Humanoid.MaxHealth = math.huge
        Humanoid.Health = math.huge
    end
end)

print("✅ Snowzx Scripts carregado com sucesso!")
print("🌊 Tsunami Brainrot v1.0")
