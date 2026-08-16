-- Исправленная функция сидения на шее (замените вашу функцию на эту)
local function sitOnNeck(targetPlayer)
    local character = game.Players.LocalPlayer.Character
    local humanoid = character:FindFirstChild("Humanoid")
    local targetCharacter = targetPlayer.Character
    local targetHumanoid = targetCharacter:FindFirstChild("Humanoid")
    
    if not humanoid or not targetHumanoid then return end
    
    local targetHead = targetCharacter:FindFirstChild("Head")
    local HRP = character:FindFirstChild("HumanoidRootPart")
    
    if not targetHead or not HRP then return end
    
    -- Отключаем стандартную анимацию
    humanoid.Sit = true
    
    -- Создаем weld для прикрепления
    local weld = Instance.new("Weld")
    weld.Part0 = targetHead
    weld.Part1 = HRP
    
    -- Правильное позиционирование на шее
    weld.C0 = CFrame.new(0, 0.5, 0) -- Позиция на голове цели
    weld.C1 = CFrame.new(0, -2, 0) * CFrame.Angles(math.rad(-10), 0, 0) -- Тело сидит правильно
    weld.Parent = HRP
    
    -- Настройка рук (обхватывают голову)
    local rightShoulder = character:FindFirstChild("Right Shoulder")
    local leftShoulder = character:FindFirstChild("Left Shoulder")
    
    if rightShoulder and leftShoulder then
        rightShoulder.C1 = CFrame.new(0.5, 0.3, 0) * CFrame.Angles(math.rad(-150), math.rad(-30), math.rad(-60))
        leftShoulder.C1 = CFrame.new(-0.5, 0.3, 0) * CFrame.Angles(math.rad(-150), math.rad(30), math.rad(60))
    end
    
    -- Анимация болтания ног
    local rightHip = character:FindFirstChild("Right Hip")
    local leftHip = character:FindFirstChild("Left Hip")
    local rightLeg = character:FindFirstChild("Right Leg")
    local leftLeg = character:FindFirstChild("Left Leg")
    
    if rightHip and leftHip then
        spawn(function()
            local swingPhase = 0
            while weld.Parent do
                swingPhase = swingPhase + 0.15
                
                -- Болтание ног
                local rightAngle = math.sin(swingPhase) * 30
                local leftAngle = math.sin(swingPhase + math.pi) * 30
                
                rightHip.C1 = CFrame.Angles(math.rad(rightAngle), 0, 0)
                leftHip.C1 = CFrame.Angles(math.rad(leftAngle), 0, 0)
                
                -- Сгибание коленей
                if rightLeg then
                    local kneeAngle = math.abs(math.sin(swingPhase)) * 20
                    rightLeg.C1 = CFrame.Angles(math.rad(-kneeAngle), 0, 0)
                end
                if leftLeg then
                    local kneeAngle = math.abs(math.sin(swingPhase + math.pi)) * 20
                    leftLeg.C1 = CFrame.Angles(math.rad(-kneeAngle), 0, 0)
                end
                
                wait(0.1)
            end
        end)
    end
    
    return weld
end
