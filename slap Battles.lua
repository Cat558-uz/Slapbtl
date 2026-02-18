loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Anti-gameplay-plaused-98021"))()

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function notify(title, text, duration)
	duration = duration or 2
	local mainGui = PlayerGui:FindFirstChild("GhostNotifications")
	if not mainGui then
		mainGui = Instance.new("ScreenGui")
		mainGui.Name = "GhostNotifications"
		mainGui.ResetOnSpawn = false
		mainGui.IgnoreGuiInset = true
		mainGui.Parent = PlayerGui
	end

	local container = mainGui:FindFirstChild("Container")
	if not container then
		container = Instance.new("Frame", mainGui)
		container.Name = "Container"
		container.Size = UDim2.new(0, 270, 1, 0)
		container.Position = UDim2.new(1, -280, 0, 60)
		container.BackgroundTransparency = 1

		local layout = Instance.new("UIListLayout", container)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 6)
		layout.VerticalAlignment = Enum.VerticalAlignment.Top
	end

	-- Detecta tamanho do texto
	local function getTextHeight(txt)
		local temp = Instance.new("TextLabel")
		temp.Size = UDim2.new(1, -20, 0, 0)
		temp.Font = Enum.Font.Gotham
		temp.TextSize = 15
		temp.TextWrapped = true
		temp.Text = txt
		temp.Parent = PlayerGui
		local height = temp.TextBounds.Y
		temp:Destroy()
		return math.clamp(height + 55, 65, 150)
	end

	local frameHeight = getTextHeight(text)

	local frame = Instance.new("Frame")
	frame.Name = "Notification"
	frame.Size = UDim2.new(1, 0, 0, frameHeight)
	frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	frame.BackgroundTransparency = 0.25
	frame.BorderSizePixel = 0
	frame.ClipsDescendants = true
	frame.LayoutOrder = -os.time() -- Faz novas subirem
	frame.Parent = container
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

	local stroke = Instance.new("UIStroke", frame)
	stroke.Thickness = 1.3
	stroke.Color = Color3.fromRGB(80, 80, 80)

	local titleLabel = Instance.new("TextLabel", frame)
	titleLabel.Size = UDim2.new(1, -20, 0, 20)
	titleLabel.Position = UDim2.new(0, 10, 0, 5)
	titleLabel.Text = title
	titleLabel.TextColor3 = Color3.new(1, 1, 1)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 17
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.BackgroundTransparency = 1

	local textLabel = Instance.new("TextLabel", frame)
	textLabel.Size = UDim2.new(1, -20, 0, frameHeight - 40)
	textLabel.Position = UDim2.new(0, 10, 0, 27)
	textLabel.Text = text
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
	textLabel.Font = Enum.Font.Gotham
	textLabel.TextSize = 15
	textLabel.TextWrapped = true
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.TextYAlignment = Enum.TextYAlignment.Top
	textLabel.BackgroundTransparency = 1

	local timeLabel = Instance.new("TextLabel", frame)
	timeLabel.Size = UDim2.new(1, -10, 0, 15)
	timeLabel.Position = UDim2.new(0, 0, 1, -15)
	timeLabel.Text = "(" .. duration .. "s)"
	timeLabel.TextColor3 = Color3.fromRGB(160, 160, 160)
	timeLabel.Font = Enum.Font.Code
	timeLabel.TextSize = 13
	timeLabel.TextXAlignment = Enum.TextXAlignment.Right
	timeLabel.BackgroundTransparency = 1

	local sound = Instance.new("Sound", frame)
	sound.SoundId = "rbxassetid://18595195017"
	sound.Volume = 1
	sound.PlayOnRemove = true
	sound:Destroy()

	frame.Position = UDim2.new(1, 300, 0, 0)
	frame.BackgroundTransparency = 1

	local tweenIn = TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 0.25
	})
	tweenIn:Play()

	task.spawn(function()
		local start = tick()
		while tick() - start < duration and frame.Parent do
			local remaining = math.ceil(duration - (tick() - start))
			timeLabel.Text = "(" .. remaining .. "s)"
			RunService.RenderStepped:Wait()
		end
	end)

	task.delay(duration, function()
		if frame and frame.Parent then
			local tweenOut = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
				Position = UDim2.new(1, 300, 0, 0),
				BackgroundTransparency = 1
			})
			tweenOut:Play()
			tweenOut.Completed:Wait()
			frame:Destroy()
		end
	end)
end

local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Cat558-uz/Testaaa/refs/heads/main/LibTeste.txt"))()

local Window = redzlib:MakeWindow({
  Title = "Havens Hub : 2026 discontinued : Slap Battles",
  SubTitle = "by ghost",
  SaveFolder = "testando | redz lib v5.lua"
})


Window:AddMinimizeButton({
    Button = { Image = "rbxassetid://10734966248", BackgroundTransparency = 7 },
    Corner = { CornerRadius = UDim.new(0, 8) },
})

local Tab1 = Window:MakeTab({"| Home : Hacks End Your Profile", "menu"})

local Paragraph = Tab1:AddParagraph({"Execultor", executorName})

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Pega nickname do jogador
local nickname = player.Name 

-- Novo bloco igual ao do Executor
Tab1:AddParagraph({"Nickname", nickname})
Tab1:AddParagraph({"Version", "[almost]"})

local Section = Tab1:AddSection({" Server"})

Tab1:AddButton({
    Name = "Rejoin Server",
    Callback = function()
    
    
    
        local TeleportService = game:GetService("TeleportService")
        local Players = game:GetService("Players")

        TeleportService:Teleport(game.PlaceId, Players.LocalPlayer)
    end
})

Tab1:AddButton({
    Name = "Abrir Console",
    Callback = function()
        local player = game:GetService("Players").LocalPlayer
        print("ola você abriu o. console[" .. player.Name .. "]")

        local StarterGui = game:GetService("StarterGui")
        pcall(function()
            StarterGui:SetCore("DevConsoleVisible", true)
        end)
    end
})  


-- script create BY ghost
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Tab1 = Tab1 -- aba onde os toggles serão adicionados

-- Variáveis
local floatBypass = false
local infJump = false
local floatParts = {}

-- Função para criar bloco invisível abaixo do player
local function createFloatBlock(yOffset)
	local char = LocalPlayer.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end

	local root = char.HumanoidRootPart
	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = true
	part.Transparency = 1
	part.Size = Vector3.new(6, 1, 6)
	part.CFrame = CFrame.new(root.Position.X, root.Position.Y - yOffset, root.Position.Z)
	part.Parent = workspace
	return part
end

-- Float Bypass (cria plataforma fixa sob o player)
task.spawn(function()
	while task.wait(0.05) do
		if floatBypass then
			local char = LocalPlayer.Character
			if char and char:FindFirstChild("HumanoidRootPart") then
				local part = createFloatBlock(3)
				table.insert(floatParts, part)
				task.delay(0.5, function()
					if part and part.Parent then
						part:Destroy()
					end
				end)
			end
		end
	end
end)

-- Infinite Jump (gera bloco instantâneo a cada pulo)
local UserInputService = game:GetService("UserInputService")

UserInputService.JumpRequest:Connect(function()
	if infJump then
		local char = LocalPlayer.Character
		if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChildOfClass("Humanoid") then
			local hum = char:FindFirstChildOfClass("Humanoid")
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
			local part = createFloatBlock(3)
			task.delay(0.1, function()
				if part and part.Parent then
					part:Destroy()
				end
			end)
		end
	end
end)

-- Toggles na aba
Tab1:AddToggle({
	Name = "Float Bypass (New Method Safe)",
	Default = false,
	Callback = function(v)
		floatBypass = v
		if not v then
			for _, p in ipairs(floatParts) do
				if p and p.Parent then p:Destroy() end
			end
			table.clear(floatParts)
		end
	end
})



local Tabsl = Window:MakeTab({"| Slap : aura", "User"})

local Section = Tabsl:AddSection({"glove 2 slap"})

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GeneralHit")

local ATTACK_DELAY = 2
local ENABLED = false
local lastAttack = 0

-- Função para encontrar o jogador mais próximo
local function getClosestPlayer()
	local closest = nil
	local shortest = math.huge
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = p
			end
		end
	end
	return closest
end

-- Loop principal da Aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target and target.Character and target.Character:FindFirstChild("Right Arm") then
		local args = { target.Character:FindFirstChild("Right Arm") }
		Remote:FireServer(unpack(args))
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabsl:AddToggle({
	Name = "Aura 2x Slaps (needs From Glove 2 Slaps)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

-- Slider de delay de ataque
Tabsl:AddSlider({
	Name = "Delay From Aura ATACK (Careful)",
	Min = 0.1,
	Max = 10,
	Increase = 1,
	Default = 2,
	Callback = function(Value)
		ATTACK_DELAY = Value
	end
})

local Section = Tabsl:AddSection({"slap normal"})

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("b")

local ATTACK_DELAY = 1.8
local ENABLED = false
local lastAttack = 0

-- Função para encontrar o jogador mais próximo
local function getClosestPlayer()
	local closest = nil
	local shortest = math.huge
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = p
			end
		end
	end
	return closest
end

-- Loop principal da Aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target and target.Character and target.Character:FindFirstChild("Right Arm") then
		local args = { target.Character:FindFirstChild("Right Arm") }
		Remote:FireServer(unpack(args))
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabsl:AddToggle({
	Name = "Aura slap normal (CAREFULL with kick)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

-- Slider de delay de ataque
Tabsl:AddSlider({
	Name = "Delay From Aura ATACK (Careful)",
	Min = 1,
	Max = 10,
	Increase = 1,
	Default = 2,
	Callback = function(Value)
		ATTACK_DELAY = Value
	end
})

local Section = Tabsl:AddSection({"counter"})

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local event = ReplicatedStorage:WaitForChild("Counter")

local ANIM_ID = "rbxassetid://13526154547"
local RANGE = 12
local ENABLED = false

-- Função para destacar o jogador inimigo
local function highlightPlayer(target)
	if not target.Character then return end
	if target.Character:FindFirstChild("GhostHighlight") then return end

	local hl = Instance.new("Highlight")
	hl.Name = "GhostHighlight"
	hl.FillColor = Color3.fromRGB(255, 0, 0)
	hl.OutlineColor = Color3.fromRGB(255, 0, 0)
	hl.FillTransparency = 0.5
	hl.Parent = target.Character

	task.delay(1.5, function()
		if hl then hl:Destroy() end
	end)
end

-- Loop principal de verificação
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local myHrp = char.HumanoidRootPart

	for _, other in pairs(Players:GetPlayers()) do
		if other ~= player and other.Character and other.Character:FindFirstChild("HumanoidRootPart") then
			local hrp = other.Character.HumanoidRootPart
			if (myHrp.Position - hrp.Position).Magnitude <= RANGE then
				local hum = other.Character:FindFirstChild("Humanoid")
				if hum then
					local animator = hum:FindFirstChildOfClass("Animator")
					if animator then
						for _, anim in pairs(animator:GetPlayingAnimationTracks()) do
							if anim.Animation and anim.Animation.AnimationId == ANIM_ID then
								event:FireServer()
								highlightPlayer(other)
								break
							end
						end
					end
				end
			end
		end
	end
end)

-- Toggle para ativar o Auto Parry
Tabsl:AddToggle({
	Name = "Auto Parry Counter (meme)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

-- Slider para definir a distância de detecção
Tabsl:AddSlider({
	Name = "Active Studs Aura",
	Min = 1,
	Max = 50,
	Increase = 1,
	Default = 12,
	Callback = function(Value)
		RANGE = Value
	end
})


Tabsl:AddButton({"Get the glove For Use Aura", function(Value)

local counterPart = workspace:WaitForChild("Lobby"):WaitForChild("Counter")
local clickDetector = counterPart:WaitForChild("ClickDetector")

fireclickdetector(clickDetector)

end})

local Section = Tabsl:AddSection({"aura Bull (Stone)"})

-- script create BY ghost
-- Aura Bull (Stone) com ataque automático e Slider de delay

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("BullHit")

local ATTACK_DELAY = 2
local ENABLED = false
local lastAttack = 0

-- Função para encontrar o jogador mais próximo
local function getClosestPlayer()
	local closest = nil
	local shortest = math.huge
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = p
			end
		end
	end
	return closest
end

-- Loop principal da Aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target and target.Character and target.Character:FindFirstChild("Left Arm") then
		local args = { target.Character:FindFirstChild("Left Arm") }
		Remote:FireServer(unpack(args))
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabsl:AddToggle({
	Name = "Aura Bull (Stone)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

-- Slider de delay de ataque
Tabsl:AddSlider({
	Name = "Delay From Aura ATACK (Careful)",
	Min = 1,
	Max = 10,
	Increase = 1,
	Default = 2,
	Callback = function(Value)
		ATTACK_DELAY = Value
	end
})

Tabsl:AddButton({"Get the glove For Use Aura", function(Value)

local BullPart = workspace:WaitForChild("Lobby"):WaitForChild("Bull")
local clickDetector = BullPart:WaitForChild("ClickDetector")

fireclickdetector(clickDetector)


end})

local Section = Tabsl:AddSection({"gloves you can spam SAFE"})

-- script create BY ghost
-- Dois toggles: Spam Bairry e Spam Bairry Fast

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Remote = ReplicatedStorage:WaitForChild("Barrier")

local ENABLED_NORMAL = false
local ENABLED_FAST = false
local lastCast = 0

-- Função para disparar o Barrier
local function castBarrier()
	local args = { [1] = 1 }
	Remote:FireServer(unpack(args))
end

-- Loop do spam normal
RunService.Heartbeat:Connect(function()
	if ENABLED_NORMAL and tick() - lastCast >= 1 then
		castBarrier()
		lastCast = tick()
	end
end)

-- Loop do spam rápido
RunService.Heartbeat:Connect(function()
	if ENABLED_FAST and tick() - lastCast >= 0.1 then
		castBarrier()
		lastCast = tick()
	end
end)

-- Toggle: Spam Bairry
Tabsl:AddToggle({
	Name = "Spam Bairry",
	Default = false,
	Callback = function(v)
		ENABLED_NORMAL = v
		if v then ENABLED_FAST = false end
	end
})

-- Toggle: Spam Bairry Fast
Tabsl:AddToggle({
	Name = "Spam Bairry Fast",
	Default = false,
	Callback = function(v)
		ENABLED_FAST = v
		if v then ENABLED_NORMAL = false end
	end
})

-- script create BY ghost
-- Dois toggles: Spam Sound Spoonfull e Spam Sound Spoonfull Fast

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GeneralAbility")

local ENABLED_NORMAL = false
local ENABLED_FAST = false
local lastCast = 0

-- Função que dispara o efeito
local function playSoundEffect()
	local args = {
		[1] = {
			["state"] = "vfx",
			["origin"] = CFrame.new(-65.91064453125, -5.1728596687316895, 46.160133361816406) * CFrame.Angles(-1.003690286438541e-08, -0.4744654595851898, -1.0719416465576614e-08),
			["vfx"] = "jumptween",
			["sendplr"] = LocalPlayer
		}
	}
	Remote:FireServer(unpack(args))
end

-- Loop do spam normal
RunService.Heartbeat:Connect(function()
	if ENABLED_NORMAL and tick() - lastCast >= 1 then
		playSoundEffect()
		lastCast = tick()
	end
end)

-- Loop do spam rápido
RunService.Heartbeat:Connect(function()
	if ENABLED_FAST and tick() - lastCast >= 0.1 then
		playSoundEffect()
		lastCast = tick()
	end
end)

-- Toggle: Spam Sound Spoonfull
Tabsl:AddToggle({
	Name = "Spam Sound Spoonfull",
	Default = false,
	Callback = function(v)
		ENABLED_NORMAL = v
		if v then ENABLED_FAST = false end
	end
})

-- Toggle: Spam Sound Spoonfull Fast
Tabsl:AddToggle({
	Name = "Spam Sound Spoonfull Fast",
	Default = false,
	Callback = function(v)
		ENABLED_FAST = v
		if v then ENABLED_NORMAL = false end
	end
})

Tabsl:AddButton({"get Fork ( Needs spoonfull )", function(Value)

local args = {
    [1] = {
        ["state"] = "vfx",
        ["vfx"] = "fork"
    }
}

game:GetService("ReplicatedStorage").GeneralAbility:FireServer(unpack(args))



end})

Tabsl:AddButton({"get Aura Vfx ( Needs spoonfull", function(Value)

local args = {
    [1] = {
        ["state"] = "vfx",
        ["vfx"] = "jumpvfx"
    }
}

game:GetService("ReplicatedStorage").GeneralAbility:FireServer(unpack(args))


end})

local Section = Tabsl:AddSection({"aura Blind ( lol )"})

-- script create BY ghost
-- Aura Blind (MAKE THE PLAYER STOP LOL)
-- Dispara o Remote GeneralAbility do ponto de origem até o player mais próximo

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GeneralAbility")

local ENABLED = false
local ATTACK_DELAY = 1.5
local lastAttack = 0

-- Função para obter o jogador mais próximo
local function getClosestPlayer()
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	local closest, distance = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < distance then
				distance = dist
				closest = p
			end
		end
	end
	return closest
end

-- Função que dispara o Remote em direção ao jogador
local function fireAtPlayer(target)
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return end
	if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end

	local origin = myChar.HumanoidRootPart.CFrame
	local goal = target.Character.HumanoidRootPart.CFrame

	local args = {
		[1] = "default",
		[2] = {
			["goal"] = goal,
			["origin"] = origin
		}
	}

	Remote:FireServer(unpack(args))
end

-- Loop principal da aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target then
		fireAtPlayer(target)
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabsl:AddToggle({
	Name = "Aura Blind (MAKE THE PLAYER STOP LOL)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

Tabsl:AddButton({"Get the glove For Use Aura", function(Value)

local BindPart = workspace:WaitForChild("Lobby"):WaitForChild("Bind")
local clickDetector = BindPart:WaitForChild("ClickDetector")

fireclickdetector(clickDetector)
 end
})

local Section = Tabsl:AddSection({"aura Golden ( free Op )"})

-- script create BY ghost
-- Aura Hit Golden (ataca automaticamente o player mais próximo)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GoldenHit")

local ENABLED = false
local lastAttack = 0
local ATTACK_DELAY = 1.0 -- tempo entre ataques

-- Função para encontrar o jogador mais próximo
local function getClosestPlayer()
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	local closest, shortest = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = p
			end
		end
	end
	return closest
end

-- Loop principal da Aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target and target.Character and target.Character:FindFirstChild("Right Leg") then
		local args = {
			[1] = target.Character:FindFirstChild("Right Leg"),
			[2] = true
		}
		Remote:FireServer(unpack(args))
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabsl:AddToggle({
	Name = "Aura Hit Golden",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})


-- script create BY ghost
-- Botão para pegar a glove Golden

Tabsl:AddButton({
	Name = "Get the Golden Glove",
	Callback = function()
		local goldenPart = workspace:WaitForChild("Lobby"):WaitForChild("Golden")
		local clickDetector = goldenPart:WaitForChild("ClickDetector")
		fireclickdetector(clickDetector)
	end
})

local Tabes = Window:MakeTab({"| Esp : Players", "Box"})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Aba RedzHubUI
local TAB = Tabes

-- CONFIG
local ESP_ENABLED = false
local SHOW_NAME = true
local SHOW_NICK = true
local SHOW_STUDS = true
local SHOW_GLOVE = true
local MAX_DISTANCE = 400

local ESP_CACHE = {}

--== FUNÇÕES ==--

local function getToolName(p)
	local char = p.Character
	if not char then return nil end
	for _, v in ipairs(char:GetChildren()) do
		if v:IsA("Tool") then
			return v.Name
		end
	end
	return nil
end

local function removeESP(p)
	if not ESP_CACHE[p] then return end
	local esp = ESP_CACHE[p]
	if esp.Highlight then esp.Highlight:Destroy() end
	if esp.Billboard then esp.Billboard:Destroy() end
	ESP_CACHE[p] = nil
end

local function createESP(p)
	if p == LocalPlayer or ESP_CACHE[p] then return end
	local char = p.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end

	local hrp = char.HumanoidRootPart

	-- Highlight
	local highlight = Instance.new("Highlight")
	highlight.Name = "AuraLine"
	highlight.FillTransparency = 1
	highlight.OutlineTransparency = 0.2
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.Parent = char

	-- Billboard GUI
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "NameTag"
	billboard.AlwaysOnTop = true
	billboard.Size = UDim2.new(0, 200, 0, 70)
	billboard.StudsOffset = Vector3.new(0, 2, 0)
	billboard.MaxDistance = MAX_DISTANCE
	billboard.Parent = hrp

	local function makeLabel(name, posY, color)
		local lbl = Instance.new("TextLabel")
		lbl.Name = name
		lbl.BackgroundTransparency = 1
		lbl.Size = UDim2.new(1, 0, 0.25, 0)
		lbl.Position = UDim2.new(0, 0, posY, 0)
		lbl.Font = Enum.Font.SourceSans
		lbl.TextSize = 13
		lbl.TextColor3 = color
		lbl.TextStrokeTransparency = 0.5
		lbl.Parent = billboard
		return lbl
	end

	local nameLabel = makeLabel("NameLabel", 0.00, Color3.fromRGB(255,255,255))
	local nickLabel = makeLabel("NickLabel", 0.22, Color3.fromRGB(180,200,255))
	local studsLabel = makeLabel("StudsLabel", 0.44, Color3.fromRGB(255,180,180))
	local gloveLabel = makeLabel("GloveLabel", 0.66, Color3.fromRGB(255,220,120))

	ESP_CACHE[p] = {
		Highlight = highlight,
		Billboard = billboard,
		Name = nameLabel,
		Nick = nickLabel,
		Studs = studsLabel,
		Glove = gloveLabel
	}
end

local function updateESP()
	if not ESP_ENABLED then
		for _, esp in pairs(ESP_CACHE) do
			if esp.Highlight then esp.Highlight.Enabled = false end
			if esp.Billboard then esp.Billboard.Enabled = false end
		end
		return
	end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then
			local char = p.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")

			if not char or not hrp then
				removeESP(p)
				continue
			end

			if not ESP_CACHE[p] then
				createESP(p)
			end

			local esp = ESP_CACHE[p]
			local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local dist = (root and (root.Position - hrp.Position).Magnitude) or 0
			local visible = dist <= MAX_DISTANCE

			if visible then
				if esp.Highlight then esp.Highlight.Enabled = true end
				if esp.Billboard then esp.Billboard.Enabled = true end

				esp.Name.Text = SHOW_NAME and p.Name or ""
				esp.Nick.Text = SHOW_NICK and ("/ " .. (p.DisplayName or p.Name)) or ""
				esp.Studs.Text = (SHOW_STUDS and root) and ("/ Studs: " .. math.floor(dist)) or ""

				if SHOW_GLOVE then
					local tool = getToolName(p)
					esp.Glove.Text = tool and ("/ Glove: " .. tool) or ""
				else
					esp.Glove.Text = ""
				end
			else
				if esp.Highlight then esp.Highlight.Enabled = false end
				if esp.Billboard then esp.Billboard.Enabled = false end
			end
		end
	end
end

--== EVENTOS DE ATUALIZAÇÃO ==--

local function onCharacterAdded(p, char)
	task.wait(0.3)
	if ESP_ENABLED then
		createESP(p)
	end
end

local function setupPlayer(p)
	p.CharacterAdded:Connect(function(char)
		onCharacterAdded(p, char)
	end)
	p.CharacterRemoving:Connect(function()
		removeESP(p)
	end)
end

Players.PlayerAdded:Connect(function(p)
	setupPlayer(p)
end)

Players.PlayerRemoving:Connect(removeESP)

for _, p in ipairs(Players:GetPlayers()) do
	if p ~= LocalPlayer then
		setupPlayer(p)
	end
end

RunService.RenderStepped:Connect(updateESP)

--== TOGGLES REDZHUB ==--
TAB:AddToggle({
	Name = " enable ESP",
	Default = false,
	Callback = function(v)
		ESP_ENABLED = v
		if not v then
			for _, p in pairs(Players:GetPlayers()) do
				removeESP(p)
			end
		else
			for _, p in pairs(Players:GetPlayers()) do
				createESP(p)
			end
		end
	end
})
TAB:AddToggle({
	Name = "ESP Name",
	Default = true,
	Callback = function(v) SHOW_NAME = v end
})
TAB:AddToggle({
	Name = "ESP Nickname",
	Default = true,
	Callback = function(v) SHOW_NICK = v end
})
TAB:AddToggle({
	Name = "ESP Studs",
	Default = true,
	Callback = function(v) SHOW_STUDS = v end
})
TAB:AddToggle({
	Name = "ESP Glove",
	Default = true,
	Callback = function(v) SHOW_GLOVE = v end
})

local Tabty = Window:MakeTab({"| Auto Click : Taycoon", "Sword"})

-- script create BY ghost
-- Toggles de Tycoon (Auto Click, Fast Click, Destroy All)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

local TAB = Tabty -- ajuste para o nome da aba do seu hub

-- Variáveis de controle
local autoClick = false
local autoClickFast = false
local destroyAll = false

-- Função para achar o Tycoon do jogador
local function getTycoon(playerName)
	for _, obj in ipairs(workspace:GetChildren()) do
		if string.find(obj.Name, "Tycoon") and string.find(obj.Name, playerName) then
			return obj
		end
	end
	return nil
end

-- Loop Auto Click normal
task.spawn(function()
	while task.wait(0.5) do
		if autoClick then
			local tycoon = getTycoon(LocalPlayer.Name)
			if tycoon and tycoon:FindFirstChild("Click") and tycoon.Click:FindFirstChild("ClickDetector") then
				fireclickdetector(tycoon.Click.ClickDetector)
			end
		end
	end
end)

-- Loop Auto Click rápido
task.spawn(function()
	while task.wait(0.05) do
		if autoClickFast then
			local tycoon = getTycoon(LocalPlayer.Name)
			if tycoon and tycoon:FindFirstChild("Click") and tycoon.Click:FindFirstChild("ClickDetector") then
				fireclickdetector(tycoon.Click.ClickDetector)
			end
		end
	end
end)

-- Loop destruir todos Tycoons
task.spawn(function()
	while task.wait(0.02) do
		if destroyAll then
			for _, plr in ipairs(Players:GetPlayers()) do
				local tycoon = getTycoon(plr.Name)
				if tycoon and tycoon:FindFirstChild("Destruct") and tycoon.Destruct:FindFirstChild("ClickDetector") then
					fireclickdetector(tycoon.Destruct.ClickDetector)
				end
			end
		end
	end
end)

-- Adiciona toggles na aba
TAB:AddToggle({
	Name = "Auto Click Tycoon",
	Default = false,
	Callback = function(v)
		autoClick = v
	end
})

TAB:AddToggle({
	Name = "Auto Click Fast Tycoon",
	Default = false,
	Callback = function(v)
		autoClickFast = v
	end
})

-- script create BY ghost
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Tabty = Tabty -- aba onde serão adicionados os toggles

local autoClick = false
local autoClickFast = false

-- Função que acha o Tycoon mais próximo
local function getNearestTycoon()
	local nearest, minDist = nil, math.huge
	local char = LocalPlayer.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local root = char.HumanoidRootPart
	for _, obj in ipairs(workspace:GetChildren()) do
		if string.find(obj.Name, "Tycoon") and obj:FindFirstChild("Click") and obj.Click:FindFirstChild("ClickDetector") then
			local dist = (root.Position - obj.Click.Position).Magnitude
			if dist < minDist then
				minDist = dist
				nearest = obj
			end
		end
	end
	return nearest
end

-- Auto Click (padrão)
task.spawn(function()
	while task.wait(0.5) do
		if autoClick then
			local tycoon = getNearestTycoon()
			if tycoon and tycoon:FindFirstChild("Click") and tycoon.Click:FindFirstChild("ClickDetector") then
				fireclickdetector(tycoon.Click.ClickDetector)
			end
		end
	end
end)

-- Auto Click Fast
task.spawn(function()
	while task.wait(0.05) do
		if autoClickFast then
			local tycoon = getNearestTycoon()
			if tycoon and tycoon:FindFirstChild("Click") and tycoon.Click:FindFirstChild("ClickDetector") then
				fireclickdetector(tycoon.Click.ClickDetector)
			end
		end
	end
end)

-- Toggles
Tabty:AddToggle({
	Name = "Auto Click (Near Tycoon Help)",
	Default = false,
	Callback = function(v)
		autoClick = v
	end
})

Tabty:AddToggle({
	Name = "Auto Click Fast (Near Tycoon Help)",
	Default = false,
	Callback = function(v)
		autoClickFast = v
	end
})

local Section = Tabty:AddSection({"Troll Players ( Tycoon )"})

Tabty:AddButton({
	Name = "Destroy Nearby Tycoon",
	Callback = function()
		local Players = game:GetService("Players")
		local LocalPlayer = Players.LocalPlayer
		local char = LocalPlayer.Character
		if not char or not char:FindFirstChild("HumanoidRootPart") then return end
		local hrp = char.HumanoidRootPart

		for _, obj in ipairs(workspace:GetChildren()) do
			if string.find(obj.Name, "Tycoon") and obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
				local tycoonPos = obj:GetPivot().Position
				if (tycoonPos - hrp.Position).Magnitude <= 100 then -- 100 studs de alcance, ajustável
					for i = 1, 120 do
						fireclickdetector(obj.Destruct.ClickDetector)
					end
				end
			end
		end
	end
})

TAB:AddToggle({
	Name = "Destroy All Tycoons",
	Default = false,
	Callback = function(v)
		destroyAll = v
	end
})

-- script create BY ghost
local Tabty = Tabty -- aba onde o botão será adicionado

Tabty:AddButton({
	Name = "Fake Destroy ALL Tycoon ( THIS KILL ALL TYCOON NOOB ! )",
	Callback = function()
		for _, obj in ipairs(workspace:GetChildren()) do
			if string.find(obj.Name, "Tycoon") and obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
				for i = 1, 3 do
					fireclickdetector(obj.Destruct.ClickDetector)
				end
			end
		end
	end
})

-- script create BY ghost
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Tabty = Tabty -- aba onde o botão será adicionado

Tabty:AddButton({
	Name = "Destroy My Tycoon",
	Callback = function()
		local name = LocalPlayer.Name
		for _, obj in ipairs(workspace:GetChildren()) do
			if string.find(obj.Name, "Tycoon") and string.find(obj.Name, name) then
				if obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
					fireclickdetector(obj.Destruct.ClickDetector)
				end
			end
		end
	end
})

local Section = Tabty:AddSection({"Troll v3"})

Tabty:AddTextBox({
    Name = "Number set Tycoon Destroy",
    Description = " ONLY number",
    PlaceholderText = "Ex: 1, 2, 3...",
    Callback = function(Value)
        selectedNumber = tonumber(Value) or 1
    end
})

-- Botão: Destroy nearby tycoon
Tabty:AddButton({
    Name = "Set number in Tycoon nearby",
    Callback = function()
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local hrp = char.HumanoidRootPart

        for _, obj in ipairs(workspace:GetChildren()) do
            if string.find(obj.Name, "Tycoon") and obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
                local tycoonPos = obj:GetPivot().Position
                if (tycoonPos - hrp.Position).Magnitude <= 100 then
                    for i = 1, selectedNumber do
                        fireclickdetector(obj.Destruct.ClickDetector)
                    end
                end
            end
        end
    end
})

-- Botão: Destroy Tycoon MT
Tabty:AddButton({
    Name = "Set number in Tycoon MT",
    Callback = function()
        for _, obj in ipairs(workspace:GetChildren()) do
            if string.find(obj.Name, "TycoonMT") and obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
                for i = 1, selectedNumber do
                    fireclickdetector(obj.Destruct.ClickDetector)
                end
            end
        end
    end
})

-- Botão: Destroy ALL tycons
Tabty:AddButton({
    Name = "Set number in ALL tycons",
    Callback = function()
        for _, obj in ipairs(workspace:GetChildren()) do
            if string.find(obj.Name, "Tycoon") and obj:FindFirstChild("Destruct") and obj.Destruct:FindFirstChild("ClickDetector") then
                for i = 1, selectedNumber do
                    fireclickdetector(obj.Destruct.ClickDetector)
                end
            end
        end
    end
})

local Section = Tabty:AddSection({"Safe Zone : THIS NOT PROTECTE YoU COMPLETD( Tycoon + tp )"})

-- script create BY ghost
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Tabty = Tabty -- aba onde serão adicionados os botões

-- Função genérica para teleportar
local function tpTo(pos)
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		LocalPlayer.Character:MoveTo(pos)
	end
end

-- Botões de teleport
Tabty:AddButton({
	Name = "TP : Safe Zone 1",
	Callback = function()
		tpTo(Vector3.new(257, 34, 196))
	end
})

Tabty:AddButton({
	Name = "TP : Safe Zone 2",
	Callback = function()
		tpTo(Vector3.new(248, -16, -3))
	end
})

Tabty:AddButton({
	Name = "TP : Safe Zone 3",
	Callback = function()
		tpTo(Vector3.new(-5, -5, -216))
	end
})

Tabty:AddButton({
	Name = "TP : Safe Zone 4",
	Callback = function()
		tpTo(Vector3.new(-2, -5, 218))
	end
})

Tabty:AddButton({
	Name = "TP : Safe Zone 5",
	Callback = function()
		tpTo(Vector3.new(-393, 51, -17))
	end
})

local Tabf = Window:MakeTab({"| Farming : Methods", "Script"})

-- script create BY ghost
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GeneralHit")

local ATTACK_DELAY = 2
local ENABLED = false
local lastAttack = 0

-- Função para encontrar o jogador mais próximo
local function getClosestPlayer()
	local closest = nil
	local shortest = math.huge
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (p.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = p
			end
		end
	end
	return closest
end

-- Loop principal da Aura
RunService.Heartbeat:Connect(function()
	if not ENABLED then return end
	if tick() - lastAttack < ATTACK_DELAY then return end

	local target = getClosestPlayer()
	if target and target.Character and target.Character:FindFirstChild("Right Arm") then
		local args = { target.Character:FindFirstChild("Right Arm") }
		Remote:FireServer(unpack(args))
		lastAttack = tick()
	end
end)

-- Toggle para ativar/desativar a aura
Tabf:AddToggle({
	Name = "Aura 2x Slaps (needs From Glove 2 Slaps)",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

-- Slider de delay de ataque
Tabf:AddSlider({
	Name = "Delay From Aura ATACK (Careful)",
	Min = 0.1,
	Max = 10,
	Increase = 1,
	Default = 2,
	Callback = function(Value)
		ATTACK_DELAY = Value
	end
})

-- script create BY ghost
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("GeneralHit")

local ENABLED = false
local ATTACK_DELAY = 1.5
local HIT_AMOUNT = 2
local IGNORE_RADIUS = 500
local IGNORE_BELOW_STUDS = 7

-- Parte invisível que segue o player
local followPart = Instance.new("Part")
followPart.Anchored = false
followPart.CanCollide = false
followPart.Transparency = 1
followPart.Size = Vector3.new(4, 1, 4)
followPart.Name = "FollowPart"
followPart.Parent = Workspace

-- Função que faz a parte seguir o player local
local followConn
followConn = RunService.Heartbeat:Connect(function()
	if ENABLED then
		local char = LocalPlayer.Character
		if char and char:FindFirstChild("HumanoidRootPart") then
			local hrp = char.HumanoidRootPart
			followPart.CFrame = hrp.CFrame * CFrame.new(0, -3, 0)
		end
	else
		if followConn then
			followConn:Disconnect()
		end
	end
end)

-- Noclip
local noclipConn
noclipConn = RunService.Stepped:Connect(function()
	if ENABLED then
		local char = LocalPlayer.Character
		if char then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end
	else
		if noclipConn then
			noclipConn:Disconnect()
		end
	end
end)

-- Ignorar jogadores abaixo ou muito altos (Y < local - 7 ou muito longe da Lobby)
local function shouldIgnore(target)
	if not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return true end
	local targetY = target.Character.HumanoidRootPart.Position.Y
	local localY = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character.HumanoidRootPart.Position.Y or 0
	if targetY < localY - IGNORE_BELOW_STUDS then
		return true
	end
	return false
end

-- Jogador mais próximo
local function getClosestPlayer()
	local closest, shortest = nil, math.huge
	local myChar = LocalPlayer.Character
	if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and not shouldIgnore(p) then
			local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local dist = (hrp.Position - myChar.HumanoidRootPart.Position).Magnitude
				if dist < shortest then
					shortest = dist
					closest = p
				end
			end
		end
	end
	return closest
end

-- Auto reativação após morte (teleporta no Lobby)
local lobbyConn
LocalPlayer.CharacterAdded:Connect(function(char)
	if not ENABLED then return end
	task.wait(4)
	local teleportPart = Workspace:FindFirstChild("Lobby")
	if teleportPart and teleportPart:FindFirstChild("Teleport1") and teleportPart.Teleport1:FindFirstChild("TouchInterest") then
		firetouchinterest(char:WaitForChild("HumanoidRootPart"), teleportPart.Teleport1, 0)
		task.wait()
		firetouchinterest(char:WaitForChild("HumanoidRootPart"), teleportPart.Teleport1, 1)
	end
end)

-- Loop principal
local loopActive = false
local function attackLoop()
	loopActive = true
	while ENABLED and loopActive do
		local target = getClosestPlayer()
		local char = LocalPlayer.Character
		if target and char and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			local targetHRP = target.Character.HumanoidRootPart

			-- Teleporta para baixo do alvo
			hrp.CFrame = targetHRP.CFrame * CFrame.new(0, -3, 0)
			task.wait(0.1)

			-- Dá 2 hits
			for i = 1, HIT_AMOUNT do
				if target.Character:FindFirstChild("Right Arm") then
					Remote:FireServer(target.Character["Right Arm"])
				end
				task.wait(0.2)
			end
		end
		task.wait(ATTACK_DELAY)
	end
end

-- Toggle
Tabf:AddToggle({
	Name = "Auto farm ( Use 2x gloves for more effect. )",
	Default = false,
	Callback = function(v)
		ENABLED = v
		loopActive = v
		if ENABLED then
			task.spawn(attackLoop)
		end
	end
})

local Section = Tabf:AddSection({" Farm 2  auto colected slapples"})

-- script create BY ghost
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local ENABLED = false

-- Função para teleportar até qualquer Slapple visível
local function teleportToSlapple()
	local slapplesFolder = Workspace:FindFirstChild("Arena")
		and Workspace.Arena:FindFirstChild("island5")
		and Workspace.Arena.island5:FindFirstChild("Slapples")
	if not slapplesFolder then return end

	for _, slapple in ipairs(slapplesFolder:GetChildren()) do
		if (slapple:IsA("BasePart") or slapple:IsA("Model")) then
			local basePart = slapple:IsA("Model") and slapple:FindFirstChildWhichIsA("BasePart") or slapple
			if basePart and basePart.Transparency < 1 and basePart.Parent ~= nil then
				LocalPlayer.Character:MoveTo(basePart.Position)
				task.wait(0.1)
			end
		end
	end
end

-- Loop de verificação
task.spawn(function()
	while task.wait(0.1) do
		if ENABLED then
			teleportToSlapple()
		end
	end
end)

-- Toggle para ativar/desativar o teleporte
Tabf:AddToggle({
	Name = "Auto TP in All Slapples",
	Default = false,
	Callback = function(v)
		ENABLED = v
	end
})

local Tabp = Window:MakeTab({"| Protection : ragdoll", "Shield"})

-- script create BY ghost
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local ENABLE_FREEZE = false
local ENABLE_LAG = false
local ENABLE_RESET = false

-- Função para obter o valor do ragdoll no workspace
local function getRagdollValue()
	local charInWorkspace = Workspace:FindFirstChild(LocalPlayer.Name)
	if charInWorkspace then
		return charInWorkspace:FindFirstChild("Ragdolled")
	end
	return nil
end

-- Função para congelar personagem
local function freezeCharacter(state)
	local char = LocalPlayer.Character
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = state
		end
	end
end

-- Loop Protection Ragdoll (Freezer)
RunService.Heartbeat:Connect(function()
	if not ENABLE_FREEZE then return end
	local rag = getRagdollValue()
	if rag and rag.Value == true then
		freezeCharacter(true)
	else
		freezeCharacter(false)
	end
end)

-- Loop Protection Ragdoll (Lag Legit)
task.spawn(function()
	while task.wait(0.3) do
		if ENABLE_LAG then
			local rag = getRagdollValue()
			if rag and rag.Value == true then
				freezeCharacter(true)
				task.wait(0.1)
				freezeCharacter(false)
			end
		end
	end
end)

-- Loop Protection Ragdoll Reset
task.spawn(function()
	while task.wait(0.2) do
		if ENABLE_RESET then
			local rag = getRagdollValue()
			if rag and rag.Value == true then
			 
			game:GetService("Players").LocalPlayer.Reset:FireServer()
			
			end
		end
	end
end)

-- Toggle 1: Freezer
Tabp:AddToggle({
	Name = "Protection Ragdoll (Freezer)",
	Default = false,
	Callback = function(v)
		ENABLE_FREEZE = v
	end
})

-- Toggle 2: Lag Legit
Tabp:AddToggle({
	Name = "Protection Ragdoll (Lag fake Legit)",
	Default = false,
	Callback = function(v)
		ENABLE_LAG = v
	end
})

-- Toggle 3: Reset
Tabp:AddToggle({
	Name = "Protection Ragdoll (Reset not recomended)",
	Default = false,
	Callback = function(v)
		ENABLE_RESET = v
	end
})

-- script create BY ghost
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local savedMailCode = nil
local savedMailName = nil

Tabp:AddToggle({
	Name = "Protection Mail (can help u)",
	Default = false,
	Callback = function(v)
		local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		local mail = char:FindFirstChild("YouHaveGotMail")

		if v then
			if mail and mail:IsA("Script") then
				savedMailCode = mail.Source
				savedMailName = mail.Name
				mail:Destroy()
				print("Protection Mail AHAHAHA — script salvo e removido.")
			end
		else
			if savedMailCode and savedMailName then
				local newMail = Instance.new("Script")
				newMail.Name = savedMailName
				newMail.Source = savedMailCode
				newMail.Parent = LocalPlayer.Character
				print("Protection Mail AHAHAHA — script recriado.")
			end
		end
	end
})

local Tabt = Window:MakeTab({"| exploits : Random", "User"})

-- script create BY ghost
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Tabty = Tabty -- aba onde serão adicionados os botões

-- Função genérica para teleportar
local function tpTo(pos)
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		LocalPlayer.Character:MoveTo(pos)
	end
end

-- Botões de teleport
Tabt:AddButton({
	Name = "TP :  1",
	Callback = function()
		tpTo(Vector3.new(257, 34, 196))
	end
})

Tabt:AddButton({
	Name = "TP :  2",
	Callback = function()
		tpTo(Vector3.new(248, -16, -3))
	end
})

Tabt:AddButton({
	Name = "TP :  3",
	Callback = function()
		tpTo(Vector3.new(-5, -5, -216))
	end
})

Tabt:AddButton({
	Name = "TP :  4",
	Callback = function()
		tpTo(Vector3.new(-2, -5, 218))
	end
})

Tabt:AddButton({
	Name = "TP :  5",
	Callback = function()
		tpTo(Vector3.new(-393, 51, -17))
	end
})

Tabt:AddButton({
	Name = "TP :  6",
	Callback = function()
		local pl = game.Players.LocalPlayer
if pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
	pl.Character:MoveTo(Vector3.new(-209, -5, 1))
end
	end
})

Tabt:AddButton({
	Name = "TP :  7",
	Callback = function()
		local pl = game.Players.LocalPlayer
if pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
	pl.Character:MoveTo(Vector3.new(-9, -5, 18))
end
	end
})

local Section = Tabt:AddSection({"others"})

Tabt:AddButton({
	Name = "God mod ( beta No can hit players )",
	Callback = function()
		local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Função para resetar e depois teleportar
local function resetAndTeleport()
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
		LocalPlayer.Character.Humanoid.Health = 0 -- reseta o player
	end

	task.wait(3.5) -- espera 3.5 segundos

	local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	local hrp = char:WaitForChild("HumanoidRootPart")
	hrp.CFrame = CFrame.new(Vector3.new(-9, -5, 18)) -- teleporta
end

resetAndTeleport()
	end
})



Tabt:AddButton({
	Name = "Reset Character",
	Callback = function()
		local char = game.Players.LocalPlayer.Character
		if char and char:FindFirstChildOfClass("Humanoid") then
			char:FindFirstChildOfClass("Humanoid").Health = 0
		end
	end
})

Tabt:AddButton({
	Name = "open Console",
	Callback = function()
		game:GetService("StarterGui"):SetCore("DevConsoleVisible", true)
	end
})



loadstring(game:HttpGet("https://gist.githubusercontent.com/Cat558-uz/220ee42d2ee4694fe4975a19e00e64b3/raw/91efe415c70c7e7cd78d437f46dc5284a6fc8218/gistfile1.txt"))()