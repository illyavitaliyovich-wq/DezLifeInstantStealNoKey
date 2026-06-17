-- 🌌 MINI STEAL MENU 🌌

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local function Char()
	return player.Character or player.CharacterAdded:Wait()
end

local function Root()
	return Char():WaitForChild("HumanoidRootPart")
end


local gui = Instance.new("ScreenGui")
gui.Name = "MiniStealMenu"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui



local open = Instance.new("TextButton")
open.Parent = gui
open.Size = UDim2.new(0,90,0,35)
open.Position = UDim2.new(0,15,0.5,0)
open.Text = "Open"
open.TextScaled = true
open.BackgroundColor3 = Color3.fromRGB(30,30,50)
open.TextColor3 = Color3.new(1,1,1)

Instance.new("UICorner",open).CornerRadius = UDim.new(0,10)



local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,280,0,400)
frame.Position = UDim2.new(0.5,-140,0.5,-200)
frame.BackgroundColor3 = Color3.fromRGB(15,15,25)
frame.Active = true
frame.Draggable = true

Instance.new("UICorner",frame).CornerRadius = UDim.new(0,18)



local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,45)
title.BackgroundTransparency = 1
title.Text = "DezLife"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)



local close = Instance.new("TextButton")
close.Parent = frame
close.Size = UDim2.new(0,35,0,35)
close.Position = UDim2.new(1,-85,0,5)
close.Text = "-"
close.TextScaled = true
close.BackgroundColor3 = Color3.fromRGB(180,40,40)

Instance.new("UICorner",close).CornerRadius = UDim.new(0,10)



local list = Instance.new("UIListLayout")
list.Parent = frame
list.Padding = UDim.new(0,6)
list.HorizontalAlignment = Enum.HorizontalAlignment.Center



local function Btn(text)

	local b = Instance.new("TextButton")
	b.Parent = frame
	b.Size = UDim2.new(0,235,0,36)
	b.Text = text
	b.TextScaled = true
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(40,40,70)

	Instance.new("UICorner",b).CornerRadius = UDim.new(0,10)

	b.MouseEnter:Connect(function()
		TweenService:Create(b,TweenInfo.new(.15),
		{BackgroundColor3=Color3.fromRGB(70,70,120)}):Play()
	end)

	b.MouseLeave:Connect(function()
		TweenService:Create(b,TweenInfo.new(.15),
		{BackgroundColor3=Color3.fromRGB(40,40,70)}):Play()
	end)

	return b
end



local instant = Btn("Instant steal")
local fast = Btn("Ignore mod")
local forward = Btn("Tp Forward")
local noclipBtn = Btn("NoClip OFF")
local up = Btn("TP UP")
local down = Btn("TP DOWN")
local floatBtn = Btn("Float OFF")



close.MouseButton1Click:Connect(function()
	frame.Visible=false
	open.Visible=true
end)

open.MouseButton1Click:Connect(function()
	frame.Visible=true
	open.Visible=false
end)



-- Instant Steal

local used=false
local respawn


instant.MouseButton1Click:Connect(function()

	local r=Root()

	if not used then

		local hum=Char():FindFirstChildOfClass("Humanoid")

		if hum then
			hum.Health=0
		end

		local c=player.CharacterAdded:Wait()

		local nr=c:WaitForChild("HumanoidRootPart")
		local nh=c:WaitForChild("Humanoid")

		respawn=nr.CFrame

		nh.WalkSpeed=0
		nh.JumpPower=0

		task.wait(0.1)

		nh.WalkSpeed=30
		nh.JumpPower=50

		used=true

	else

		local old=r.CFrame
		local cam=workspace.CurrentCamera

		cam.CameraType=Enum.CameraType.Scriptable

		r.CFrame=respawn

		task.wait(0.1)

		r.CFrame=old

		cam.CameraType=Enum.CameraType.Custom

	end
end)
local invFrame = nil
local scroll = nil

local function UpdateInventory()
	if not scroll then return end

	for _,v in pairs(scroll:GetChildren()) do
		if v:IsA("TextButton") then
			v:Destroy()
		end
	end

	local tools = {}

	local backpack = player:FindFirstChild("Backpack")
	if backpack then
		for _,tool in pairs(backpack:GetChildren()) do
			if tool:IsA("Tool") then
				table.insert(tools,tool)
			end
		end
	end

	local char = player.Character
	if char then
		for _,tool in pairs(char:GetChildren()) do
			if tool:IsA("Tool") then
				table.insert(tools,tool)
			end
		end
	end

	for i,tool in ipairs(tools) do
		local btn = Instance.new("TextButton")
		btn.Parent = scroll
		btn.Size = UDim2.new(1,-5,0,30)
		btn.Position = UDim2.new(0,0,0,(i-1)*35)
		btn.Text = tool.Name
		btn.BackgroundColor3 = Color3.fromRGB(40,40,70)
		btn.TextColor3 = Color3.new(1,1,1)

		btn.MouseButton1Click:Connect(function()
			local hum = Char():FindFirstChildOfClass("Humanoid")

			if hum then
				if tool.Parent == Char() then
					hum:UnequipTools()
				else
					hum:EquipTool(tool)
				end
			end
		end)
	end

	scroll.CanvasSize = UDim2.new(0,0,0,#tools*35)
end

fast.MouseButton1Click:Connect(function()

	if invFrame then
		invFrame:Destroy()
		invFrame = nil
		fast.Text = "Pocket Inventory"
		return
	end

	fast.Text = "Close Inventory"

	invFrame = Instance.new("Frame")
	invFrame.Parent = gui
	invFrame.Size = UDim2.new(0,200,0,250)
	invFrame.Position = UDim2.new(0.5,160,0.5,-125)
	invFrame.BackgroundColor3 = Color3.fromRGB(20,20,35)
	invFrame.Active = true
	invFrame.Draggable = true

	Instance.new("UICorner",invFrame)

	scroll = Instance.new("ScrollingFrame")
	scroll.Parent = invFrame
	scroll.Size = UDim2.new(1,-10,1,-10)
	scroll.Position = UDim2.new(0,5,0,5)
	scroll.CanvasSize = UDim2.new()
	scroll.ScrollBarThickness = 4
	scroll.BackgroundTransparency = 1

	UpdateInventory()
end)

-- TP

forward.MouseButton1Click:Connect(function()
	local r=Root()
	r.CFrame+=r.CFrame.LookVector*3
end)

up.MouseButton1Click:Connect(function()
	Root().CFrame+=Vector3.new(0,70,0)
end)

down.MouseButton1Click:Connect(function()
	Root().CFrame-=Vector3.new(0,60,0)
end)



-- NoClip

local noclip=false

noclipBtn.MouseButton1Click:Connect(function()

	noclip=not noclip

	noclipBtn.Text=noclip and "noclip" or "noclip"

end)


RunService.Stepped:Connect(function()

	if noclip then
		for _,v in pairs(Char():GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide=false
			end
		end
	end

end)



-- Float

local floating=false
local part


floatBtn.MouseButton1Click:Connect(function()

	floating=not floating

	floatBtn.Text=floating and "Float" or "Float"

	if floating then

		part=Instance.new("Part")
		part.Size=Vector3.new(8,1,8)
		part.Transparency=1
		part.Anchored=true
		part.CanCollide=true
		part.Parent=workspace

	else

		if part then part:Destroy() end

	end

end)


RunService.RenderStepped:Connect(function()

	if floating and part then
		part.Position=Root().Position-Vector3.new(0,3,0)
	end

end)

local ProximityPromptService = game:GetService("ProximityPromptService")

local instantInteractEnabled = true
local debounce = {}

ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
	if instantInteractEnabled and not debounce[prompt] then
		debounce[prompt] = true

		prompt.HoldDuration = 0
		fireproximityprompt(prompt)

		task.delay(0.2, function()
			debounce[prompt] = nil
		end)
	end
end)
