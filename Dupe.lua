-- KING LEGACY - ВЫДАЧА ЛЮБОГО ФРУКТА (ТЕЛЕФОННАЯ ВЕРСИЯ)
-- Сенсорное меню для выбора и получения фрукта

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")

-- ====== ГЛАВНОЕ МЕНЮ ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KingLegacyFruitMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Кнопка открытия меню (в правом верхнем углу)
local openBtn = Instance.new("ImageButton")
openBtn.Size = UDim2.new(0, 60, 0, 60)
openBtn.Position = UDim2.new(0.9, -30, 0.05, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
openBtn.BorderSizePixel = 0
openBtn.Image = "rbxassetid://4483362458"
openBtn.Parent = screenGui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0)
openCorner.Parent = openBtn

-- ====== ОСНОВНОЕ МЕНЮ ======
local mainMenu = Instance.new("Frame")
mainMenu.Size = UDim2.new(0, 350, 0, 480)
mainMenu.Position = UDim2.new(0.5, -175, 0.5, -240)
mainMenu.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
mainMenu.BackgroundTransparency = 0.1
mainMenu.BorderSizePixel = 2
mainMenu.BorderColor3 = Color3.fromRGB(255, 200, 0)
mainMenu.Visible = false
mainMenu.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 10)
menuCorner.Parent = mainMenu

-- Заголовок
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
titleBar.BackgroundTransparency = 0.2
titleBar.Parent = mainMenu

local titleText = Instance.new("TextLabel")
titleText.Text = "🍍 KING LEGACY - FRUIT GIVER"
titleText.Size = UDim2.new(1, -50, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.BackgroundTransparency = 1
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.TextScaled = true
titleText.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Text = "✕"
closeBtn.Size = UDim2.new(0, 40, 1, 0)
closeBtn.Position = UDim2.new(1, -45, 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.TextSize = 22
closeBtn.Parent = titleBar

closeBtn.MouseButton1Click:Connect(function()
    mainMenu.Visible = false
end)

-- Контейнер для скролла
local container = Instance.new("ScrollingFrame")
container.Size = UDim2.new(1, -10, 1, -60)
container.Position = UDim2.new(0, 5, 0, 55)
container.BackgroundTransparency = 1
container.Parent = mainMenu

-- ====== СПИСОК ФРУКТОВ ======
local fruits = {
    -- Легендарные
    "Gura", "Ope", "Pika", "Yami", "Mera", "Zushi", "Goro", "Magu", "Tori",
    "Phoenix", "Dragon", "Soul", "Dark", "Light", "Flame", "Ice", "Rumble",
    "Venom", "Shadow", "Spirit", "Dough", "Buddha", "Gravity", "String",
    -- Мифические
    "Whitebeard", "Kaido", "BigMom", "Shanks", "Roger", "Rayleigh",
    "Law", "Kizaru", "Akainu", "Aokiji"
}

local selectedFruit = fruits[1]

-- ====== ФУНКЦИЯ ВЫДАЧИ ФРУКТА ======
local function giveFruit(fruitName)
    local remoteEvent = replicatedStorage:FindFirstChild("GiveFruit") or 
                        replicatedStorage:FindFirstChild("GetFruit") or
                        replicatedStorage:FindFirstChild("FruitRequest") or
                        replicatedStorage:FindFirstChild("RemoteEvent")
    
    if remoteEvent then
        if remoteEvent:IsA("RemoteEvent") then
            remoteEvent:FireServer(fruitName)
        elseif remoteEvent:IsA("RemoteFunction") then
            remoteEvent:InvokeServer(fruitName)
        end
        
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🍍 FRUIT GIVEN!",
            Text = "Вы получили: " .. fruitName,
            Duration = 3
        })
        print("[KingLegacy] Выдан фрукт: " .. fruitName)
    else
        -- Альтернативный метод через локальный скрипт
        local fruitTool = Instance.new("Tool")
        fruitTool.Name = fruitName
        fruitTool.RequiresHandle = false
        fruitTool.Parent = player.Backpack
        
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🍍 FRUIT ADDED!",
            Text = fruitName .. " добавлен в инвентарь!",
            Duration = 3
        })
    end
end

-- ====== СОЗДАНИЕ КНОПОК МЕНЮ ======
local function createFruitButton(fruitName, yPos)
    local btn = Instance.new("TextButton")
    btn.Text = fruitName
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.Position = UDim2.new(0, 5, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(40, 50, 80)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 15
    btn.BorderSizePixel = 0
    btn.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    -- Подсветка выбранного фрукта
    if fruitName == selectedFruit then
        btn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
        btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end
    
    btn.MouseButton1Click:Connect(function()
        selectedFruit = fruitName
        -- Обновляем кнопку выбора
        selectBtn.Text = "✅ ВЫБРАТЬ ФРУКТ (" .. selectedFruit .. ")"
        -- Убираем подсветку со всех кнопок
        for _, child in pairs(container:GetChildren()) do
            if child:IsA("TextButton") and child.Text ~= "✅ ВЫБРАТЬ ФРУКТ (" .. selectedFruit .. ")" then
                child.BackgroundColor3 = Color3.fromRGB(40, 50, 80)
                child.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end
        btn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
        btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end)
    
    return btn
end

-- ====== ПОСТРОЕНИЕ МЕНЮ ======
local yPos = 5

-- Заголовок
local header = Instance.new("TextLabel")
header.Text = "🍍 ВЫБЕРИТЕ ФРУКТ:"
header.Size = UDim2.new(1, -10, 0, 30)
header.Position = UDim2.new(0, 5, 0, yPos)
header.TextColor3 = Color3.fromRGB(255, 200, 0)
header.BackgroundTransparency = 1
header.TextXAlignment = Enum.TextXAlignment.Left
header.TextSize = 16
header.Parent = container
yPos = yPos + 33

-- Кнопка "Выбрать фрукт" (вверху)
local selectBtn = Instance.new("TextButton")
selectBtn.Text = "✅ ВЫБРАТЬ ФРУКТ (" .. selectedFruit .. ")"
selectBtn.Size = UDim2.new(1, -10, 0, 45)
selectBtn.Position = UDim2.new(0, 5, 0, yPos)
selectBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
selectBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
selectBtn.TextSize = 17
selectBtn.BorderSizePixel = 0
selectBtn.Parent = container

local selectCorner = Instance.new("UICorner")
selectCorner.CornerRadius = UDim.new(0, 8)
selectCorner.Parent = selectBtn

selectBtn.MouseButton1Click:Connect(function()
    giveFruit(selectedFruit)
end)
yPos = yPos + 48

-- Кнопки фруктов (все)
for _, fruit in ipairs(fruits) do
    createFruitButton(fruit, yPos)
    yPos = yPos + 43
end

-- Кнопка "ВЫДАТЬ ВСЕ ФРУКТЫ" (внизу)
local allBtn = Instance.new("TextButton")
allBtn.Text = "🎁 ВЫДАТЬ ВСЕ ФРУКТЫ (ОПАСНО!)"
allBtn.Size = UDim2.new(1, -10, 0, 45)
allBtn.Position = UDim2.new(0, 5, 0, yPos)
allBtn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
allBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
allBtn.TextSize = 16
allBtn.BorderSizePixel = 0
allBtn.Parent = container

local allCorner = Instance.new("UICorner")
allCorner.CornerRadius = UDim.new(0, 8)
allCorner.Parent = allBtn

allBtn.MouseButton1Click:Connect(function()
    for _, fruit in ipairs(fruits) do
        task.wait(0.1)
        giveFruit(fruit)
    end
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🎁 ВСЕ ФРУКТЫ ВЫДАНЫ!",
        Text = "Все фрукты добавлены в инвентарь!",
        Duration = 4
    })
end)
yPos = yPos + 48

-- Обновление размера
container.CanvasSize = UDim2.new(0, 0, 0, yPos + 20)

-- ====== ОТКРЫТИЕ МЕНЮ ======
openBtn.MouseButton1Click:Connect(function()
    mainMenu.Visible = not mainMenu.Visible
    if mainMenu.Visible then
        mainMenu.BackgroundTransparency = 0.5
        game:GetService("TweenService"):Create(mainMenu, 
            TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 
            {BackgroundTransparency = 0.1}
        ):Play()
    end
end)

-- ====== УВЕДОМЛЕНИЕ ======
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🍍 King Legacy Fruit Giver",
    Text = "Нажмите на золотую кнопку ☰ в правом верхнем углу!",
    Duration = 5
})

print("[KingLegacy] Fruit Giver загружен!")
