local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local enabled = false
local connection

--==================================================
-- INTERFAZ ORION
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "ORION_GodMode"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(250, 125)
panel.Position = UDim2.fromOffset(25, 150)
panel.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 32)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "ORION // GOD MODE"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = panel

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.fromOffset(10, 42)
status.BackgroundTransparency = 1
status.Text = "STATUS: OFF"
status.TextColor3 = Color3.fromRGB(255, 100, 100)
status.Font = Enum.Font.GothamBold
status.TextSize = 13
status.Parent = panel

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -20, 0, 38)
toggle.Position = UDim2.fromOffset(10, 78)
toggle.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
toggle.BorderSizePixel = 0
toggle.Text = "GOD MODE [ H ]"
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 13
toggle.Parent = panel

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 7)
toggleCorner.Parent = toggle

--==================================================
-- GOD MODE
--==================================================

local function getHumanoid()

	local character = player.Character
	if not character then
		return nil
	end

	return character:FindFirstChildOfClass("Humanoid")
end

local function stopGodMode()

	enabled = false

	if connection then
		connection:Disconnect()
		connection = nil
	end

	status.Text = "STATUS: OFF"
	status.TextColor3 = Color3.fromRGB(255, 100, 100)
end

local function startGodMode()

	if connection then
		connection:Disconnect()
	end

	enabled = true

	status.Text = "STATUS: ON"
	status.TextColor3 = Color3.fromRGB(100, 255, 150)

	local humanoid = getHumanoid()

	if not humanoid then
		return
	end

	-- Vida inicial
	humanoid.Health = humanoid.MaxHealth

	-- Si la vida baja, intenta restaurarla.
	connection = humanoid.HealthChanged:Connect(function(health)

		if not enabled then
			return
		end

		if health < humanoid.MaxHealth then
			humanoid.Health = humanoid.MaxHealth
		end

	end)
end

local function toggleGodMode()

	if enabled then
		stopGodMode()
	else
		startGodMode()
	end

end

--==================================================
-- H
--==================================================

UserInputService.InputBegan:Connect(function(input, processed)

	if processed then
		return
	end

	if input.KeyCode == Enum.KeyCode.H then
		toggleGodMode()
	end

end)

toggle.MouseButton1Click:Connect(toggleGodMode)

--==================================================
-- RESPAWN
--==================================================

player.CharacterAdded:Connect(function()

	if enabled then

		task.wait(0.5)

		startGodMode()

	end

end)

--==================================================
-- PANEL MOVIBLE
--==================================================

local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1 then

		dragging = true
		dragStart = input.Position
		startPosition = panel.Position

	end

end)

UserInputService.InputChanged:Connect(function(input)

	if not dragging then
		return
	end

	if input.UserInputType ~= Enum.UserInputType.MouseMovement then
		return
	end

	local delta = input.Position - dragStart

	panel.Position = UDim2.new(
		startPosition.X.Scale,
		startPosition.X.Offset + delta.X,

		startPosition.Y.Scale,
		startPosition.Y.Offset + delta.Y
	)

end)

UserInputService.InputEnded:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end

end)

print("ORION GOD MODE cargado. Pulsa H.")