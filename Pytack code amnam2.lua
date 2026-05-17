local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "TeleporterUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

local main = Instance.new("Frame")
main.Name = "Main"
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.BorderSizePixel = 0
main.Position = UDim2.new(0.5, -300, 0.5, -200)
main.Size = UDim2.new(0, 600, 0, 400)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.ClipsDescendants = true
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = main

local shadow = Instance.new("ImageLabel")
shadow.BackgroundTransparency = 1
shadow.Position = UDim2.new(0, -15, 0, -15)
shadow.Size = UDim2.new(1, 30, 1, 30)
shadow.Image = "rbxassetid://6014261993"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.7
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(49, 49, 10, 10)
shadow.ZIndex = 0
shadow.Parent = main

local topBar = Instance.new("Frame")
topBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
topBar.BorderSizePixel = 0
topBar.Size = UDim2.new(1, 0, 0, 35)
topBar.Parent = main

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 8)
topBarCorner.Parent = topBar

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 60, 0, 0)
title.Size = UDim2.new(1, -120, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "Lolipops Teleporter"
title.TextColor3 = Color3.fromRGB(220, 220, 230)
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = topBar

local closeBtn = Instance.new("TextButton")
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
closeBtn.BorderSizePixel = 0
closeBtn.Position = UDim2.new(1, -45, 0.5, -10)
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 12
closeBtn.ZIndex = 2
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

local sidebar = Instance.new("Frame")
sidebar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
sidebar.BorderSizePixel = 0
sidebar.Position = UDim2.new(0, 0, 0, 35)
sidebar.Size = UDim2.new(0, 120, 1, -35)
sidebar.Parent = main

local sidebarCorner = Instance.new("UICorner")
sidebarCorner.CornerRadius = UDim.new(0, 8)
sidebarCorner.Parent = sidebar

local content = Instance.new("Frame")
content.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
content.BorderSizePixel = 0
content.Position = UDim2.new(0, 120, 0, 35)
content.Size = UDim2.new(1, -120, 1, -35)
content.ClipsDescendants = true
content.Parent = main

local tabs = {}
local tabPages = {}
local currentTab
local switchTab

local function createTab(name, icon)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
	btn.BorderSizePixel = 0
	btn.Size = UDim2.new(1, -16, 0, 30)
	btn.Position = UDim2.new(0, 8, 0, #tabs * 34 + 8)
	btn.Font = Enum.Font.GothamSemibold
	btn.Text = " " .. icon .. " " .. name
	btn.TextColor3 = Color3.fromRGB(180, 180, 190)
	btn.TextSize = 11
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.ZIndex = 2
	btn.AutoButtonColor = false
	btn.Parent = sidebar

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 5)
	btnCorner.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(50, 50, 60)
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		if btn ~= currentTab then
			TweenService:Create(btn, TweenInfo.new(0.2), {
				BackgroundColor3 = Color3.fromRGB(25, 25, 30)
			}):Play()
		end
	end)

	btn.MouseButton1Click:Connect(function()
		switchTab(btn)
	end)

	table.insert(tabs, btn)
	return btn
end

function switchTab(tab)
	if currentTab then
		TweenService:Create(currentTab, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(25, 25, 30),
			TextColor3 = Color3.fromRGB(180, 180, 190)
		}):Play()
	end
	TweenService:Create(tab, TweenInfo.new(0.2), {
		BackgroundColor3 = Color3.fromRGB(70, 70, 255),
		TextColor3 = Color3.fromRGB(255, 255, 255)
	}):Play()
	currentTab = tab

	for _, page in pairs(tabPages) do
		page.Visible = false
	end
	if tabPages[tab] then
		tabPages[tab].Visible = true
	end
end

local mainTab = createTab("Main", "")
local oldTab = createTab("Old", "")
local pirateTab = createTab("Pirate", "")
local musicTab = createTab("Music", "")
local vikingTab = createTab("Viking", "")
local artTab = createTab("Art", "")
local mathTab = createTab("Math", "")
local memeTab = createTab("Meme", "")
local accTab = createTab("Acc", "")
local cafeTab = createTab("Cafe", "")

local function createPage(parentTab)
	local page = Instance.new("ScrollingFrame")
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.Size = UDim2.new(1, 0, 1, 0)
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.ScrollBarThickness = 4
	page.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
	page.Visible = false
	page.Parent = content

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = page

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 10)
	padding.PaddingLeft = UDim.new(0, 10)
	padding.PaddingRight = UDim.new(0, 10)
	padding.Parent = page

	page.ChildAdded:Connect(function()
		page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
	end)

	tabPages[parentTab] = page
	return page
end

local function createSection(page, sectionName)
	local header = Instance.new("Frame")
	header.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
	header.BorderSizePixel = 0
	header.Size = UDim2.new(1, -10, 0, 26)
	header.Parent = page

	local headerCorner = Instance.new("UICorner")
	headerCorner.CornerRadius = UDim.new(0, 5)
	headerCorner.Parent = header

	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -8, 1, 0)
	label.Position = UDim2.new(0, 8, 0, 0)
	label.Font = Enum.Font.GothamBold
	label.Text = sectionName
	label.TextColor3 = Color3.fromRGB(200, 200, 210)
	label.TextSize = 12
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = header

	local container = Instance.new("Frame")
	container.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
	container.BorderSizePixel = 0
	container.Size = UDim2.new(1, -10, 0, 10)
	container.AutomaticSize = Enum.AutomaticSize.Y
	container.Parent = page

	local containerCorner = Instance.new("UICorner")
	containerCorner.CornerRadius = UDim.new(0, 5)
	containerCorner.Parent = container

	local containerLayout = Instance.new("UIListLayout")
	containerLayout.Padding = UDim.new(0, 6)
	containerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	containerLayout.Parent = container

	local containerPadding = Instance.new("UIPadding")
	containerPadding.PaddingTop = UDim.new(0, 8)
	containerPadding.PaddingBottom = UDim.new(0, 8)
	containerPadding.PaddingLeft = UDim.new(0, 8)
	containerPadding.PaddingRight = UDim.new(0, 8)
	containerPadding.Parent = container

	return container
end

local function addButton(container, text, callback)
	local btn = Instance.new("TextButton")
	btn.BackgroundColor3 = Color3.fromRGB(70, 70, 255)
	btn.BorderSizePixel = 0
	btn.Size = UDim2.new(1, -10, 0, 28)
	btn.Font = Enum.Font.GothamSemibold
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 12
	btn.AutoButtonColor = false
	btn.Parent = container

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 4)
	btnCorner.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(90, 90, 255)
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(70, 70, 255)
		}):Play()
	end)
	btn.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)
	return btn
end

local function addSlider(container, text, min, max, default, callback)
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.new(1, -10, 0, 40)
	frame.Parent = container

	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, 0, 0, 16)
	label.Font = Enum.Font.Gotham
	label.Text = text .. ": " .. default
	label.TextColor3 = Color3.fromRGB(200, 200, 210)
	label.TextSize = 11
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local sliderFrame = Instance.new("Frame")
	sliderFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	sliderFrame.BorderSizePixel = 0
	sliderFrame.Size = UDim2.new(1, 0, 0, 5)
	sliderFrame.Position = UDim2.new(0, 0, 0, 28)
	sliderFrame.Parent = frame
	local sliderCorner = Instance.new("UICorner")
	sliderCorner.CornerRadius = UDim.new(0, 2)
	sliderCorner.Parent = sliderFrame

	local fill = Instance.new("Frame")
	fill.BackgroundColor3 = Color3.fromRGB(70, 70, 255)
	fill.BorderSizePixel = 0
	fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	fill.Parent = sliderFrame
	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0, 2)
	fillCorner.Parent = fill

	local knob = Instance.new("TextButton")
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	knob.Size = UDim2.new(0, 10, 0, 10)
	knob.Position = UDim2.new((default - min) / (max - min), -5, 0.5, -5)
	knob.AutoButtonColor = false
	knob.Text = ""
	knob.Parent = sliderFrame
	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local dragging = false
	local function updateSlider(input)
		local pos = math.clamp((input.Position.X - sliderFrame.AbsolutePosition.X) / sliderFrame.AbsoluteSize.X, 0, 1)
		local value = math.floor(min + (max - min) * pos)
		fill.Size = UDim2.new(pos, 0, 1, 0)
		knob.Position = UDim2.new(pos, -5, 0.5, -5)
		label.Text = text .. ": " .. value
		if callback then callback(value) end
	end

	knob.MouseButton1Down:Connect(function()
		dragging = true
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			updateSlider(input)
		end
	end)
	sliderFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			updateSlider(input)
		end
	end)
end

-- ==================== GLOBAL LOGIC ====================
local platforms = {}

local function teleport(x, y, z)
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	root.CFrame = CFrame.new(x, y, z)
end

local function teleportToPart(part)
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	root.CFrame = part.CFrame + Vector3.new(0, 3, 0)
end

local function createPlatform(x, y, z, sx, sz)
	local p = Instance.new("Part")
	p.Name = "LocalPlatform"
	p.Size = Vector3.new(sx or 10, 1, sz or 10)
	p.Position = Vector3.new(x, y, z)
	p.Anchored = true
	p.CanCollide = true
	p.Transparency = 0.6
	p.BrickColor = BrickColor.new("Bright blue")
	p.Material = Enum.Material.SmoothPlastic
	p.CastShadow = false
	p.Parent = workspace
	table.insert(platforms, p)
	return p
end

local function removePlatforms()
	for _, p in ipairs(platforms) do
		if p then p:Destroy() end
	end
	platforms = {}
end

local function findAllStars()
	local stars = {}
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj.Name == "Star" and obj:IsA("BasePart") then
			table.insert(stars, obj)
		end
	end
	return stars
end

-- ==================== MAIN PAGE ====================
local mainPage = createPage(mainTab)

local sec1 = createSection(mainPage, "General")
addButton(sec1, "Lobby", function()
	teleport(1030.5, 20.8, -344.0)
end)

local sec2 = createSection(mainPage, "Stats")
addSlider(sec2, "Speed", 16, 500, 16, function(v)
	local char = player.Character
	if char then
		local hum = char:FindFirstChild("Humanoid")
		if hum then hum.WalkSpeed = v end
	end
end)
addSlider(sec2, "Jump", 50, 500, 50, function(v)
	local char = player.Character
	if char then
		local hum = char:FindFirstChild("Humanoid")
		if hum then hum.JumpPower = v end
	end
end)

local sec3 = createSection(mainPage, "Main Lolis")
addButton(sec3, "Tele Lolis", function()
	local function findMainLolis()
		local objs = {}
		local lobby = workspace:FindFirstChild("Лобби") or workspace:FindFirstChild("Lobby") or workspace:FindFirstChild("Ð›Ð¾Ð±Ð±Ð¸")
		if lobby then
			local folder = lobby:FindFirstChild("Lolipops")
			if folder then
				for _, obj in ipairs(folder:GetDescendants()) do
					if obj:IsA("BasePart") then table.insert(objs, obj) end
				end
			end
		end
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj.Name == "Lolipop" and obj:IsA("BasePart") then table.insert(objs, obj) end
		end
		return objs
	end

	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	local objs = findMainLolis()
	if #objs == 0 then return end
	for i, obj in ipairs(objs) do
		if obj and obj.Parent and root and root.Parent then
			root.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
			task.wait(0.03)
		end
	end
end)

-- ==================== OLD WORLD ====================
local oldPage = createPage(oldTab)

local function oldRoute()
	local lolis = {
		{x = 4758.6, y = 7.6, z = 1949.5}, {x = 4912.3, y = 65.6, z = 2119.3}, {x = 4939.8, y = 73.6, z = 2182.8},
		{x = 5010.0, y = 56.8, z = 2244.5}, {x = 4841.5, y = 81.1, z = 2266.3}, {x = 4660.3, y = 91.4, z = 2353.4},
		{x = 4697.3, y = 62.8, z = 2477.2}, {x = 4723.3, y = 83.2, z = 2545.1}, {x = 4855.3, y = 105.4, z = 2511.6},
		{x = 4895.1, y = 128.3, z = 2486.9}, {x = 4898.3, y = 126.7, z = 2453.7}, {x = 4943.9, y = 87.6, z = 2579.6},
		{x = 5077.1, y = 79.2, z = 2527.3}, {x = 5130.9, y = 104.4, z = 2573.2}, {x = 5182.1, y = 111.5, z = 2531.1},
		{x = 5281.6, y = 78.9, z = 2556.7}, {x = 5347.4, y = 106.2, z = 2551.2}, {x = 5429.5, y = 90.6, z = 2562.3},
		{x = 5577.3, y = 86.5, z = 2568.2}, {x = 5605.6, y = 96.8, z = 2528.1}, {x = 5655.4, y = 84.3, z = 2471.2},
		{x = 5692.4, y = 81.9, z = 2523.1}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(950.1, 22.6, -449.5)
	task.wait(4)
	createPlatform(4941.2, 50.1, 2183.0, 20, 20)
	createPlatform(4904.2, 103.8, 2406.5, 15, 15)
	task.wait(0.3)
	teleport(4941.2, 51, 2183.0)
	task.wait(0.3)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		root.CFrame = star.CFrame + Vector3.new(0, 5, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(5701.9, 86.1, 2512.7)
	task.wait(0.5)
	removePlatforms()
end

local oldSec1 = createSection(oldPage, "Route")
addButton(oldSec1, "Start Route", function() oldRoute() end)

local oldSec2 = createSection(oldPage, "Fire")
addButton(oldSec2, "Fire 1", function() teleport(4670.7, 53.2, 2279.9) end)
addButton(oldSec2, "Fire 2", function() teleport(4898.4, 105.0, 2442.9) end)
addButton(oldSec2, "Fire 3", function() teleport(5146.4, 128.5, 2554.4) end)
addButton(oldSec2, "Fire 4", function() teleport(5703.2, 83.7, 2493.9) end)

local oldSec3 = createSection(oldPage, "Eagle")
addButton(oldSec3, "Eagle 1", function() teleport(5207.1, 108.7, 2573.9) end)
addButton(oldSec3, "Eagle 2", function() teleport(5619.1, 85.9, 2437.8) end)
addButton(oldSec3, "Eagle 3", function() teleport(5601.2, 86.9, 2628.9) end)

-- ==================== PIRATE WORLD ====================
local piratePage = createPage(pirateTab)

local function pirateRoute()
	local lolis = {
		{x = -1278.2, y = 15.7, z = -6999.2}, {x = -1191.8, y = 22.3, z = -6967.9}, {x = -1158.1, y = 18.1, z = -7020.5},
		{x = -955.6, y = 21.7, z = -6931.6}, {x = -880.2, y = 17.1, z = -6858.9}, {x = -875.7, y = 19.2, z = -6984.2},
		{x = -795.8, y = 17.1, z = -7011.7}, {x = -663.8, y = 17.8, z = -6973.4}, {x = -557.7, y = 12.8, z = -7087.1},
		{x = -428.9, y = 17.3, z = -7242.7}, {x = -482.8, y = 15.2, z = -7344.1}, {x = -458.9, y = 16.4, z = -7421.5},
		{x = -479.9, y = 17.6, z = -7540.6}, {x = -507.8, y = 14.1, z = -7641.7}, {x = -428.4, y = 19.4, z = -7806.3},
		{x = -425.5, y = 10.8, z = -7969.4}, {x = -504.6, y = 18.9, z = -8065.4}, {x = -509.8, y = 15.3, z = -8224.0}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(959.9, 23.7, -489.9)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(-522.4, 46.7, -8265.4)
	task.wait(0.5)
	removePlatforms()
end

local pirSec1 = createSection(piratePage, "Route")
addButton(pirSec1, "Start Route", function() pirateRoute() end)

local pirSec2 = createSection(piratePage, "Bottle")
addButton(pirSec2, "Bottle 1", function() teleport(-1284.3, 22.3, -7006.3) end)
addButton(pirSec2, "Bottle 2", function() teleport(-1496.1, 18.3, -7085.0) end)
addButton(pirSec2, "Bottle 3", function() teleport(-1019.0, 22.5, -6950.8) end)
addButton(pirSec2, "Bottle 4", function() teleport(-506.9, 22.3, -7725.3) end)
addButton(pirSec2, "Bottle 5", function() teleport(-475.9, 22.3, -7575.5) end)

local pirSec3 = createSection(piratePage, "Core")
addButton(pirSec3, "Core 1", function() teleport(-589.0, 13.7, -7706.0) end)
addButton(pirSec3, "Core 2", function() teleport(-685.1, 17.9, -6929.6) end)
addButton(pirSec3, "Core 3", function() teleport(-818.2, 12.5, -6845.4) end)

-- ==================== MUSIC WORLD ====================
local musicPage = createPage(musicTab)

local function musicRoute()
	local lolis = {
		{x = 774.5, y = 26.8, z = -1440.1}, {x = 864.4, y = 28.2, z = -1409.0}, {x = 931.4, y = 43.5, z = -1394.3},
		{x = 965.7, y = 38.1, z = -1433.4}, {x = 997.9, y = 46.7, z = -1585.7}, {x = 935.1, y = 38.8, z = -1671.8},
		{x = 980.9, y = 40.2, z = -1704.6}, {x = 973.6, y = 32.5, z = -1775.6}, {x = 1023.5, y = 42.9, z = -1907.6},
		{x = 1056.8, y = 33.9, z = -1960.6}, {x = 875.8, y = 21.8, z = -1984.7}, {x = 788.6, y = 30.7, z = -1980.1},
		{x = 755.7, y = 28.6, z = -1953.7}, {x = 765.2, y = 21.5, z = -1821.7}, {x = 739.5, y = 18.3, z = -1781.2},
		{x = 718.7, y = 28.0, z = -1724.7}, {x = 682.2, y = 40.9, z = -1738.3}, {x = 697.4, y = 31.2, z = -1685.1},
		{x = 606.3, y = 36.1, z = -1692.1}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(985.2, 23.7, -520.0)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(565.1, 48.8, -1703.9)
	task.wait(0.5)
	removePlatforms()
end

local musSec1 = createSection(musicPage, "Route")
addButton(musSec1, "Start Route", function() musicRoute() end)

local musSec2 = createSection(musicPage, "Violin")
addButton(musSec2, "Violin 1", function() createPlatform(833.6, 15.8, -1370.6, 8, 8) task.wait(0.2) teleport(832.0, 24.6, -1370.9) end)
addButton(musSec2, "Violin 2", function() createPlatform(757.6, 23.3, -1451.6, 8, 8) task.wait(0.2) teleport(759.6, 31.2, -1451.5) end)
addButton(musSec2, "Violin 3", function() createPlatform(941.7, 33.6, -1597.3, 8, 8) task.wait(0.2) teleport(942.2, 42.4, -1597.2) end)
addButton(musSec2, "Violin 4", function() createPlatform(663.5, 21.6, -1749.1, 8, 8) task.wait(0.2) teleport(660.8, 28.9, -1747.7) end)

local musSec3 = createSection(musicPage, "Leaf")
addButton(musSec3, "Leaf 1", function() teleport(1065.3, 33.9, -1992.5) end)
addButton(musSec3, "Leaf 2", function() createPlatform(695.2, 31.6, -1742.9, 8, 8) task.wait(0.2) teleport(695.0, 41.4, -1741.0) end)
addButton(musSec3, "Leaf 3", function() createPlatform(775.3, 17.7, -1705.7, 8, 8) task.wait(0.2) teleport(774.2, 23.5, -1705.7) end)

-- ==================== VIKING WORLD ====================
local vikingPage = createPage(vikingTab)

local function vikingRoute()
	local lolis = {
		{x = -1406.5, y = 14.3, z = 5005.4}, {x = -1408.3, y = 14.5, z = 5046.1}, {x = -1427.7, y = 14.9, z = 4945.8},
		{x = -1754.5, y = 17.6, z = 4854.0}, {x = -1743.8, y = 15.9, z = 4920.2}, {x = -1841.5, y = 12.0, z = 4953.8},
		{x = -1941.5, y = 16.6, z = 4889.2}, {x = -1982.7, y = 12.4, z = 4874.6}, {x = -2085.7, y = 13.3, z = 5057.4},
		{x = -1991.0, y = 17.3, z = 5183.5}, {x = -2004.9, y = 15.3, z = 5374.9}, {x = -2088.0, y = 21.6, z = 5459.1},
		{x = -1959.2, y = 11.3, z = 5546.4}, {x = -2013.2, y = 11.6, z = 5548.1}, {x = -2051.6, y = 17.3, z = 5719.4},
		{x = -2022.5, y = 13.3, z = 5822.0}, {x = -2005.7, y = 13.3, z = 5899.2}, {x = -1961.4, y = 13.3, z = 5892.9}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(1026.5, 22.6, -538.2)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(-1983.7, 35.7, 5872.2)
	task.wait(0.5)
	removePlatforms()
end

local vikSec1 = createSection(vikingPage, "Route")
addButton(vikSec1, "Start Route", function() vikingRoute() end)

local vikSec2 = createSection(vikingPage, "Horn")
addButton(vikSec2, "Horn 1", function() teleport(-1430.9, 15.7, 4931.7) end)
addButton(vikSec2, "Horn 2", function() teleport(-1435.2, 13.3, 5057.7) end)
addButton(vikSec2, "Horn 3", function() teleport(-2078.0, 15.8, 5547.7) end)
addButton(vikSec2, "Horn 4", function() teleport(-2081.5, 14.0, 5472.2) end)
addButton(vikSec2, "Horn 5", function() teleport(-2075.8, 15.4, 5104.2) end)
addButton(vikSec2, "Horn 6", function() teleport(-1986.1, 13.3, 5894.5) end)
addButton(vikSec2, "Horn 7", function() teleport(-1980.1, 13.3, 5839.2) end)

local vikSec3 = createSection(vikingPage, "Axe")
addButton(vikSec3, "Axe 1", function() teleport(-1701.7, 18.6, 4814.9) end)
addButton(vikSec3, "Axe 2", function() teleport(-1716.8, 14.6, 4835.6) end)
addButton(vikSec3, "Axe 3", function() teleport(-1828.5, 15.4, 4815.9) end)
addButton(vikSec3, "Axe 4", function() teleport(-1915.3, 25.6, 5581.1) end)
addButton(vikSec3, "Axe 5", function() teleport(-2017.9, 13.9, 4844.8) end)
addButton(vikSec3, "Axe 6", function() teleport(-2098.3, 25.7, 5096.3) end)

-- ==================== ART WORLD ====================
local artPage = createPage(artTab)

local function artRoute()
	local lolis = {
		{x = -2458.9, y = 40.5, z = 85.0}, {x = -2447.3, y = 29.8, z = -38.1}, {x = -2417.7, y = 22.5, z = -103.1},
		{x = -2485.1, y = 30.4, z = -114.2}, {x = -2416.2, y = 36.8, z = 135.2}, {x = -2611.0, y = 31.5, z = -286.9},
		{x = -2709.2, y = 22.7, z = -314.2}, {x = -2722.4, y = 31.5, z = -375.8}, {x = -2764.3, y = 31.5, z = -376.3},
		{x = -2677.2, y = 37.5, z = -539.2}, {x = -2561.6, y = 51.6, z = -546.2}, {x = -2531.1, y = 38.1, z = -635.3},
		{x = -2588.6, y = 34.2, z = -736.4}, {x = -2574.2, y = 39.1, z = -939.2}, {x = -2740.2, y = 37.4, z = -847.6},
		{x = -2761.6, y = 32.6, z = -899.7}, {x = -2850.9, y = 35.7, z = -888.0}, {x = -2968.8, y = 34.1, z = -849.5},
		{x = -2973.1, y = 34.1, z = -926.8}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(1071.7, 23.7, -522.0)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
		if p.x == -2764.3 then
			createPlatform(-2790.5, 31.9, -545.2, 8, 8)
			task.wait(0.1)
			teleport(-2785.1, 38.1, -549.8)
			task.wait(0.5)
		end
		if p.x == -2561.6 then
			createPlatform(-2638.2, 24.2, -600.2, 8, 8)
			task.wait(0.1)
			teleport(-2633.4, 35.8, -602.5)
			task.wait(0.5)
		end
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(-2949.1, 48.7, -886.7)
	task.wait(0.5)
	removePlatforms()
end

local artSec1 = createSection(artPage, "Route")
addButton(artSec1, "Start Route", function() artRoute() end)

local artSec2 = createSection(artPage, "Drawings")
addButton(artSec2, "Drawing 1", function() teleport(-2443.6, 21.3, 73.0) end)
addButton(artSec2, "Drawing 2", function() teleport(-2508.1, 26.3, -103.1) end)
addButton(artSec2, "Drawing 3", function() teleport(-2527.5, 29.8, -148.6) end)
addButton(artSec2, "Drawing 4", function() teleport(-2637.2, 20.0, -343.5) end)
addButton(artSec2, "Drawing 5", function() createPlatform(-2536.4, 18.7, -346.9, 8, 8) task.wait(0.2) teleport(-2537.2, 23.8, -348.6) end)

local artSec3 = createSection(artPage, "Pants")
addButton(artSec3, "Pants 1", function() createPlatform(-2756.1, 24.3, -456.4, 8, 8) task.wait(0.2) teleport(-2756.3, 30.1, -457.3) end)
addButton(artSec3, "Pants 2", function() teleport(-2651.7, 33.2, -665.7) end)
addButton(artSec3, "Pants 3", function() teleport(-2995.5, 31.7, -823.5) end)
addButton(artSec3, "Pants 4", function() teleport(-2711.5, 31.9, -832.3) end)
addButton(artSec3, "Pants 5", function() createPlatform(-2648.3, 25.1, -954.3, 8, 8) task.wait(0.2) teleport(-2648.6, 29.0, -954.7) end)

-- ==================== MATHEMATICS ====================
local mathPage = createPage(mathTab)

local function mathRoute()
	local lolis = {
		{x = -2624.1, y = 22.2, z = -1944.0}, {x = -2758.9, y = 32.7, z = -1807.9}, {x = -2853.7, y = 36.9, z = -1946.1},
		{x = -2958.9, y = 41.8, z = -1945.9}, {x = -2972.9, y = 41.8, z = -2078.0}, {x = -2828.1, y = 33.4, z = -2143.1},
		{x = -2854.4, y = 33.4, z = -2237.3}, {x = -2937.0, y = 33.4, z = -2342.2}, {x = -2948.7, y = 33.4, z = -2488.7},
		{x = -2677.5, y = 38.4, z = -2349.2}, {x = -2536.0, y = 53.5, z = -2421.0}, {x = -2436.3, y = 33.4, z = -2480.9},
		{x = -2537.1, y = 33.4, z = -2531.0}, {x = -2538.0, y = 52.7, z = -2691.7}, {x = -2487.8, y = 52.7, z = -2758.3},
		{x = -2745.0, y = 76.2, z = -2739.4}, {x = -2848.7, y = 52.7, z = -2649.8}, {x = -2971.2, y = 52.7, z = -2711.9},
		{x = -3306.5, y = 52.7, z = -2749.4}, {x = -3305.6, y = 52.7, z = -2572.0}, {x = -3462.7, y = 36.1, z = -2495.5}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(1103.2, 25.7, -488.8)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(-3311.7, 57.8, -2499.8)
	task.wait(0.5)
	removePlatforms()
end

local mathSec1 = createSection(mathPage, "Route")
addButton(mathSec1, "Start Route", function() mathRoute() end)

local mathSec2 = createSection(mathPage, "Molecule")
addButton(mathSec2, "Mol 1", function() createPlatform(-2570.9, 46.5, -2118.6, 8, 8) task.wait(0.2) teleport(-2571.7, 51.5, -2118.9) end)
addButton(mathSec2, "Mol 2", function() createPlatform(-2562.4, 24.0, -2362.8, 8, 8) task.wait(0.2) teleport(-2560.3, 36.8, -2363.6) end)
addButton(mathSec2, "Mol 3", function() teleport(-2889.9, 33.1, -2499.9) end)
addButton(mathSec2, "Mol 4", function() teleport(-2399.4, 32.5, -2525.7) end)
addButton(mathSec2, "Mol 5", function() teleport(-2803.4, 32.9, -2625.0) end)

local mathSec3 = createSection(mathPage, "Atoms")
addButton(mathSec3, "Atom 1", function() createPlatform(-2462.2, 21.7, -1993.4, 8, 8) task.wait(0.2) teleport(-2463.5, 30.6, -1994.2) end)
addButton(mathSec3, "Atom 2", function() createPlatform(-2845.0, 22.8, -2108.7, 8, 8) task.wait(0.2) teleport(-2845.0, 33.7, -2110.7) end)
addButton(mathSec3, "Atom 3", function() createPlatform(-3311.4, 44.6, -2736.6, 8, 8) task.wait(0.2) teleport(-3307.8, 54.4, -2738.0) end)
addButton(mathSec3, "Atom 4", function() createPlatform(-3237.0, 22.4, -2458.6, 8, 8) task.wait(0.2) teleport(-3234.8, 31.3, -2457.3) end)

-- ==================== MEME SHOP ====================
local memePage = createPage(memeTab)

local function memeRoute()
	local lolis = {
		{x = -4484.7, y = 25.2, z = -90.6}, {x = -4452.2, y = 23.4, z = -74.8}, {x = -4435.7, y = 20.8, z = 66.5},
		{x = -4436.4, y = 21.6, z = 158.2}, {x = -4420.3, y = 22.1, z = 265.7}, {x = -4313.6, y = 22.1, z = 279.3},
		{x = -4201.0, y = 22.1, z = 280.7}, {x = -4170.6, y = 22.8, z = 235.0}, {x = -4184.5, y = 20.9, z = 528.6},
		{x = -4238.9, y = 20.1, z = 598.1}, {x = -4412.9, y = 20.9, z = 631.9}, {x = -4518.6, y = 24.4, z = 538.5},
		{x = -4724.8, y = 35.5, z = 631.4}, {x = -4679.5, y = 32.8, z = 522.4}, {x = -4722.8, y = 35.5, z = 511.6},
		{x = -4789.3, y = 28.2, z = 614.4}, {x = -4908.3, y = 24.1, z = 819.8}, {x = -5038.3, y = 23.7, z = 812.2},
		{x = -5126.8, y = 34.4, z = 591.2}, {x = -5124.9, y = 31.0, z = 435.5}, {x = -4703.6, y = 38.4, z = 223.3},
		{x = -4701.9, y = 32.4, z = 332.0}
	}
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	teleport(1108.8, 23.7, -452.7)
	task.wait(4)
	for _, p in ipairs(lolis) do
		root.CFrame = CFrame.new(p.x, p.y, p.z)
		task.wait(0.5)
	end
	local stars = findAllStars()
	for _, star in ipairs(stars) do
		createPlatform(star.Position.X, star.Position.Y - 5, star.Position.Z, 8, 8)
		task.wait(0.1)
		root.CFrame = star.CFrame + Vector3.new(0, 3, 0)
		task.wait(3)
	end
	root.CFrame = CFrame.new(-4606.7, 51.3, 295.4)
	task.wait(0.5)
	removePlatforms()
end

local memSec1 = createSection(memePage, "Route")
addButton(memSec1, "Start Route", function() memeRoute() end)

local memSec2 = createSection(memePage, "Dragon")
addButton(memSec2, "Dragon 1", function() createPlatform(-4443.0, 14.1, -71.1, 8, 8) task.wait(0.2) teleport(-4445.1, 21.0, -70.3) end)
addButton(memSec2, "Dragon 2", function() createPlatform(-4743.4, 21.9, 254.6, 8, 8) task.wait(0.2) teleport(-4743.4, 27.8, 253.5) end)
addButton(memSec2, "Dragon 3", function() createPlatform(-4429.2, 13.4, 265.4, 8, 8) task.wait(0.2) teleport(-4430.1, 22.3, 264.3) end)
addButton(memSec2, "Dragon 4", function() createPlatform(-4162.0, 12.4, 291.0, 8, 8) task.wait(0.2) teleport(-4160.4, 21.1, 290.9) end)

local memSec3 = createSection(memePage, "Cancel")
addButton(memSec3, "Cancel 1", function() teleport(-4541.0, 28.3, -19.4) end)
addButton(memSec3, "Cancel 2", function() createPlatform(-4703.7, 21.4, 313.3, 8, 8) task.wait(0.2) teleport(-4701.5, 34.2, 313.2) end)
addButton(memSec3, "Cancel 3", function() teleport(-4702.5, 36.3, 385.5) end)
addButton(memSec3, "Cancel 4", function() createPlatform(-5097.1, 11.5, 328.7, 8, 8) task.wait(0.2) teleport(-5096.4, 21.9, 328.4) end)

-- ==================== ACCESSORIES ====================
local accPage = createPage(accTab)

local accSec1 = createSection(accPage, "Teleports")
addButton(accSec1, "Persil", function() teleport(-1518.6, 21.5, -7085.5) end)
addButton(accSec1, "Gardens", function() teleport(1015.6, 33.8, -7.1) end)
addButton(accSec1, "Trinket", function() teleport(-1139.2, 36.2, -154.2) end)
addButton(accSec1, "Felix", function() teleport(764.3, 32.7, -1453.2) end)
addButton(accSec1, "Fruto", function() teleport(845.2, 26.2, -1998.8) end)
addButton(accSec1, "Hany", function() teleport(-2545.5, 34.1, -1803.9) end)
addButton(accSec1, "Gosha", function() teleport(-4401.9, 22.4, 656.0) end)

local accSec2 = createSection(accPage, "Flask")
addButton(accSec2, "Flask 1", function() teleport(-2525.5, 20.4, -1921.9) end)
addButton(accSec2, "Flask 2", function() teleport(-2815.7, 38.8, -2177.0) end)
addButton(accSec2, "Flask 3", function() teleport(-2891.8, 34.1, -2600.5) end)

local accSec3 = createSection(accPage, "Paint")
addButton(accSec3, "Paint 1", function() teleport(-2402.7, 29.8, 119.6) end)
addButton(accSec3, "Paint 2", function() teleport(-2530.2, 29.8, -138.8) end)
addButton(accSec3, "Paint 3", function() teleport(-2553.7, 22.7, -954.8) end)

local accSec4 = createSection(accPage, "Shield")
addButton(accSec4, "Shield 1", function() teleport(-1689.4, 14.5, 4855.1) end)
addButton(accSec4, "Shield 2", function() teleport(-2041.6, 13.3, 4860.8) end)
addButton(accSec4, "Shield 3", function() teleport(-2074.6, 13.3, 5128.0) end)
addButton(accSec4, "Shield 4", function() teleport(-1974.8, 13.3, 5927.2) end)

local accSec5 = createSection(accPage, "Note")
addButton(accSec5, "Note 1", function() teleport(559.3, 38.7, -1727.3) end)
addButton(accSec5, "Note 2", function() createPlatform(922.1, 21.5, -1762.8, 8, 8) task.wait(0.2) teleport(921.3, 38.4, -1762.8) end)
addButton(accSec5, "Note 3", function() teleport(967.8, 36.0, -1393.6) end)
addButton(accSec5, "Note 4", function() teleport(756.7, 24.8, -1412.4) end)
addButton(accSec5, "Note 5", function() createPlatform(741.4, 10.3, -1988.3, 8, 8) task.wait(0.2) teleport(741.2, 20.1, -1988.2) end)

local accSec6 = createSection(accPage, "Box")
addButton(accSec6, "Box", function() teleport(-379.2, 15.7, -7964.7) end)

local accSec7 = createSection(accPage, "Token")
addButton(accSec7, "Token", function() teleport(-4405.6, 20.9, 651.2) end)

-- ==================== CAFE WORLD ====================
local cafePage = createPage(cafeTab)

local cafeSec = createSection(cafePage, "Cafe")
addButton(cafeSec, "Entrance", function() teleport(1038.0, 21.4, -219.9) end)
addButton(cafeSec, "Point", function() teleport(623.4, 26.7, -491.3) end)
addButton(cafeSec, "Exit", function() teleport(645.4, 27.6, -482.0) end)

-- ==================== DRAG & INIT ====================
local draggingMain = false
local dragStart, startPos
topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingMain = true
		dragStart = input.Position
		startPos = main.Position
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if draggingMain and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingMain = false
	end
end)

switchTab(mainTab)
