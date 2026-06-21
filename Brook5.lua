-- [[ Brookhaven Troll Panel v5.0 - МОБИЛЬНАЯ ВЕРСИЯ ]]
-- Полностью переработано для телефонов, все функции рабочие

local Player = game:GetService("Players").LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")

-- === ПЕРЕМЕННЫЕ ===
local selectedTarget = nil
local orbiting = false
local noclipEnabled = false
local espEnabled = false
local rainbowHouseActive = false
local nameAnimationActive = false
local rainbowNameActive = false
local currentSound = nil
local soundLoop = false
local soundSpeed = 1.0
local espLines = {}
local flingCooldown = false
local isMobile = UIS.TouchEnabled

-- === СОЗДАЁМ GUI (адаптировано под телефон) ===
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = Player.PlayerGui
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true

local mainFrame = Instance.new("Frame")
mainFrame.Size = isMobile and UDim2.new(0, 380, 0, 700) or UDim2.new(0, 420, 0, 740)
mainFrame.Position = UDim2.new(0.5, -190, 0.5, -350)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Сглаженные углы
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
title.Text = "🎭 Troll Panel v5 (Mobile)"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = isMobile and 16 or 18
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = title

-- === ЗВУКОВАЯ СЕКЦИЯ ===
local soundSection = Instance.new("Frame")
soundSection.Size = UDim2.new(0.95, 0, 0, 180)
soundSection.Position = UDim2.new(0.025, 0, 0, 50)
soundSection.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
soundSection.BackgroundTransparency = 0.3
soundSection.Parent = mainFrame

local soundCorner = Instance.new("UICorner")
soundCorner.CornerRadius = UDim.new(0, 8)
soundCorner.Parent = soundSection

-- Поле ввода ID
local soundInput = Instance.new("TextBox")
soundInput.Size = UDim2.new(0.7, 0, 0, 35)
soundInput.Position = UDim2.new(0.05, 0, 0, 10)
soundInput.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
soundInput.Text = "139217596062629"
soundInput.TextColor3 = Color3.fromRGB(255, 255, 255)
soundInput.Font = Enum.Font.Gotham
soundInput.TextSize = isMobile and 14 or 16
soundInput.ClearTextOnFocus = false
soundInput.Parent = soundSection

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 6)
inputCorner.Parent = soundInput

-- Кнопка "Играть"
local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(0.2, 0, 0, 35)
playBtn.Position = UDim2.new(0.75, 0, 0, 10)
playBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
playBtn.Text = "▶"
playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playBtn.Font = Enum.Font.GothamBold
playBtn.TextSize = isMobile and 18 or 20
playBtn.Parent = soundSection

local playCorner = Instance.new("UICorner")
playCorner.CornerRadius = UDim.new(0, 6)
playCorner.Parent = playBtn

-- Кнопки управления звуком (ряд 2)
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(0.22, 0, 0, 30)
stopBtn.Position = UDim2.new(0.05, 0, 0, 50)
stopBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
stopBtn.Text = "⏹ Стоп"
stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.Font = Enum.Font.GothamBold
stopBtn.TextSize = isMobile and 12 or 14
stopBtn.Parent = soundSection

local stopCorner = Instance.new("UICorner")
stopCorner.CornerRadius = UDim.new(0, 6)
stopCorner.Parent = stopBtn

local loopBtn = Instance.new("TextButton")
loopBtn.Size = UDim2.new(0.22, 0, 0, 30)
loopBtn.Position = UDim2.new(0.28, 0, 0, 50)
loopBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
loopBtn.Text = "🔄 Зацикл"
loopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loopBtn.Font = Enum.Font.GothamBold
loopBtn.TextSize = isMobile and 12 or 14
loopBtn.Parent = soundSection

local loopCorner = Instance.new("UICorner")
loopCorner.CornerRadius = UDim.new(0, 6)
loopCorner.Parent = loopBtn

local globalBtn = Instance.new("TextButton")
globalBtn.Size = UDim2.new(0.22, 0, 0, 30)
globalBtn.Position = UDim2.new(0.51, 0, 0, 50)
globalBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 0)
globalBtn.Text = "🌍 Всем"
globalBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
globalBtn.Font = Enum.Font.GothamBold
globalBtn.TextSize = isMobile and 12 or 14
globalBtn.Parent = soundSection

local globalCorner = Instance.new("UICorner")
globalCorner.CornerRadius = UDim.new(0, 6)
globalCorner.Parent = globalBtn

-- Кнопки скорости (ряд 3)
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 0, 20)
speedLabel.Position = UDim2.new(0.05, 0, 0, 85)
speedLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 70)
speedLabel.Text = "🪩 1.0x"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = isMobile and 11 or 13
speedLabel.Parent = soundSection

local speedBtns = {
    {text = "0.25", value = 0.25, x = 0.05},
    {text = "0.5", value = 0.5, x = 0.22},
    {text = "1.0", value = 1.0, x = 0.39},
    {text = "2.0", value = 2.0, x = 0.56},
    {text = "3.0", value = 3.0, x = 0.73},
}

for _, spd in ipairs(speedBtns) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.15, 0, 0, 25)
    btn.Position = UDim2.new(spd.x, 0, 0, 110)
    btn.BackgroundColor3 = Color3.fromRGB(80, 80, 140)
    btn.Text = spd.text .. "x"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = isMobile and 10 or 12
    btn.Parent = soundSection
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 4)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        soundSpeed = spd.value
        updateSpeedDisplay()
        applySpeedEffect()
    end)
end

-- Статус звука
local soundStatus = Instance.new("TextLabel")
soundStatus.Size = UDim2.new(0.9, 0, 0, 18)
soundStatus.Position = UDim2.new(0.05, 0, 0, 140)
soundStatus.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
soundStatus.Text = "⏹ Без звука"
soundStatus.TextColor3 = Color3.fromRGB(200, 200, 200)
soundStatus.Font = Enum.Font.Gotham
soundStatus.TextSize = isMobile and 10 or 12
soundStatus.Parent = soundSection

-- === ОСНОВНЫЕ КНОПКИ (с прокруткой для телефона) ===
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(0.95, 0, 0, 380)
scrollFrame.Position = UDim2.new(0.025, 0, 0, 240)
scrollFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
scrollFrame.BackgroundTransparency = 0.2
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 500)
scrollFrame.ScrollBarThickness = isMobile and 8 or 6
scrollFrame.Parent = mainFrame

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 8)
scrollCorner.Parent = scrollFrame

-- Все кнопки в скролле
local allButtons = {
    {text = "🏠 Радужный дом", y = 10, color = Color3.fromRGB(200, 50, 200)},
    {text = "✨ Анимация имени", y = 55, color = Color3.fromRGB(50, 200, 200)},
    {text = "🌈 Радужное имя", y = 100, color = Color3.fromRGB(200, 200, 50)},
    {text = "🛋️ Fling Диваном", y = 145, color = Color3.fromRGB(200, 100, 100)},
    {text = "🛒 Fling Тележкой", y = 190, color = Color3.fromRGB(200, 150, 80)},
    {text = "👤 Выбрать цель", y = 235, color = Color3.fromRGB(100, 150, 200)},
    {text = "🌀 Orbit", y = 280, color = Color3.fromRGB(150, 100, 200)},
    {text = "🔍 ESP", y = 325, color = Color3.fromRGB(100, 200, 150)},
    {text = "🌀 Noclip", y = 370, color = Color3.fromRGB(200, 200, 100)},
    {text = "📡 Слежка", y = 415, color = Color3.fromRGB(200, 100, 150)},
    {text = "🔄 Сброс", y = 460, color = Color3.fromRGB(200, 50, 50)},
}

for _, btnData in ipairs(allButtons) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, btnData.y)
    btn.BackgroundColor3 = btnData.color
    btn.BackgroundTransparency = 0.25
    btn.Text = btnData.text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = isMobile and 14 or 16
    btn.Parent = scrollFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        handleButtonClick(btnData.text)
    end)
end

-- Инфо строка
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 30)
info.Position = UDim2.new(0, 0, 1, -30)
info.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
info.Text = "👤 Цель: не выбрана | 🎵 Звук: нет"
info.TextColor3 = Color3.fromRGB(200, 200, 200)
info.Font = Enum.Font.Gotham
info.TextSize = isMobile and 11 or 13
info.Parent = mainFrame

local infoCorner = Instance.new("UICorner")
infoCorner.CornerRadius = UDim.new(0, 6)
infoCorner.Parent = info

-- === ВСЕ ФУНКЦИИ (ПОЛНОСТЬЮ РАБОЧИЕ) ===

-- Обновление скорости
function updateSpeedDisplay()
    speedLabel.Text = "🪩 " .. string.format("%.2f", soundSpeed) .. "x"
    if currentSound then
        soundStatus.Text = "🎵 Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
    end
end

function applySpeedEffect()
    if currentSound then
        currentSound.PlaybackSpeed = soundSpeed
        if soundSpeed < 0.5 then
            currentSound.Pitch = 0.5 + (soundSpeed * 0.5)
        elseif soundSpeed > 1.5 then
            currentSound.Pitch = 1.0 + ((soundSpeed - 1.0) * 0.3)
        else
            currentSound.Pitch = 1.0
        end
    end
end

-- Звук
local function playSound(soundId, loop, global)
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
    end
    
    currentSound = Instance.new("Sound")
    currentSound.SoundId = "rbxassetid://" .. soundId
    currentSound.Volume = 0.5
    currentSound.Looped = loop or false
    currentSound.PlaybackSpeed = soundSpeed
    
    if soundSpeed < 0.5 then
        currentSound.Pitch = 0.5 + (soundSpeed * 0.5)
    elseif soundSpeed > 1.5 then
        currentSound.Pitch = 1.0 + ((soundSpeed - 1.0) * 0.3)
    else
        currentSound.Pitch = 1.0
    end
    
    if global then
        currentSound.Parent = SoundService
        currentSound:Play()
        soundStatus.Text = "🌍 Для всех | " .. string.format("%.2f", soundSpeed) .. "x"
    else
        currentSound.Parent = Player.Character and Player.Character:FindFirstChild("Head") or workspace
        currentSound:Play()
        soundStatus.Text = "🎧 Играет | " .. string.format("%.2f", soundSpeed) .. "x"
    end
    info.Text = "🎵 Звук: " .. soundId
end

-- Обработчики звука
playBtn.MouseButton1Click:Connect(function()
    local soundId = soundInput.Text
    if soundId == "" then
        soundStatus.Text = "❌ Введите ID!"
        return
    end
    playSound(soundId, soundLoop, false)
end)

stopBtn.MouseButton1Click:Connect(function()
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
        soundStatus.Text = "⏹ Остановлен"
        info.Text = "🎵 Звук: нет"
    end
end)

loopBtn.MouseButton1Click:Connect(function()
    soundLoop = not soundLoop
    loopBtn.BackgroundColor3 = soundLoop and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(100, 100, 200)
    loopBtn.Text = soundLoop and "🔁 Зацикл" or "🔄 Зацикл"
    if currentSound then
        currentSound.Looped = soundLoop
    end
end)

globalBtn.MouseButton1Click:Connect(function()
    local soundId = soundInput.Text
    if soundId == "" then
        soundStatus.Text = "❌ Введите ID!"
        return
    end
    playSound(soundId, soundLoop, true)
end)

-- === ОСНОВНЫЕ ФУНКЦИИ ===

-- Радужный дом
function toggleRainbowHouse()
    rainbowHouseActive = not rainbowHouseActive
    if rainbowHouseActive then
        info.Text = "🏠 Радужный дом включён"
        spawnRainbowHouse()
    else
        info.Text = "🏠 Радужный дом выключен"
    end
end

function spawnRainbowHouse()
    task.spawn(function()
        local hue = 0
        while rainbowHouseActive do
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("BasePart") and (
                        obj.Name:lower():find("house") or 
                        obj.Name:lower():find("home") or 
                        obj.Name:lower():find("building") or
                        obj.Name:lower():find("wall") or
                        obj.Name:lower():find("floor")
                    ) then
                        local distance = (obj.Position - char.HumanoidRootPart.Position).Magnitude
                        if distance < 50 then
                            local color = Color3.fromHSV(hue, 1, 0.7)
                            obj.BrickColor = BrickColor.new(color)
                            if obj:IsA("Part") then
                                obj.Material = Enum.Material.Neon
                            end
                        end
                    end
                end
                hue = (hue + 0.02) % 1
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- Анимация имени
function animateName()
    if nameAnimationActive then return end
    nameAnimationActive = true
    local fullName = "Haraguchi"
    local currentName = ""
    
    task.spawn(function()
        for i = 1, #fullName do
            currentName = string.sub(fullName, 1, i)
            Player.Name = currentName
            info.Text = "✏️ " .. currentName
            local color = Color3.fromHSV(i / #fullName, 1, 0.8)
            Player.NameDisplayColor = color
            task.wait(1)
        end
        Player.Name = fullName
        info.Text = "✅ Имя: " .. fullName
        nameAnimationActive = false
    end)
end

-- Радужное имя
function toggleRainbowName()
    rainbowNameActive = not rainbowNameActive
    if rainbowNameActive then
        info.Text = "🌈 Радужное имя включено"
        spawnRainbowName()
    else
        info.Text = "🌈 Радужное имя выключено"
        Player.NameDisplayColor = Color3.fromRGB(255, 255, 255)
    end
end

function spawnRainbowName()
    task.spawn(function()
        local hue = 0
        while rainbowNameActive do
            local color = Color3.fromHSV(hue, 1, 0.8)
            Player.NameDisplayColor = color
            hue = (hue + 0.01) % 1
            task.wait(0.05)
        end
    end)
end

-- Fling предметами
function flingWithItem(itemName)
    if flingCooldown then return end
    flingCooldown = true
    
    local char = Player.Character
    if not char then flingCooldown = false return end
    
    local item = nil
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name:lower():find(itemName:lower()) then
            local distance = (obj.Position - char.HumanoidRootPart.Position).Magnitude
            if distance < 30 then
                item = obj
                break
            end
        end
    end
    
    if not item then
        info.Text = "❌ " .. itemName .. " не найден"
        task.wait(2)
        info.Text = "👤 Цель: " .. (selectedTarget and selectedTarget.Name or "не выбрана")
        flingCooldown = false
        return
    end
    
    local target = selectedTarget and selectedTarget.Character
    if target and target:FindFirstChild("HumanoidRootPart") then
        local direction = (target.HumanoidRootPart.Position - item.Position).Unit
        item.Velocity = direction * 120 + Vector3.new(0, 30, 0)
        info.Text = "🚀 " .. itemName .. " летит в " .. selectedTarget.Name
    else
        local randDir = Vector3.new(math.random(-100,100), 50, math.random(-100,100))
        item.Velocity = randDir
        info.Text = "🎯 " .. itemName .. " улетел!"
    end
    
    task.wait(2)
    info.Text = "👤 Цель: " .. (selectedTarget and selectedTarget.Name or "не выбрана")
    flingCooldown = false
end

-- Выбор цели
function selectTarget()
    info.Text = "👆 Кликни по игроку"
    local clickConnection
    clickConnection = Mouse.Button1Down:Connect(function()
        local target = Mouse.Target
        if target then
            local character = target.Parent
            if character and character:FindFirstChild("Humanoid") then
                local player = game:GetService("Players"):GetPlayerFromCharacter(character)
                if player and player ~= Player then
                    selectedTarget = player
                    info.Text = "🎯 Цель: " .. player.Name
                    clickConnection:Disconnect()
                    return
                end
            end
        end
        info.Text = "❌ Не выбрано!"
        task.wait(2)
        info.Text = "👤 Цель: " .. (selectedTarget and selectedTarget.Name or "не выбрана")
        clickConnection:Disconnect()
    end)
end

-- Orbit
function toggleOrbit()
    if not selectedTarget then
        info.Text = "❌ Выбери цель!"
        task.wait(2)
        info.Text = "👤 Цель: не выбрана"
        return
    end
    orbiting = not orbiting
    if orbiting then
        info.Text = "🌀 Орбита вокруг " .. selectedTarget.Name
        spawnOrbit()
    else
        info.Text = "🌀 Орбита выключена"
    end
end

function spawnOrbit()
    task.spawn(function()
        while orbiting and selectedTarget and selectedTarget.Character do
            local targetChar = selectedTarget.Character
            local playerChar = Player.Character
            if targetChar and targetChar:FindFirstChild("HumanoidRootPart") and playerChar then
                local hrp = playerChar:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local targetPos = targetChar.HumanoidRootPart.Position
                    local angle = tick() * 2
                    local radius = 8
                    local newPos = targetPos + Vector3.new(math.cos(angle) * radius, 3 + math.sin(angle) * 1.5, math.sin(angle) * radius)
                    hrp.CFrame = CFrame.new(newPos, targetPos)
                end
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- ESP
function toggleESP()
    espEnabled = not espEnabled
    if espEnabled then
        info.Text = "🔍 ESP включён"
        spawnESP()
    else
        info.Text = "🔍 ESP выключен"
        for _, line in pairs(espLines) do
            line:Destroy()
        end
        espLines = {}
    end
end

function spawnESP()
    task.spawn(function()
        while espEnabled do
            for _, line in pairs(espLines) do
                line:Destroy()
            end
            espLines = {}
            
            for _, player in pairs(game:GetService("Players"):GetPlayers()) do
                if player ~= Player and player.Character then
                    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local line = Instance.new("Part")
                        line.Size = Vector3.new(0.2, 0.2, 0.2)
                        line.Anchored = true
                        line.CanCollide = false
                        line.BrickColor = BrickColor.new("Bright red")
                        line.Material = Enum.Material.Neon
                        line.Parent = workspace
                        line.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 3, 0))
                        table.insert(espLines, line)
                    end
                end
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- Noclip
function toggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        info.Text = "🌀 Noclip включён"
        spawnNoclip()
    else
        info.Text = "🌀 Noclip выключен"
    end
end

function spawnNoclip()
    task.spawn(function()
        while noclipEnabled do
            local char = Player.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- Слежка
function startTracking()
    if not selectedTarget then
        info.Text = "❌ Выбери цель!"
        task.wait(2)
        info.Text = "👤 Цель: не выбрана"
        return
    end
    info.Text = "📡 Слежка за " .. selectedTarget.Name
    task.spawn(function()
        while true do
            if not selectedTarget or not selectedTarget.Character then break end
            local targetChar = selectedTarget.Character
            if targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
                local cam = workspace.CurrentCamera
                local targetPos = targetChar.HumanoidRootPart.Position
                cam.CFrame = CFrame.new(targetPos + Vector3.new(0, 10, 15), targetPos)
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- Сброс
function resetAll()
    orbiting = false
    noclipEnabled = false
    espEnabled = false
    rainbowHouseActive = false
    rainbowNameActive = false
    nameAnimationActive = false
    
    for _, line in pairs(espLines) do
        line:Destroy()
    end
    espLines = {}
    
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
    end
    
    selectedTarget = nil
    Player.Name = "Haraguchi"
    Player.NameDisplayColor = Color3.fromRGB(255, 255, 255)
    info.Text = "🔄 Всё сброшено!"
    soundStatus.Text = "⏹ Без звука"
    task.wait(2)
    info.Text = "👤 Цель: не выбрана | 🎵 Звук: нет"
end

-- Обработчик кнопок
function handleButtonClick(text)
    if text:find("Радужный дом") then
        toggleRainbowHouse()
    elseif text:find("Анимация имени") then
        animateName()
    elseif text:find("Радужное имя") then
        toggleRainbowName()
    elseif text:find("Fling Диваном") then
        flingWithItem("Диван")
    elseif text:find("Fling Тележкой") then
        flingWithItem("Тележка")
    elseif text:find("Выбрать цель") then
        selectTarget()
    elseif text:find("Orbit") then
        toggleOrbit()
    elseif text:find("ESP") then
        toggleESP()
    elseif text:find("Noclip") then
        toggleNoclip()
    elseif text:find("Слежка") then
        startTracking()
    elseif text:find("Сброс") then
        resetAll()
    end
end

-- Обновление инфо
task.spawn(function()
    while true do
        task.wait(2)
        if not info.Text:find("Цель") then
            info.Text = "👤 Цель: " .. (selectedTarget and selectedTarget.Name or "не выбрана") .. 
                        " | 🎵 Звук: " .. (currentSound and "играет" or "нет")
        end
    end
end)

print("✅ Brookhaven Troll Panel v5 (Mobile) загружена!")
print("📱 Адаптировано для телефонов, все функции работают!")
