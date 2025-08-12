-- Конфигурация
local discordInvite = "https://t.me/wake_roblox" -- замени на свою ссылку

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

-- Создаём основной ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WakeUI"
screenGui.Parent = playerGui

-- Главный контейнер
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 710, 0, 400)
mainFrame.Position = UDim2.new(0.5, -350, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0.05, 0.5)
mainCorner.Parent = mainFrame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 75, 0, 40)
title.Position = UDim2.new(0, 45, 0, 10)
title.BackgroundTransparency = 1
title.Text = "Wake"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = mainFrame

local version = Instance.new("TextLabel")
version.Size = UDim2.new(1, -20, 0, 20)
version.Position = UDim2.new(0, 110, 0, 15)
version.BackgroundTransparency = 1
version.Text = "Alpha [v1.0.0]"
version.TextColor3 = Color3.fromRGB(200, 200, 200)
version.Font = Enum.Font.GothamBold
version.TextSize = 14
version.TextXAlignment = Enum.TextXAlignment.Left
version.Parent = mainFrame

-- Линии
local line = Instance.new("Frame")
line.Size = UDim2.new(0, 2, 0, 400)
line.Position = UDim2.new(0, 240, 0, 0)
line.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
line.BorderSizePixel = 0
line.Parent = mainFrame

local line2 = Instance.new("Frame")
line2.Size = UDim2.new(0, 240, 0, 2)
line2.Position = UDim2.new(0, 0, 0, 60)
line2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
line2.BorderSizePixel = 0
line2.Parent = mainFrame

local functBox = Instance.new("Frame")
functBox.Size = UDim2.new(0, 240, 0, 400)
functBox.Position = UDim2.new(0, 242, 0, 0)
functBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
functBox.BorderSizePixel = 0
functBox.Parent = mainFrame

local line3 = Instance.new("Frame")
line3.Size = UDim2.new(0, 2, 0, 400)
line3.Position = UDim2.new(0, 482, 0, 0)
line3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
line3.BorderSizePixel = 0
line3.Parent = mainFrame

-- Функция создания кнопки
local function createButton(text, posY, parent, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 200, 0, 40)
	btn.Position = UDim2.new(0, 20, 0, posY + 5)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 17
	btn.Text = text

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0.2, 0)
	btnCorner.Parent = btn

	local defaultColor = Color3.fromRGB(35, 35, 35)
	local hoverColor = Color3.fromRGB(50, 50, 50)
	local pressedColor = Color3.fromRGB(70, 70, 70)

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.35), {BackgroundColor3 = hoverColor}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.35), {BackgroundColor3 = defaultColor}):Play()
		TweenService:Create(btn, TweenInfo.new(0.25, Enum.EasingStyle.Back), {Size = UDim2.new(0, 200, 0, 40)}):Play()
	end)
	btn.MouseButton1Down:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = pressedColor, Size = UDim2.new(0, 190, 0, 36)}):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.25, Enum.EasingStyle.Back), {BackgroundColor3 = hoverColor, Size = UDim2.new(0, 200, 0, 40)}):Play()
		if callback then callback() end
	end)

	btn.Parent = parent
	return btn
end

-- Списки функций для каждой категории
local functionsList = {
	UI = {
{"Watermark", function() 
    -- Если watermark уже создан — просто переключаем видимость
    if screenGui:FindFirstChild("WatermarkRect") then
        screenGui.WatermarkRect.Visible = not screenGui.WatermarkRect.Visible
        return
    end

    -- Создаём прямоугольник
    local rect = Instance.new("Frame")
    rect.Name = "WatermarkRect"
    rect.Size = UDim2.new(0, 300, 0, 55)
    rect.Position = UDim2.new(0, 20, 0, 20)
    rect.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    rect.BorderSizePixel = 0
    rect.Active = true -- нужно для перетаскивания
    rect.ZIndex = 50 -- на всякий случай выше других элементов
    rect.Parent = screenGui

    -- Скруглённые углы
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0.25, 0)
    corner.Parent = rect

    -- Левый заголовок "Wake" (фиксированная ширина)
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "WMTitle"
    titleLabel.Size = UDim2.new(0, 50, 1, 0)
    titleLabel.Position = UDim2.new(0, 17, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "Wake"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 18
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 51
    titleLabel.Parent = rect

    -- Правый лейбл с именем игрока (оставшееся место)
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "WMName"
    nameLabel.Size = UDim2.new(0, 130, 1, 0)
    nameLabel.Position = UDim2.new(0, 172, 0, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = "User: " .. player.Name -- <- ВАЖНО: конкатенация через ..
    nameLabel.TextColor3 = Color3.fromRGB(205, 205, 205)
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextSize = 16
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.ZIndex = 51
    nameLabel.Parent = rect

        -- Правый лейбл с именем игрока (оставшееся место)
    local versionLabel = Instance.new("TextLabel")
    versionLabel.Name = "WMName"
    versionLabel.Size = UDim2.new(0, 130, 1, 0)
    versionLabel.Position = UDim2.new(0, 78, 0, 0)
    versionLabel.BackgroundTransparency = 1
    versionLabel.Text = "Alpha v1.0.0"
    versionLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    versionLabel.Font = Enum.Font.Gotham
    versionLabel.TextSize = 16
    versionLabel.TextXAlignment = Enum.TextXAlignment.Left
    versionLabel.ZIndex = 51
    versionLabel.Parent = rect

    -- Логика перетаскивания
    local dragging = false
    local dragInput, dragStart, startPos

    rect.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = rect.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    rect.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            rect.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end},

		{"Arrows", function() 
        


         end},
         
		{"Tracers", function() 
        


         end},


        {"Custom crosshair", function() 
        
local player = game.Players.LocalPlayer
local chGui = Instance.new("ScreenGui")
chGui.IgnoreGuiInset = true 
chGui.Parent = player:WaitForChild("PlayerGui")

    if chGui:FindFirstChild("Crosshair") then
        chGui.Crosshair.Visible = not chGui.Crosshair.Visible
        return
    end


local rect = Instance.new("Frame")
rect.Name = "Crosshair"
rect.Size = UDim2.new(0, 7, 0, 7)
rect.AnchorPoint = Vector2.new(0.5, 0.5) -- центр прямоугольника
rect.Position = UDim2.new(0.5, 0, 0.5, 0) -- центр экрана
rect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
rect.BorderSizePixel = 0
rect.ZIndex = 50
rect.Parent = chGui
        

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = rect

        end}
	},
	Player = {
		{"Player Test 1", function() print("Player Test 1 clicked") end},
		{"Player Test 2", function() print("Player Test 2 clicked") end}
	},
	World = {
		{"World Test 1", function() print("World Test 1 clicked") end}
	},
	PvP = {
		{"PvP Test 1", function() print("PvP Test 1 clicked") end},
		{"PvP Test 2", function() print("PvP Test 2 clicked") end},
		{"PvP Test 3", function() print("PvP Test 3 clicked") end}
	},
	HvH = {
		{"HvH Test 1", function() print("HvH Test 1 clicked") end}
	},
	Home = {
        -- На вкладке Home ничего нет
    }
}

-- Функция отображения функций
local function showFunctions(category)
	functBox:ClearAllChildren()
	for i, funcData in ipairs(functionsList[category]) do
		createButton(funcData[1], 20 + (i - 1) * 50, functBox, funcData[2])
	end
end

-- Кнопки категорий
createButton("UI", 80, mainFrame, function() showFunctions("UI") end)
createButton("Player", 130, mainFrame, function() showFunctions("Player") end)
createButton("World", 180, mainFrame, function() showFunctions("World") end)
createButton("PvP", 230, mainFrame, function() showFunctions("PvP") end)
createButton("HvH", 280, mainFrame, function() showFunctions("HvH") end)
createButton("Home", 330, mainFrame, function() showFunctions("Home") end)

-- Анимации открытия/закрытия
local menuVisible = true
local normalSize = mainFrame.Size

local function hideMenu()
	menuVisible = false
	local tween = TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
	tween:Play()
	tween.Completed:Connect(function()
		mainFrame.Visible = false -- прячем только меню
	end)
end

local function showMenu()
	menuVisible = true
	mainFrame.Visible = true
	mainFrame.Size = UDim2.new(0, 0, 0, 0)
	TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = normalSize}):Play()
end

-- Управление клавишами
UIS.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.UserInputType == Enum.UserInputType.Keyboard then
		if input.KeyCode == Enum.KeyCode.RightShift then
			if menuVisible then
				hideMenu()
			else
				showMenu()
			end
		elseif input.KeyCode == Enum.KeyCode.Insert then
			-- Удаляем меню
			if screenGui then
				screenGui:Destroy()
			end

			-- Удаляем кастомный прицел
			local chGui = playerGui:FindFirstChild("Crosshair")
			if chGui then
				chGui:Destroy()
			end

			-- Удаляем стрелки
			local arrowsGui = playerGui:FindFirstChild("TargetArrowsGui")
			if arrowsGui then
				arrowsGui:Destroy()
			end
		end
	end
end)

