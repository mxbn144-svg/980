-- Легальное тренировочное меню для Roblox (только в одиночных серверах!)
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Создание GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 250)
frame.Position = UDim2.new(0.5, -100, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.2
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "⚡ Тренировочное меню"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = frame

-- Кнопка "Высокий прыжок" (только для тренировки)
local jumpBtn = Instance.new("TextButton")
jumpBtn.Size = UDim2.new(0.9, 0, 0, 40)
jumpBtn.Position = UDim2.new(0.05, 0, 0.15, 0)
jumpBtn.Text = "🏃 Высокий прыжок (тренировка)"
jumpBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 200)
jumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpBtn.Parent = frame

jumpBtn.MouseButton1Click:Connect(function()
    humanoid.JumpPower = 80  -- Увеличенный прыжок
    wait(0.5)
    humanoid.JumpPower = 50  -- Возврат к норме, чтобы не было читерства
end)

-- Кнопка "Скорость" (только в одиночной игре)
local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.9, 0, 0, 40)
speedBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
speedBtn.Text = "💨 Ускорение (на 3 сек)"
speedBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 50)
speedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBtn.Parent = frame

speedBtn.MouseButton1Click:Connect(function()
    humanoid.WalkSpeed = 40
    wait(3)
    humanoid.WalkSpeed = 16
end)

-- Кнопка "Сброс"
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.9, 0, 0, 40)
resetBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
resetBtn.Text = "🔄 Сбросить настройки"
resetBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Parent = frame

resetBtn.MouseButton1Click:Connect(function()
    humanoid.WalkSpeed = 16
    humanoid.JumpPower = 50
end)

-- Закрыть меню
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0.9, 0, 0, 40)
closeBtn.Position = UDim2.new(0.05, 0, 0.75, 0)
closeBtn.Text = "❌ Закрыть"
closeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Parent = frame

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)
