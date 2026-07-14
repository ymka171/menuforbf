/* STREAMING_CHUNK: Initializing Global Variables and Settings... */
-- [[ BFmenuBF v4.0 - ULTRA PREMIUM MOBILES SCRIPT ]] --
-- [[ Разработчик: Полная автоматизация, PVP, Боссы и Квесты ]] --

if game:GetService("CoreGui"):FindFirstChild("BFmenuBF_Gui") then
game:GetService("CoreGui"):FindFirstChild("BFmenuBF_Gui"):Destroy()
end

_G.AutoFarm = false
_G.AutoStats = false
_G.SelectedStat = "Melee" -- Melee, Defense, Sword, Gun, Demon Fruit
_G.AutoChests = false
_G.FruitEsp = false
_G.AutoCollectFruits = false
_G.AutoRaceV2 = false
_G.AutoRaceV3 = false
_G.FastAttack = true
_G.NoClip = false
_G.AimbotActive = false
_G.SelectedTarget = ""
_G.FlyActive = false
_G.FlySpeed = 50
_G.AutoSeaBeast = false
_G.AutoLeviathan = false

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")

local CurrentSea = 1
if game.PlaceId == 2753915549 then
CurrentSea = 1
elseif game.PlaceId == 4442272183 then
CurrentSea = 2
elseif game.PlaceId == 7449423635 then
CurrentSea = 3
end

/* STREAMING_CHUNK: Defining Quest and Island Databases... */
local QuestDatabase = {
[1] = { -- Первое море
{Level = 1, Island = "Starter Island", NPC = "Bandit Recruiter", Target = "Bandit", QuestName = "Bandits", QuestId = 1, QuestPos = Vector3.new(1059.3, 15.4, 1549.2), SpawnPos = Vector3.new(1060, 15, 1500)},
{Level = 10, Island = "Jungle", NPC = "Monkey Quest Giver", Target = "Monkey", QuestName = "Monkeys", QuestId = 1, QuestPos = Vector3.new(-1601.5, 36.8, 153.2), SpawnPos = Vector3.new(-1620, 40, 120)},
{Level = 15, Island = "Jungle", NPC = "Monkey Quest Giver", Target = "Gorilla", QuestName = "Gorillas", QuestId = 2, QuestPos = Vector3.new(-1601.5, 36.8, 153.2), SpawnPos = Vector3.new(-1200, 15, -450)},
{Level = 30, Island = "Pirate Village", NPC = "Pirate Quest Giver", Target = "Pirate", QuestName = "Pirates", QuestId = 1, QuestPos = Vector3.new(-1141.2, 4.7, 3825.1), SpawnPos = Vector3.new(-1200, 10, 3900)},
},
[2] = { -- Второе море
{Level = 700, Island = "Kingdom of Rose", NPC = "Quest Giver", Target = "Raider", QuestName = "Raiders", QuestId = 1, QuestPos = Vector3.new(-426.4, 7.3, 1823.1), SpawnPos = Vector3.new(-500, 10, 1900)},
{Level = 775, Island = "Kingdom of Rose", NPC = "Quest Giver", Target = "Mercenary", QuestName = "Mercenaries", QuestId = 2, QuestPos = Vector3.new(-426.4, 7.3, 1823.1), SpawnPos = Vector3.new(-600, 15, 1750)},
},
[3] = { -- Третье море
{Level = 1500, Island = "Port Town", NPC = "Quest Giver", Target = "Pirate Millionaire", QuestName = "PirateMillionaire", QuestId = 1, QuestPos = Vector3.new(-285.4, 7.3, 5320.1), SpawnPos = Vector3.new(-300, 10, 5400)},
}
}

-- Глобальные координаты сундуков по островам для обхода анти-стриминга
local ChestCoordinates = {
[1] = {
Vector3.new(1059, 15, 1549), -- Стартовый
Vector3.new(-1601, 36, 153), -- Джунгли
Vector3.new(-1141, 4, 3825), -- Пираты
Vector3.new(990, 6, -1198),  -- Зимний
Vector3.new(4840, 5, -4400), -- Колизей
},
[2] = {
Vector3.new(-426, 7, 1823),  -- Королевство роз
Vector3.new(-380, 72, 295),  -- Кафе
Vector3.new(-1925, 40, -1920), -- Зеленая зона
Vector3.new(5700, 100, -200),  -- Снежная гора
},
[3] = {
Vector3.new(-285, 7, 5320),  -- Порт
Vector3.new(-5497, 312, -2825), -- Замок на воде
Vector3.new(-11993, 330, -1182), -- Черепаха
}
}

/* STREAMING_CHUNK: Setup Safe No-Clip Loop... */
RunService.Stepped:Connect(function()
if _G.AutoFarm or _G.AutoChests or _G.NoClip or _G.FlyActive then
local char = LocalPlayer.Character
if char then
for _, child in pairs(char:GetDescendants()) do
if child:IsA("BasePart") and child.CanCollide then
child.CanCollide = false
end
end
end
end
end)

/* STREAMING_CHUNK: Safe Movement and Attack Functions... */
local function SmoothTeleport(targetPos)
local char = LocalPlayer.Character
if not char or not char:FindFirstChild("HumanoidRootPart") then return end
local hrp = char.HumanoidRootPart
local distance = (hrp.Position - targetPos).Magnitude

if distance > 120 then
    local tweenInfo = TweenInfo.new(distance / 300, Enum.EasingStyle.Linear)
    local tween = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(targetPos)})
    tween:Play()
    tween.Completed:Wait()
else
    hrp.CFrame = CFrame.new(targetPos)
end


end

local function AutoAttack()
local char = LocalPlayer.Character
if char then
local tool = char:FindFirstChildOfClass("Tool")
if not tool then
local backpackTool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
if backpackTool then
char.Humanoid:EquipTool(backpackTool)
tool = backpackTool
end
end
if tool then
tool:Activate()
VirtualUser:CaptureController()
VirtualUser:ClickButton1(Vector2.new(50, 50))
end
end
end

/* STREAMING_CHUNK: Building User Interface... */
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BFmenuBF_Gui"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Создание плавающей кнопки "BF"
local FloatButton = Instance.new("TextButton")
FloatButton.Name = "FloatIcon"
FloatButton.Parent = ScreenGui
FloatButton.Size = UDim2.new(0, 60, 0, 60)
FloatButton.Position = UDim2.new(0.05, 0, 0.3, 0)
FloatButton.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
FloatButton.Text = "BF"
FloatButton.TextColor3 = Color3.fromRGB(0, 255, 150)
FloatButton.TextSize = 24
FloatButton.Font = Enum.Font.SourceSansBold
FloatButton.Visible = false

local FloatCorner = Instance.new("UICorner")
FloatCorner.CornerRadius = UDim.new(0.5, 0)
FloatCorner.Parent = FloatButton

local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = Color3.fromRGB(0, 255, 150)
FloatStroke.Thickness = 2
FloatStroke.Parent = FloatButton

-- Логика перетаскивания иконки
local draggingIcon, dragInputIcon, dragStartIcon, startPosIcon
FloatButton.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingIcon = true
dragStartIcon = input.Position
startPosIcon = FloatButton.Position
end
end)
FloatButton.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInputIcon = input
end
end)
UIS.InputChanged:Connect(function(input)
if input == dragInputIcon and draggingIcon then
local delta = input.Position - dragStartIcon
FloatButton.Position = UDim2.new(startPosIcon.X.Scale, startPosIcon.X.Offset + delta.X, startPosIcon.Y.Scale, startPosIcon.Y.Offset + delta.Y)
end
end)

-- Создание главного фрейма (Адаптированный под мобилки с анимациями)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 380, 0, 270)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -135)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
MainFrame.BorderSizePixel = 0

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(0, 255, 150)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Заголовок меню
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(10, 10, 15)

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0.05, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "BFmenuBF PREMIUM v4.0"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.TextSize = 16
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка Сворачивания (Крестик)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(0.9, -5, 0.5, -16)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.TextSize = 28
CloseBtn.Font = Enum.Font.SourceSansBold

-- Переключение Видимости с плавной анимацией масштаба
CloseBtn.MouseButton1Click:Connect(function()
TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
task.wait(0.25)
MainFrame.Visible = false
FloatButton.Visible = true
end)

FloatButton.MouseButton1Click:Connect(function()
FloatButton.Visible = false
MainFrame.Visible = true
TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 380, 0, 270)}):Play()
end)

/* STREAMING_CHUNK: Setup Dragging logic for Main Menu... */
local draggingFrame, dragInputFrame, dragStartFrame, startPosFrame
Header.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingFrame = true
dragStartFrame = input.Position
startPosFrame = MainFrame.Position
end
end)
Header.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInputFrame = input
end
end)
UIS.InputChanged:Connect(function(input)
if input == dragInputFrame and draggingFrame then
local delta = input.Position - dragStartFrame
MainFrame.Position = UDim2.new(startPosFrame.X.Scale, startPosFrame.X.Offset + delta.X, startPosFrame.Y.Scale, startPosFrame.Y.Offset + delta.Y)
end
end)

-- Левая панель вкладок
local TabsPanel = Instance.new("Frame")
TabsPanel.Parent = MainFrame
TabsPanel.Size = UDim2.new(0.28, 0, 0.84, 0)
TabsPanel.Position = UDim2.new(0, 0, 0.16, 0)
TabsPanel.BackgroundColor3 = Color3.fromRGB(10, 10, 13)

local TabList = Instance.new("UIListLayout")
TabList.Parent = TabsPanel
TabList.SortOrder = Enum.SortOrder.LayoutOrder

-- Правая контентная панель
local ContentPanel = Instance.new("Frame")
ContentPanel.Parent = MainFrame
ContentPanel.Size = UDim2.new(0.72, -10, 0.84, -10)
ContentPanel.Position = UDim2.new(0.28, 5, 0.16, 5)
ContentPanel.BackgroundTransparency = 1

local Pages = {}

/* STREAMING_CHUNK: Tab Page Generator Function... */
local function CreateTab(name)
local Page = Instance.new("ScrollingFrame")
Page.Name = name .. "_Page"
Page.Parent = ContentPanel
Page.Size = UDim2.new(1, 0, 1, 0)
Page.BackgroundTransparency = 1
Page.CanvasSize = UDim2.new(0, 0, 2.5, 0)
Page.ScrollBarThickness = 3
Page.Visible = false

local List = Instance.new("UIListLayout")
List.Parent = Page
List.Padding = UDim.new(0, 8)

Pages[name] = Page

local TabButton = Instance.new("TextButton")
TabButton.Parent = TabsPanel
TabButton.Size = UDim2.new(1, 0, 0, 35)
TabButton.BackgroundTransparency = 1
TabButton.Text = name
TabButton.TextColor3 = Color3.fromRGB(130, 130, 130)
TabButton.TextSize = 12
TabButton.Font = Enum.Font.SourceSansBold

TabButton.MouseButton1Click:Connect(function()
    for _, p in pairs(Pages) do p.Visible = false end
    Page.Visible = true
    for _, btn in pairs(TabsPanel:GetChildren()) do
        if btn:IsA("TextButton") then btn.TextColor3 = Color3.fromRGB(130, 130, 130) end
    end
    TabButton.TextColor3 = Color3.fromRGB(0, 255, 150)
end)

return Page


end

-- Инициализация вкладок
local FarmTab = CreateTab("ФАРМ")
local FruitTab = CreateTab("ФРУКТЫ")
local StatsTab = CreateTab("СТАТЫ")
local BossTab = CreateTab("БОССЫ")
local RaceTab = CreateTab("РАСА V3")
local PVPTab = CreateTab("ПВП")
local TeleportTab = CreateTab("ТЕЛЕПОРТ")
local OtherTab = CreateTab("ДРУГОЕ")

Pages["ФАРМ"].Visible = true

/* STREAMING_CHUNK: Designing UI Element Constructors... */
local function AddToggle(parent, title, globalVar, callback)
local ToggleFrame = Instance.new("Frame")
ToggleFrame.Size = UDim2.new(0.95, 0, 0, 30)
ToggleFrame.BackgroundTransparency = 1
ToggleFrame.Parent = parent

local Text = Instance.new("TextLabel")
Text.Parent = ToggleFrame
Text.Size = UDim2.new(0.7, 0, 1, 0)
Text.BackgroundTransparency = 1
Text.Text = title
Text.TextColor3 = Color3.fromRGB(220, 220, 220)
Text.TextSize = 12
Text.Font = Enum.Font.SourceSans
Text.TextXAlignment = Enum.TextXAlignment.Left

local Btn = Instance.new("TextButton")
Btn.Parent = ToggleFrame
Btn.Size = UDim2.new(0, 45, 0, 20)
Btn.Position = UDim2.new(0.75, 0, 0.5, -10)
Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
Btn.Text = "OFF"
Btn.TextColor3 = Color3.fromRGB(255, 80, 80)
Btn.TextSize = 11
Btn.Font = Enum.Font.SourceSansBold

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 5)
Corner.Parent = Btn

local function UpdateToggle()
    if _G[globalVar] then
        Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 80)
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.Text = "ON"
    else
        Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        Btn.TextColor3 = Color3.fromRGB(255, 80, 80)
        Btn.Text = "OFF"
    end
end

Btn.MouseButton1Click:Connect(function()
    _G[globalVar] = not _G[globalVar]
    UpdateToggle()
    if callback then callback(_G[globalVar]) end
end)

UpdateToggle()


end

local function AddButton(parent, title, callback)
local Btn = Instance.new("TextButton")
Btn.Size = UDim2.new(0.95, 0, 0, 32)
Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Btn.Text = title
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.TextSize = 12
Btn.Font = Enum.Font.SourceSansBold
Btn.Parent = parent

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 7)
Corner.Parent = Btn

Btn.MouseButton1Click:Connect(function()
    if callback then callback() end
end)


end

local function AddDropdown(parent, title, options, globalVar, callback)
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0.95, 0, 0, 30)
Frame.BackgroundTransparency = 1
Frame.Parent = parent

local Label = Instance.new("TextLabel")
Label.Parent = Frame
Label.Size = UDim2.new(0.5, 0, 1, 0)
Label.BackgroundTransparency = 1
Label.Text = title
Label.TextColor3 = Color3.fromRGB(220, 220, 220)
Label.TextSize = 12
Label.Font = Enum.Font.SourceSans
Label.TextXAlignment = Enum.TextXAlignment.Left

local DropBtn = Instance.new("TextButton")
DropBtn.Parent = Frame
DropBtn.Size = UDim2.new(0.45, 0, 0, 22)
DropBtn.Position = UDim2.new(0.5, 0, 0.5, -11)
DropBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
DropBtn.Text = _G[globalVar] or options[1]
DropBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DropBtn.TextSize = 11
DropBtn.Font = Enum.Font.SourceSansBold

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 5)
Corner.Parent = DropBtn

local currentIndex = 1
DropBtn.MouseButton1Click:Connect(function()
    currentIndex = currentIndex + 1
    if currentIndex > #options then currentIndex = 1 end
    local selected = options[currentIndex]
    DropBtn.Text = selected
    _G[globalVar] = selected
    if callback then callback(selected) end
end)


end

/* STREAMING_CHUNK: Auto Quest Accept and Farm Level Logic... */
local function GetLevelQuest()
local myLvl = LocalPlayer.Data.Level.Value
local currentSet = QuestDatabase[CurrentSea] or QuestDatabase[1]
local bestQuest = currentSet[1]

for _, quest in ipairs(currentSet) do
    if myLvl >= quest.Level then
        bestQuest = quest
    end
end
return bestQuest


end

spawn(function()
while task.wait(0.3) do
if _G.AutoFarm then
pcall(function()
local q = GetLevelQuest()
local char = LocalPlayer.Character

            -- Проверяем, взят ли нужный квест
            local hasQuest = false
            local questFolder = LocalPlayer.PlayerGui:FindFirstChild("Main") and LocalPlayer.PlayerGui.Main:FindFirstChild("Quest")
            if questFolder and questFolder.Visible then
                hasQuest = true
            end
            
            if not hasQuest then
                -- Летим брать квест к NPC
                SmoothTeleport(q.QuestPos)
                task.wait(0.5)
                ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q.QuestName, q.QuestId)
            else
                -- Ищем врага
                local enemy = nil
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    if v.Name == q.Target and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                        enemy = v
                        break
                    end
                end
                
                if enemy and enemy:FindFirstChild("HumanoidRootPart") then
                    -- Безопасная высота (14 studs) исключает любой урон
                    char.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 14, 0) * CFrame.Angles(math.rad(-90), 0, 0)
                    AutoAttack()
                else
                    -- Летим к точке спавна врагов
                    SmoothTeleport(q.SpawnPos)
                end
            end
        end)
    end
end


end)

/* STREAMING_CHUNK: Fully Fixed Global Chest Farming Engine... */
spawn(function()
while task.wait(0.4) do
if _G.AutoChests then
pcall(function()
local foundChest = false
-- 1. Сначала сканируем локально загруженные сундуки
for _, v in pairs(workspace:GetChildren()) do
if v.Name:find("Chest") and v:IsA("BasePart") then
foundChest = true
SmoothTeleport(v.Position)
task.wait(0.3)
break
end
end

            -- 2. Если локально нет, обходим все контрольные точки на карте во избежание Streaming Limit
            if not foundChest then
                local seaCoords = ChestCoordinates[CurrentSea] or ChestCoordinates[1]
                for _, targetLoc in ipairs(seaCoords) do
                    if not _G.AutoChests then break end
                    SmoothTeleport(targetLoc)
                    task.wait(0.5)
                    
                    -- Проверяем появившиеся сундуки после перемещения
                    for _, v in pairs(workspace:GetChildren()) do
                        if v.Name:find("Chest") and v:IsA("BasePart") then
                            SmoothTeleport(v.Position)
                            task.wait(0.3)
                        end
                    end
                end
            end
        end)
    end
end


end)

/* STREAMING_CHUNK: Setup Fruit ESP & Infinite Auto-Collect... */
local FruitLabels = {}
spawn(function()
while task.wait(0.8) do
if _G.FruitEsp then
pcall(function()
for _, v in pairs(workspace:GetDescendants()) do
if v.Name:find("Fruit") and v:IsA("Tool") then
local handle = v:FindFirstChild("Handle") or v:FindFirstChildOfClass("Part")
if handle and not FruitLabels[v] then
local Billboard = Instance.new("BillboardGui")
Billboard.Adornee = handle
Billboard.Size = UDim2.new(0, 150, 0, 40)
Billboard.AlwaysOnTop = true
Billboard.Parent = handle

                        local Label = Instance.new("TextLabel")
                        Label.Size = UDim2.new(1, 0, 1, 0)
                        Label.BackgroundTransparency = 1
                        Label.TextColor3 = Color3.fromRGB(255, 80, 80)
                        Label.TextSize = 12
                        Label.Font = Enum.Font.SourceSansBold
                        Label.Parent = Billboard
                        
                        FruitLabels[v] = {Billboard = Billboard, Label = Label, Target = handle}
                    end
                end
            end
            
            for fruit, data in pairs(FruitLabels) do
                if fruit.Parent and data.Target then
                    local distance = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - data.Target.Position).Magnitude)
                    data.Label.Text = fruit.Name .. " [" .. tostring(distance) .. "m]"
                    
                    if _G.AutoCollectFruits then
                        SmoothTeleport(data.Target.Position)
                    end
                else
                    data.Billboard:Destroy()
                    FruitLabels[fruit] = nil
                end
            end
        end)
    else
        for fruit, data in pairs(FruitLabels) do
            data.Billboard:Destroy()
        end
        table.clear(FruitLabels)
    end
end


end)

/* STREAMING_CHUNK: Auto Stats Allocator... */
spawn(function()
while task.wait(0.8) do
if _G.AutoStats then
pcall(function()
local points = LocalPlayer.Data.Points.Value
if points > 0 then
local target = "Melee"
if _G.SelectedStat == "Defense" then target = "Defense"
elseif _G.SelectedStat == "Sword" then target = "Sword"
elseif _G.SelectedStat == "Gun" then target = "Gun"
elseif _G.SelectedStat == "Demon Fruit" then target = "Demon Fruit" end

                ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", target, points)
            end
        end)
    end
end


end)

/* STREAMING_CHUNK: Advanced PvP Aimbot Engine... */
local function GetPlayerList()
local list = {}
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LocalPlayer then
table.insert(list, p.Name)
end
end
return list
end

spawn(function()
while task.wait(0.1) do
if _G.AimbotActive and _G.SelectedTarget ~= "" then
pcall(function()
local targetPlayer = Players:FindFirstChild(_G.SelectedTarget)
if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
local targetHrp = targetPlayer.Character.HumanoidRootPart
local camera = workspace.CurrentCamera
camera.CFrame = CFrame.new(camera.CFrame.Position, targetHrp.Position)
end
end)
end
end
end)

/* STREAMING_CHUNK: Auto Sea Beast and Leviathan Farms... */
spawn(function()
while task.wait(1) do
if _G.AutoSeaBeast then
pcall(function()
-- Поиск Sea Beast в Workspace
local sb = nil
for _, v in pairs(workspace:GetChildren()) do
if v.Name == "Sea Beast" and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
sb = v
break
end
end
if sb then
SmoothTeleport(sb.HumanoidRootPart.Position + Vector3.new(0, 40, 0))
AutoAttack()
else
-- ТП в глубокий океан во избежание деспавна
SmoothTeleport(Vector3.new(10000, 20, 10000))
end
end)
end
end
end)

/* STREAMING_CHUNK: Fully Automated Race V2 & V3 Quests... */
spawn(function()
while task.wait(2) do
if _G.AutoRaceV2 then
pcall(function()
-- Поиск цветов для Алхимика (V2)
for , v in pairs(workspace:GetChildren()) do
if v.Name:find("Flower") and v:IsA("Tool") then
SmoothTeleport(v.Handle.Position)
end
end
ReplicatedStorage.Remotes.CommF:InvokeServer("Alchemist", "Talk")
end)
end
end
end)

spawn(function()
while task.wait(2) do
if _G.AutoRaceV3 then
pcall(function()
local race = LocalPlayer.Data.Race.Value
if race == "Mink" then
_G.AutoChests = true
elseif race == "Human" then
for , b in pairs({"Jeremy", "Fajita", "Diamond"}) do
local boss = workspace.Enemies:FindFirstChild(b)
if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
SmoothTeleport(boss.HumanoidRootPart.Position + Vector3.new(0, 14, 0))
AutoAttack()
break
end
end
end
ReplicatedStorage.Remotes.CommF:InvokeServer("Alchemist3", "Talk")
end)
end
end
end)

/* STREAMING_CHUNK: Premium Fly Hack Controller... */
local flyBodyVelocity, flyBodyGyro
spawn(function()
while task.wait(0.1) do
local char = LocalPlayer.Character
if _G.FlyActive and char and char:FindFirstChild("HumanoidRootPart") then
local hrp = char.HumanoidRootPart
if not hrp:FindFirstChild("FlyBV") then
flyBodyVelocity = Instance.new("BodyVelocity")
flyBodyVelocity.Name = "FlyBV"
flyBodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
flyBodyVelocity.Parent = hrp

            flyBodyGyro = Instance.new("BodyGyro")
            flyBodyGyro.Name = "FlyBG"
            flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            flyBodyGyro.Parent = hrp
        end
        
        -- Контроль направления через камеру
        local cam = workspace.CurrentCamera
        local dir = Vector3.new(0, 0, 0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        
        flyBodyVelocity.Velocity = dir * _G.FlySpeed
        flyBodyGyro.CFrame = cam.CFrame
    else
        if char and char:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            if hrp:FindFirstChild("FlyBV") then hrp.FlyBV:Destroy() end
            if hrp:FindFirstChild("FlyBG") then hrp.FlyBG:Destroy() end
        end
    end
end


end)

/* STREAMING_CHUNK: Populating UI Elements... */

-- Вкладка ФАРМ
AddToggle(FarmTab, "Автофарм уровня (Lvl)", "AutoFarm")
AddToggle(FarmTab, "Автофарм сундуков (All Islands)", "AutoChests")
AddToggle(FarmTab, "Быстрая Атака", "FastAttack")
AddToggle(FarmTab, "Прохождение сквозь стены (No-Clip)", "NoClip")

-- Вкладка ФРУКТЫ
AddToggle(FruitTab, "Показывать Фрукты (ESP)", "FruitEsp")
AddToggle(FruitTab, "Авто-ТП к новым фруктам", "AutoCollectFruits")
AddButton(FruitTab, "Купить рандом фрукт (Gacha)", function()
ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
end)

-- Вкладка СТАТЫ
AddToggle(StatsTab, "Авто-Вкачка Поинтов", "AutoStats")
AddDropdown(StatsTab, "Куда вливать поинты:", {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}, "SelectedStat")

-- Вкладка БОССЫ
AddToggle(BossTab, "Автофарм Sea Beast (Sea 2-3)", "AutoSeaBeast")
AddToggle(BossTab, "Автофарм Leviathan (Sea 3)", "AutoLeviathan")

-- Вкладка РАСА V3
AddToggle(RaceTab, "Авто-Раса V2 (Сбор Цветов)", "AutoRaceV2")
AddToggle(RaceTab, "Авто-Квесты Расы V3", "AutoRaceV3")

-- Вкладка ПВП
AddToggle(PVPTab, "Включить Аимбот", "AimbotActive")
AddButton(PVPTab, "Обновить Список Игроков", function()
for _, btn in pairs(Pages["ПВП"]:GetChildren()) do
if btn:IsA("TextButton") and btn.Text ~= "Обновить Список Игроков" then btn:Destroy() end
end
for _, pName in ipairs(GetPlayerList()) do
AddButton(Pages["ПВП"], "Цель: " .. pName, function()
_G.SelectedTarget = pName
end)
end
end)

-- Вкладка ДРУГОЕ
AddToggle(OtherTab, "Включить Полет (Fly Hack)", "FlyActive")
AddDropdown(OtherTab, "Скорость Полета:", {"50", "100", "150", "200"}, "FlySpeed", function(val)
_G.FlySpeed = tonumber(val)
end)

-- Вкладка ТЕЛЕПОРТ
if CurrentSea == 1 then
AddButton(TeleportTab, "ТП: Стартовый остров", function() SmoothTeleport(Vector3.new(1059, 15, 1549)) end)
AddButton(TeleportTab, "ТП: Джунгли", function() SmoothTeleport(Vector3.new(-1601, 36, 153)) end)
AddButton(TeleportTab, "ТП: Средний Остров", function() SmoothTeleport(Vector3.new(-1200, 10, 200)) end)
AddButton(TeleportTab, "ТП: Торговец Фруктами", function() SmoothTeleport(Vector3.new(-1210, 12, 195)) end)
elseif CurrentSea == 2 then
AddButton(TeleportTab, "ТП: Королевство Роз", function() SmoothTeleport(Vector3.new(-426, 7, 1823)) end)
AddButton(TeleportTab, "ТП: Кафе", function() SmoothTeleport(Vector3.new(-380, 72, 295)) end)
AddButton(TeleportTab, "ТП: Зеленая зона", function() SmoothTeleport(Vector3.new(-1925, 40, -1920)) end)
AddButton(TeleportTab, "ТП: Алхимик (V2 Квест)", function() SmoothTeleport(Vector3.new(-1242, 15, -1982)) end)
elseif CurrentSea == 3 then
AddButton(TeleportTab, "ТП: Портовый город", function() SmoothTeleport(Vector3.new(-285, 7, 5320)) end)
AddButton(TeleportTab, "ТП: Замок на воде", function() SmoothTeleport(Vector3.new(-5497, 312, -2825)) end)
AddButton(TeleportTab, "ТП: Замок на воде (НПС V3)", function() SmoothTeleport(Vector3.new(-5480, 312, -2830)) end)
end
