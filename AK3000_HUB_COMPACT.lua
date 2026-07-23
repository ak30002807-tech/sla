-- AK3000 HUB - VERSÃO COMPACTA
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "AK3000"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Config
local cfg = {
    autoFarm=false, autoMaestria=false, autoDough=false, autoKatakuri=false,
    autoElite=false, autoShark=false, autoSeaBeast=false, autoTerror=false,
    autoPiranha=false, autoSharkMar=false, autoFruta=false, autoGirar=false,
    autoArmazenar=false, autoRaid=false, mataAll=false, autoChip=false,
    autoStart=false, autoV4=false, autoV3=false, autoAura=false, autoHaki=false
}

-- Main Frame
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 350, 0, 400)
main.Position = UDim2.new(0.5, -175, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BorderColor3 = Color3.fromRGB(139, 0, 255)
main.BorderSizePixel = 2
main.Parent = gui

-- Header
local head = Instance.new("TextLabel")
head.Size = UDim2.new(1, 0, 0, 35)
head.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
head.TextColor3 = Color3.fromRGB(255, 255, 255)
head.TextSize = 18
head.Font = Enum.Font.GothamBold
head.Text = "AK3000 HUB"
head.BorderSizePixel = 0
head.Parent = main

-- Close Button
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 25, 0, 25)
close.Position = UDim2.new(1, -28, 0.5, -12)
close.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.TextSize = 14
close.Font = Enum.Font.GothamBold
close.Text = "X"
close.BorderSizePixel = 0
close.Parent = head
close.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

-- Tabs
local tabs = {"GERAL", "MAR", "FRUITS", "RAIDS", "MISC"}
local tabBtns = {}
local activeTab = nil

local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 35)
tabFrame.Position = UDim2.new(0, 0, 0, 35)
tabFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = main

for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 68, 1, 0)
    btn.Position = UDim2.new(0, (i-1)*69, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 10
    btn.Font = Enum.Font.GothamBold
    btn.Text = tabName
    btn.BorderSizePixel = 0
    btn.Parent = tabFrame
    table.insert(tabBtns, btn)
end

-- Content
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, 0, 1, -70)
content.Position = UDim2.new(0, 0, 0, 70)
content.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
content.ScrollBarThickness = 6
content.BorderSizePixel = 0
content.CanvasSize = UDim2.new(0, 0, 0, 500)
content.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 3)
list.Parent = content

-- Toggle Function
local function addToggle(text, key)
    local cont = Instance.new("Frame")
    cont.Size = UDim2.new(1, -8, 0, 30)
    cont.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    cont.BorderColor3 = Color3.fromRGB(100, 0, 200)
    cont.BorderSizePixel = 1
    cont.Parent = content
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.65, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.TextSize = 12
    lbl.Font = Enum.Font.Gotham
    lbl.Text = text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = cont
    
    local tog = Instance.new("TextButton")
    tog.Size = UDim2.new(0.3, -4, 0.7, 0)
    tog.Position = UDim2.new(0.68, 0, 0.15, 0)
    tog.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    tog.TextColor3 = Color3.fromRGB(255, 255, 255)
    tog.TextSize = 11
    tog.Font = Enum.Font.GothamBold
    tog.Text = "OFF"
    tog.BorderSizePixel = 0
    tog.Parent = cont
    
    tog.MouseButton1Click:Connect(function()
        cfg[key] = not cfg[key]
        tog.BackgroundColor3 = cfg[key] and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 80)
        tog.Text = cfg[key] and "ON" or "OFF"
    end)
end

-- Tab Functions
local function showTab(tabNum)
    for _, child in pairs(content:GetChildren()) do
        if child:IsA("Frame") and child.Name ~= "UIListLayout" then
            child:Destroy()
        end
    end
    
    if tabNum == 1 then -- GERAL
        addToggle("Auto Farm", "autoFarm")
        addToggle("Auto Maestria", "autoMaestria")
        addToggle("Auto Dough King", "autoDough")
        addToggle("Auto Katakuri", "autoKatakuri")
        addToggle("Auto Elite Hunter", "autoElite")
        addToggle("Auto Shark Anchor", "autoShark")
    elseif tabNum == 2 then -- MAR
        addToggle("Auto Sea Beast", "autoSeaBeast")
        addToggle("Auto Terror Shark", "autoTerror")
        addToggle("Auto Piranha", "autoPiranha")
        addToggle("Auto Shark", "autoSharkMar")
    elseif tabNum == 3 then -- FRUITS
        addToggle("Auto Coletar", "autoFruta")
        addToggle("Auto Girar", "autoGirar")
        addToggle("Auto Armazenar", "autoArmazenar")
    elseif tabNum == 4 then -- RAIDS
        addToggle("Auto Raid", "autoRaid")
        addToggle("Mata Todos NPCs", "mataAll")
        addToggle("Auto Buy Chip", "autoChip")
        addToggle("Auto Start Raid", "autoStart")
    elseif tabNum == 5 then -- MISC
        addToggle("Auto V4", "autoV4")
        addToggle("Auto V3", "autoV3")
        addToggle("Auto Aura", "autoAura")
        addToggle("Auto Haki Obs", "autoHaki")
    end
end

-- Tab Buttons
for i, btn in ipairs(tabBtns) do
    btn.MouseButton1Click:Connect(function()
        if activeTab then
            activeTab.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
        end
        activeTab = btn
        btn.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
        showTab(i)
    end)
end

-- Load first tab
activeTab = tabBtns[1]
activeTab.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
showTab(1)

-- Hotkey
UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Home then
        main.Visible = not main.Visible
    end
end)

print("✅ AK3000 HUB Carregado! Pressione HOME")
