-- Улучшенный Touch Fling Скрипт (Lua)
local Players = game:Service("Players")
local RunService = game:Service("RunService")
local LocalPlayer = Players.LocalPlayer

-- Функция для запуска флинга
local function ActionFling(TargetCharacter)
    local HRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local TargetHRP = TargetCharacter:FindFirstChild("HumanoidRootPart")
    
    if HRP and TargetHRP then
        -- Сохраняем изначальную скорость, чтобы восстановить её потом
        local OldVelocity = HRP.Velocity
        
        -- Цикл флинга во время касания
        -- Выкручиваем векторную скорость на максимум (BodyVelocity/Velocity метод)
        HRP.Velocity = Vector3.new(999999, 999999, 999999) * 10
        RunService.Heartbeat:Wait()
        
        -- Возвращаем скорость в норму, чтобы вас самого не кикнуло за античит
        HRP.Velocity = OldVelocity
    end
end

-- Отслеживание касания (Touch)
local function CharacterAdded(Character)
    local Torso = Character:WaitForChild("Torso", 5) or Character:WaitForChild("UpperTorso", 5)
    
    if Torso then
        Torso.Touched:Connect(function(Hit)
            local Player = Players:GetPlayerFromCharacter(Hit.Parent)
            if Player and Player ~= LocalPlayer then
                ActionFling(Player.Character)
            end
        end)
    end
end

-- Инициализация для текущего персонажа и при респавне
if LocalPlayer.Character then
    CharacterAdded(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(CharacterAdded)

print("Touch Fling успешно запущен! Просто коснись другого игрока.")
