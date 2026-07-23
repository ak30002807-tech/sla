-- AK3000 HUB - Blox Fruits Script
-- Cor Principal: Roxo (#8B00FF) com Preto (#000000)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- ==================== CONFIGURAÇÕES ====================
local config = {
    -- GERAL
    autoFarm = false,
    autoFarmMaestria = false,
    autoDoughKing = false,
    autoKatakuri = false,
    autoEliteHunter = false,
    autoSharkAnchor = false,
    
    -- FARM MAR
    autoSeaBeast = false,
    autoTerrorShark = false,
    autoPiranha = false,
    autoShark = false,
    
    -- FRUITS
    autoColetarFrutas = false,
    autoGirarFrutas = false,
    autoArmazenarFrutas = false,
    
    -- RAIDS
    autoRaid = false,
    mataTodasNpcs = false,
    autoBuyChipRaid = false,
    autoIniciarRaid = false,
    
    -- MISC
    autoActiveV4 = false,
    autoActiveV3 = false,
    autoAura = false,
    autoHakiObservacao = false
}

-- ==================== SCREEN SIZE ====================
local screenSize = UserInputService:GetMouseLocation()
print("Screen Size: " .. screenSize.X .. "x" .. screenSize.Y)

-- ==================== CRIAR GUI ====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AK3000HUB"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ==================== MAIN FRAME ====================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 500, 0, 600)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
mainFrame.Parent = screenGui

-- ==================== HEADER ====================
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
header.BorderSizePixel = 0
header.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, -30, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 24
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "AK3000 HUB"
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

-- Botão de Fechar
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0.5, -15)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "X"
closeButton.Parent = header

closeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

-- ==================== TABS FRAME ====================
local tabsFrame = Instance.new("Frame")
tabsFrame.Name = "TabsFrame"
tabsFrame.Size = UDim2.new(1, 0, 0, 40)
tabsFrame.Position = UDim2.new(0, 0, 0, 50)
tabsFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
tabsFrame.BorderSizePixel = 0
tabsFrame.Parent = mainFrame

-- UIGridLayout para tabs
local tabsLayout = Instance.new("UIGridLayout")
tabsLayout.CellSize = UDim2.new(0, 80, 0, 40)
tabsLayout.CellPadding = UDim2.new(0, 2, 0, 0)
tabsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
tabsLayout.Parent = tabsFrame

-- ==================== CONTENT FRAME ====================
local contentFrame = Instance.new("ScrollingFrame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, 0, 1, -90)
contentFrame.Position = UDim2.new(0, 0, 0, 90)
contentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
contentFrame.BorderSizePixel = 0
contentFrame.ScrollBarThickness = 8
contentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
contentFrame.Parent = mainFrame

-- UIListLayout para organizar items
local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 5)
contentLayout.Parent = contentFrame

-- ==================== FUNÇÕES PARA CRIAR BUTTONS ====================
local function criarAbaBotao(nome, pai)
    local botao = Instance.new("TextButton")
    botao.Name = nome
    botao.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
    botao.TextColor3 = Color3.fromRGB(255, 255, 255)
    botao.TextSize = 12
    botao.Font = Enum.Font.GothamBold
    botao.Text = nome
    botao.BorderSizePixel = 0
    botao.Parent = pai
    
    return botao
end

local function criarToggle(nome, configKey, pai)
    local container = Instance.new("Frame")
    container.Name = nome
    container.Size = UDim2.new(1, -10, 0, 35)
    container.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    container.BorderSizePixel = 1
    container.BorderColor3 = Color3.fromRGB(139, 0, 255)
    container.Parent = pai
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.Text = nome
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local toggle = Instance.new("TextButton")
    toggle.Name = "Toggle"
    toggle.Size = UDim2.new(0.25, 0, 0.8, 0)
    toggle.Position = UDim2.new(0.72, 0, 0.1, 0)
    toggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextSize = 12
    toggle.Font = Enum.Font.GothamBold
    toggle.Text = "OFF"
    toggle.BorderSizePixel = 0
    toggle.Parent = container
    
    toggle.MouseButton1Click:Connect(function()
        config[configKey] = not config[configKey]
        toggle.BackgroundColor3 = config[configKey] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(100, 100, 100)
        toggle.Text = config[configKey] and "ON" or "OFF"
    end)
    
    return container
end

-- ==================== FUNÇÕES DE AUTOMAÇÃO ====================

-- Auto Farm Geral
local function autoFarmGeralExecution()
    if not config.autoFarm then return end
    
    while config.autoFarm do
        task.wait(0.1)
        
        if character and humanoidRootPart then
            -- Procurar por inimigos
            local enemies = workspace:FindFirstChild("Enemies")
            if enemies then
                for _, enemy in pairs(enemies:GetChildren()) do
                    if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") then
                        if enemy.Humanoid.Health > 0 then
                            humanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame + enemy.HumanoidRootPart.CFrame.LookVector * 5
                            task.wait(0.05)
                            
                            -- Simular ataque
                            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.E, false, nil)
                            task.wait(0.02)
                            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.E, false, nil)
                            break
                        end
                    end
                end
            end
        end
    end
end

-- Auto Farm Maestria
local function autoFarmMaestriaExecution()
    if not config.autoFarmMaestria then return end
    
    while config.autoFarmMaestria do
        task.wait(0.2)
        print("Auto Farm Maestria Ativo")
    end
end

-- Auto Dough King
local function autoDoughKingExecution()
    if not config.autoDoughKing then return end
    
    while config.autoDoughKing do
        task.wait(0.3)
        print("Auto Dough King Ativo")
    end
end

-- Auto Katakuri
local function autoKatakuriExecution()
    if not config.autoKatakuri then return end
    
    while config.autoKatakuri do
        task.wait(0.3)
        print("Auto Katakuri Ativo")
    end
end

-- Auto Elite Hunter
local function autoEliteHunterExecution()
    if not config.autoEliteHunter then return end
    
    while config.autoEliteHunter do
        task.wait(0.3)
        print("Auto Elite Hunter Ativo")
    end
end

-- Auto Shark Anchor
local function autoSharkAnchorExecution()
    if not config.autoSharkAnchor then return end
    
    while config.autoSharkAnchor do
        task.wait(0.3)
        print("Auto Shark Anchor Ativo")
    end
end

-- Auto Sea Beast
local function autoSeaBeastExecution()
    if not config.autoSeaBeast then return end
    
    while config.autoSeaBeast do
        task.wait(0.3)
        print("Auto Sea Beast Ativo")
    end
end

-- Auto Terror Shark
local function autoTerrorSharkExecution()
    if not config.autoTerrorShark then return end
    
    while config.autoTerrorShark do
        task.wait(0.3)
        print("Auto Terror Shark Ativo")
    end
end

-- Auto Piranha
local function autopiranhaExecution()
    if not config.autoPiranha then return end
    
    while config.autoPiranha do
        task.wait(0.3)
        print("Auto Piranha Ativo")
    end
end

-- Auto Shark
local function autoSharkExecution()
    if not config.autoShark then return end
    
    while config.autoShark do
        task.wait(0.3)
        print("Auto Shark Ativo")
    end
end

-- Auto Coletar Frutas
local function autoColetarFrutasExecution()
    if not config.autoColetarFrutas then return end
    
    while config.autoColetarFrutas do
        task.wait(0.2)
        print("Auto Coletar Frutas Ativo")
    end
end

-- Auto Girar Frutas
local function autoGirarFrutasExecution()
    if not config.autoGirarFrutas then return end
    
    while config.autoGirarFrutas do
        task.wait(0.3)
        print("Auto Girar Frutas Ativo")
    end
end

-- Auto Armazenar Frutas
local function autoArmazenarFrutasExecution()
    if not config.autoArmazenarFrutas then return end
    
    while config.autoArmazenarFrutas do
        task.wait(0.3)
        print("Auto Armazenar Frutas Ativo")
    end
end

-- Auto Raid
local function autoRaidExecution()
    if not config.autoRaid then return end
    
    while config.autoRaid do
        task.wait(0.3)
        print("Auto Raid Ativo")
    end
end

-- Mata Todos NPCs
local function mataTodasNpcsExecution()
    if not config.mataTodasNpcs then return end
    
    while config.mataTodasNpcs do
        task.wait(0.3)
        print("Mata Todos NPCs Ativo")
    end
end

-- Auto Buy Chip Raid
local function autoBuyChipRaidExecution()
    if not config.autoBuyChipRaid then return end
    
    while config.autoBuyChipRaid do
        task.wait(0.5)
        print("Auto Buy Chip Raid Ativo")
    end
end

-- Auto Iniciar Raid
local function autoIniciarRaidExecution()
    if not config.autoIniciarRaid then return end
    
    while config.autoIniciarRaid do
        task.wait(0.3)
        print("Auto Iniciar Raid Ativo")
    end
end

-- Auto Active V4
local function autoActiveV4Execution()
    if not config.autoActiveV4 then return end
    
    while config.autoActiveV4 do
        task.wait(0.5)
        print("Auto Active V4 Ativo")
    end
end

-- Auto Active V3
local function autoActiveV3Execution()
    if not config.autoActiveV3 then return end
    
    while config.autoActiveV3 do
        task.wait(0.5)
        print("Auto Active V3 Ativo")
    end
end

-- Auto Aura
local function autoAuraExecution()
    if not config.autoAura then return end
    
    while config.autoAura do
        task.wait(0.5)
        print("Auto Aura Ativo")
    end
end

-- Auto Haki Observação
local function autoHakiObservacaoExecution()
    if not config.autoHakiObservacao then return end
    
    while config.autoHakiObservacao do
        task.wait(0.5)
        print("Auto Haki Observação Ativo")
    end
end

-- ==================== FUNÇÕES DAS ABAS ====================

local function criarAbaGeral()
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 300)
    
    criarToggle("Auto Farm", "autoFarm", contentFrame)
    criarToggle("Auto Farm Maestria", "autoFarmMaestria", contentFrame)
    criarToggle("Auto Dough King", "autoDoughKing", contentFrame)
    criarToggle("Auto Katakuri", "autoKatakuri", contentFrame)
    criarToggle("Auto Elite Hunter", "autoEliteHunter", contentFrame)
    criarToggle("Auto Shark Anchor", "autoSharkAnchor", contentFrame)
end

local function criarAbaFarmMar()
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 200)
    
    criarToggle("Auto Sea Beast", "autoSeaBeast", contentFrame)
    criarToggle("Auto Terror Shark", "autoTerrorShark", contentFrame)
    criarToggle("Auto Piranha", "autoPiranha", contentFrame)
    criarToggle("Auto Shark", "autoShark", contentFrame)
end

local function criarAbaFruits()
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 150)
    
    criarToggle("Auto Coletar Frutas", "autoColetarFrutas", contentFrame)
    criarToggle("Auto Girar Frutas", "autoGirarFrutas", contentFrame)
    criarToggle("Auto Armazenar Frutas", "autoArmazenarFrutas", contentFrame)
end

local function criarAbaRaids()
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 200)
    
    criarToggle("Auto Raid", "autoRaid", contentFrame)
    criarToggle("Mata Todos NPCs até Ilha 5", "mataTodasNpcs", contentFrame)
    criarToggle("Auto Buy Chip Raid", "autoBuyChipRaid", contentFrame)
    criarToggle("Auto Iniciar Raid", "autoIniciarRaid", contentFrame)
end

local function criarAbaMisc()
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 200)
    
    criarToggle("Auto Active V4", "autoActiveV4", contentFrame)
    criarToggle("Auto Active V3", "autoActiveV3", contentFrame)
    criarToggle("Auto Aura", "autoAura", contentFrame)
    criarToggle("Auto Haki da Observação", "autoHakiObservacao", contentFrame)
end

local function limparContent()
    for _, child in pairs(contentFrame:GetChildren()) do
        if child:IsA("Frame") and child.Name ~= "UIListLayout" then
            child:Destroy()
        end
    end
end

-- ==================== CRIAR ABAS ====================

local tabs = {
    {nome = "GERAL", funcao = criarAbaGeral},
    {nome = "FARM MAR", funcao = criarAbaFarmMar},
    {nome = "FRUITS", funcao = criarAbaFruits},
    {nome = "RAIDS", funcao = criarAbaRaids},
    {nome = "MISC", funcao = criarAbaMisc}
}

local abaAtiva = nil

for _, tabInfo in pairs(tabs) do
    local tabButton = criarAbaBotao(tabInfo.nome, tabsFrame)
    
    tabButton.MouseButton1Click:Connect(function()
        -- Desativar aba anterior
        if abaAtiva then
            abaAtiva.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
        end
        
        -- Ativar nova aba
        abaAtiva = tabButton
        tabButton.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
        
        -- Limpar e carregar novo conteúdo
        limparContent()
        tabInfo.funcao()
    end)
end

-- Carregar primeira aba por padrão
if tabs[1] then
    abaAtiva = tabsFrame:GetChildren()[1]
    if abaAtiva then
        abaAtiva.BackgroundColor3 = Color3.fromRGB(139, 0, 255)
        limparContent()
        tabs[1].funcao()
    end
end

-- ==================== EXECUTAR AUTOMAÇÕES ====================

task.spawn(autoFarmGeralExecution)
task.spawn(autoFarmMaestriaExecution)
task.spawn(autoDoughKingExecution)
task.spawn(autoKatakuriExecution)
task.spawn(autoEliteHunterExecution)
task.spawn(autoSharkAnchorExecution)

task.spawn(autoSeaBeastExecution)
task.spawn(autoTerrorSharkExecution)
task.spawn(autopiranhaExecution)
task.spawn(autoSharkExecution)

task.spawn(autoColetarFrutasExecution)
task.spawn(autoGirarFrutasExecution)
task.spawn(autoArmazenarFrutasExecution)

task.spawn(autoRaidExecution)
task.spawn(mataTodasNpcsExecution)
task.spawn(autoBuyChipRaidExecution)
task.spawn(autoIniciarRaidExecution)

task.spawn(autoActiveV4Execution)
task.spawn(autoActiveV3Execution)
task.spawn(autoAuraExecution)
task.spawn(autoHakiObservacaoExecution)

-- ==================== ATALHO DE TECLADO ====================
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.Home then
        mainFrame.Visible = not mainFrame.Visible
    end
end)

print("✅ AK3000 HUB Carregado com Sucesso!")
print("Pressione HOME para abrir/fechar o hub")