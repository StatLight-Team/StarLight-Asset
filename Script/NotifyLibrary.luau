local Notification = {}
Notification.DefaultSoundId = 3318713980
Notification.DefaultVolume = 0.5
Notification.DefaultStyle = "CrystalMoon"
Notification.DoorsSoundId = 10469938989
Notification.AbysallSoundId = 8784885431
Notification.CrystalMoonIcon = "112316359565666"

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local function getCoreGui()
	local ok, cg = pcall(function() return game:GetService("CoreGui") end)
	if ok and cg then return cg end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

Notification.CoreGui = getCoreGui()

local function formatAssetId(v)
	if type(v) == "number" then
		return "rbxassetid://" .. tostring(v)
	end
	if type(v) == "string" then
		if v:match("^%d+$") then
			return "rbxassetid://" .. v
		end
		return v
	end
	return nil
end

local function playSound(soundId, volume)
	if soundId == nil or soundId == false or soundId == "" then return end
	local url = formatAssetId(soundId)
	if not url then return end
	local sound = Instance.new("Sound")
	sound.SoundId = url
	sound.Volume = volume or Notification.DefaultVolume
	sound.Parent = Notification.CoreGui
	local ok = pcall(function() sound:Play() end)
	if not ok then sound:Destroy() return end
	task.delay(8, function()
		if sound and sound.Parent then sound:Destroy() end
	end)
end

Notification.PlaySound = playSound

-- ==============================
-- STX
-- ==============================
function Notification.STX(self, opts)
	opts = opts or {}
	local Title = opts.Title or "Notification"
	local Description = opts.Description or ""
	local Type = string.lower(tostring(opts.Type or "default"))
	local Time = opts.Time or 5
	local OutlineColor = opts.OutlineColor or Color3.fromRGB(100, 150, 255)
	local Image = opts.Image or ""
	local ImageColor = opts.ImageColor or Color3.fromRGB(255, 255, 255)
	local Callback = opts.Callback or function() end

	local GUI = self.CoreGui:FindFirstChild("STX_Nofitication")
	if not GUI then
		GUI = Instance.new("ScreenGui")
		GUI.Name = "STX_Nofitication"
		GUI.Parent = self.CoreGui
		GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		GUI.ResetOnSpawn = false
		local layout = Instance.new("UIListLayout")
		layout.Name = "STX_NofiticationUIListLayout"
		layout.Parent = GUI
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	end

	if opts.SoundId then playSound(opts.SoundId) end

	local ambientShadow = Instance.new("ImageLabel")
	local Window = Instance.new("Frame")
	local Outline_A = Instance.new("Frame")
	local WindowTitle = Instance.new("TextLabel")
	local WindowDescription = Instance.new("TextLabel")

	ambientShadow.Name = "ambientShadow"
	ambientShadow.Parent = GUI
	ambientShadow.AnchorPoint = Vector2.new(0.5, 0.5)
	ambientShadow.BackgroundTransparency = 1.000
	ambientShadow.BorderSizePixel = 0
	ambientShadow.Position = UDim2.new(0.91525954, 0, 0.936809778, 0)
	ambientShadow.Size = UDim2.new(0, 0, 0, 0)
	ambientShadow.Image = "rbxassetid://1316045217"
	ambientShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
	ambientShadow.ImageTransparency = 0.400
	ambientShadow.ScaleType = Enum.ScaleType.Slice
	ambientShadow.SliceCenter = Rect.new(10, 10, 118, 118)

	Window.Name = "Window"
	Window.Parent = ambientShadow
	Window.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Window.BorderSizePixel = 0
	Window.Position = UDim2.new(0, 5, 0, 5)
	Window.Size = UDim2.new(0, 230, 0, 80)
	Window.ZIndex = 2

	Outline_A.Name = "Outline_A"
	Outline_A.Parent = Window
	Outline_A.BackgroundColor3 = OutlineColor
	Outline_A.BorderSizePixel = 0
	Outline_A.Position = UDim2.new(0, 0, 0, 25)
	Outline_A.Size = UDim2.new(0, 230, 0, 2)
	Outline_A.ZIndex = 5

	WindowTitle.Name = "WindowTitle"
	WindowTitle.Parent = Window
	WindowTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	WindowTitle.BackgroundTransparency = 1.000
	WindowTitle.BorderColor3 = Color3.fromRGB(27, 42, 53)
	WindowTitle.BorderSizePixel = 0
	WindowTitle.Position = UDim2.new(0, 8, 0, 2)
	WindowTitle.Size = UDim2.new(0, 222, 0, 22)
	WindowTitle.ZIndex = 4
	WindowTitle.Font = Enum.Font.GothamSemibold
	WindowTitle.Text = Title
	WindowTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
	WindowTitle.TextSize = 12.000
	WindowTitle.TextXAlignment = Enum.TextXAlignment.Left

	WindowDescription.Name = "WindowDescription"
	WindowDescription.Parent = Window
	WindowDescription.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	WindowDescription.BackgroundTransparency = 1.000
	WindowDescription.BorderColor3 = Color3.fromRGB(27, 42, 53)
	WindowDescription.BorderSizePixel = 0
	WindowDescription.Position = UDim2.new(0, 8, 0, 34)
	WindowDescription.Size = UDim2.new(0, 216, 0, 40)
	WindowDescription.ZIndex = 4
	WindowDescription.Font = Enum.Font.GothamSemibold
	WindowDescription.Text = Description
	WindowDescription.TextColor3 = Color3.fromRGB(180, 180, 180)
	WindowDescription.TextSize = 12.000
	WindowDescription.TextWrapped = true
	WindowDescription.TextXAlignment = Enum.TextXAlignment.Left
	WindowDescription.TextYAlignment = Enum.TextYAlignment.Top

	if Type == "default" then
		task.spawn(function()
			ambientShadow:TweenSize(UDim2.new(0, 240, 0, 90), "Out", "Linear", 0.2)
			Window.Size = UDim2.new(0, 230, 0, 80)
			if typeof(Time) == "Instance" then
				Time.Destroying:Wait()
			else
				Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", Time)
				task.wait(Time)
			end
			ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
			task.wait(0.2)
			ambientShadow:Destroy()
		end)
	elseif Type == "image" then
		ambientShadow:TweenSize(UDim2.new(0, 240, 0, 90), "Out", "Linear", 0.2)
		Window.Size = UDim2.new(0, 230, 0, 80)
		WindowTitle.Position = UDim2.new(0, 24, 0, 2)
		local ImageButton = Instance.new("ImageButton")
		ImageButton.Parent = Window
		ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageButton.BackgroundTransparency = 1.000
		ImageButton.BorderSizePixel = 0
		ImageButton.Position = UDim2.new(0, 4, 0, 4)
		ImageButton.Size = UDim2.new(0, 18, 0, 18)
		ImageButton.ZIndex = 5
		ImageButton.AutoButtonColor = false
		ImageButton.Image = Image
		ImageButton.ImageColor3 = ImageColor
		task.spawn(function()
			if typeof(Time) == "Instance" then
				Time.Destroying:Wait()
			else
				Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", Time)
				task.wait(Time)
			end
			ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
			task.wait(0.2)
			ambientShadow:Destroy()
		end)
	elseif Type == "option" then
		ambientShadow:TweenSize(UDim2.new(0, 240, 0, 110), "Out", "Linear", 0.2)
		Window.Size = UDim2.new(0, 230, 0, 100)
		local Uncheck = Instance.new("ImageButton")
		local Check = Instance.new("ImageButton")
		Uncheck.Name = "Uncheck"
		Uncheck.Parent = Window
		Uncheck.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Uncheck.BackgroundTransparency = 1.000
		Uncheck.BorderSizePixel = 0
		Uncheck.Position = UDim2.new(0, 7, 0, 76)
		Uncheck.Size = UDim2.new(0, 18, 0, 18)
		Uncheck.ZIndex = 5
		Uncheck.AutoButtonColor = false
		Uncheck.Image = "http://www.roblox.com/asset/?id=6031094678"
		Uncheck.ImageColor3 = Color3.fromRGB(255, 84, 84)
		Check.Name = "Check"
		Check.Parent = Window
		Check.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Check.BackgroundTransparency = 1.000
		Check.BorderSizePixel = 0
		Check.Position = UDim2.new(0, 28, 0, 76)
		Check.Size = UDim2.new(0, 18, 0, 18)
		Check.ZIndex = 5
		Check.AutoButtonColor = false
		Check.Image = "http://www.roblox.com/asset/?id=6031094667"
		Check.ImageColor3 = Color3.fromRGB(83, 230, 50)
		task.spawn(function()
			local Stilthere = true
			local function finish(val)
				pcall(function() Callback(val) end)
				ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
				task.wait(0.2)
				ambientShadow:Destroy()
				Stilthere = false
			end
			Uncheck.MouseButton1Click:Connect(function() finish(false) end)
			Check.MouseButton1Click:Connect(function() finish(true) end)
			Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", Time)
			task.wait(Time)
			if Stilthere then
				ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
				task.wait(0.2)
				ambientShadow:Destroy()
			end
		end)
	end
end

-- ==============================
-- Doors
-- ==============================
local DoorsState = nil

local function initDoors(coreGui)
	if DoorsState then return DoorsState end
	DoorsState = {
		GUI = Instance.new("ScreenGui"),
		notifications = {},
		nextY = 15,
		maxQueue = 6,
		activeCount = 0,
	}
	DoorsState.GUI.Name = "CustomNotifyGui"
	if RunService:IsStudio() then
		DoorsState.GUI.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	else
		DoorsState.GUI.Parent = coreGui
	end
	DoorsState.GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	return DoorsState
end

local function closeDoorsNotification(notification)
	if not DoorsState or not notification.Parent then return end
	DoorsState.activeCount = DoorsState.activeCount - 1
	for i, v in ipairs(DoorsState.notifications) do
		if v == notification then
			table.remove(DoorsState.notifications, i)
			break
		end
	end
	notification:TweenPosition(UDim2.new(1, 0, 0, notification.Position.Y.Offset), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.3, true)
	task.wait(0.3)
	notification:Destroy()
	DoorsState.nextY = 15
	for i, v in ipairs(DoorsState.notifications) do
		v:TweenPosition(UDim2.new(1, -300, 0, DoorsState.nextY), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
		DoorsState.nextY = DoorsState.nextY + 75
	end
end

function Notification.Doors(self, opts)
	opts = opts or {}
	local Title = opts.Title or "Notification"
	local Description = opts.Description or ""
	local Duration = opts.Duration or 5
	local Image = opts.Image or "115665550827522"
	local Color = opts.Color or Color3.fromRGB(100, 150, 255)
	local Warning = opts.Warning or "Warning!"

	local ds = initDoors(self.CoreGui)
	if ds.activeCount >= ds.maxQueue then return end
	ds.activeCount = ds.activeCount + 1

	local notification = Instance.new("Frame")
	notification.Name = "Notification"
	notification.Parent = ds.GUI
	notification.BackgroundTransparency = 0
	notification.BackgroundColor3 = Color3.new(1, 1, 1)
	notification.BorderSizePixel = 0
	notification.Size = UDim2.new(0, 280, 0, 62)
	notification.Position = UDim2.new(1, 0, 0, ds.nextY)

	local uiCorner = Instance.new("UICorner")
	uiCorner.CornerRadius = UDim.new(0, 4)
	uiCorner.Parent = notification

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color
	stroke.Thickness = 2
	stroke.Parent = notification
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local iconBg = Instance.new("Frame")
	iconBg.Name = "IconBackground"
	iconBg.Parent = notification
	iconBg.BackgroundColor3 = Color3.fromRGB(248, 248, 248)
	iconBg.BackgroundTransparency = 0
	iconBg.AnchorPoint = Vector2.new(0, 0.5)
	iconBg.Position = UDim2.new(0, 4, 0.5, 0)
	iconBg.Size = UDim2.new(0, 54, 0, 54)

	local iconBgCorner = Instance.new("UICorner")
	iconBgCorner.CornerRadius = UDim.new(0, 4)
	iconBgCorner.Parent = iconBg

	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.Parent = iconBg
	icon.BackgroundTransparency = 1
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Position = UDim2.new(0.5, 0, 0.5, 0)
	icon.Size = UDim2.new(0, 46, 0, 46)
	icon.Image = formatAssetId(Image) or ("rbxassetid://" .. tostring(Image))

	local warningLabel = Instance.new("TextLabel")
	warningLabel.Name = "WarningHeader"
	warningLabel.Parent = notification
	warningLabel.BackgroundTransparency = 1
	warningLabel.Position = UDim2.new(0, 0, 0, -18)
	warningLabel.Size = UDim2.new(1, 0, 0, 16)
	warningLabel.Text = Warning
	warningLabel.TextColor3 = Color
	warningLabel.TextSize = 14
	warningLabel.TextXAlignment = Enum.TextXAlignment.Left
	warningLabel.Font = Enum.Font.GothamBlack

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Parent = notification
	titleLabel.BackgroundTransparency = 1
	titleLabel.Position = UDim2.new(0, 62, 0, 8)
	titleLabel.Size = UDim2.new(0, 210, 0, 20)
	titleLabel.Text = Title
	titleLabel.TextColor3 = Color3.fromRGB(40, 40, 40)
	titleLabel.TextSize = 14
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Font = Enum.Font.GothamBold

	local descLabel = Instance.new("TextLabel")
	descLabel.Name = "Description"
	descLabel.Parent = notification
	descLabel.BackgroundTransparency = 1
	descLabel.Position = UDim2.new(0, 62, 0, 28)
	descLabel.Size = UDim2.new(0, 210, 0, 30)
	descLabel.Text = Description
	descLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
	descLabel.TextSize = 12
	descLabel.TextXAlignment = Enum.TextXAlignment.Left
	descLabel.TextYAlignment = Enum.TextYAlignment.Top
	descLabel.TextWrapped = true
	descLabel.Font = Enum.Font.Gotham

	if opts.Sound ~= false then
		local sid = opts.SoundId
		if sid == nil then sid = self.DoorsSoundId end
		if sid ~= false and sid ~= nil then
			local sound = Instance.new("Sound")
			sound.SoundId = formatAssetId(sid) or "rbxassetid://10469938989"
			sound.Volume = 1
			sound.Parent = notification
			pcall(function() sound:Play() end)
		end
	end

	notification:TweenPosition(UDim2.new(1, -300, 0, ds.nextY), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.35, true)

	table.insert(ds.notifications, notification)
	ds.nextY = ds.nextY + 75

	task.delay(Duration, function()
		closeDoorsNotification(notification)
	end)

	notification.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			closeDoorsNotification(notification)
		end
	end)
end

-- ==============================
-- Abysall
-- ==============================
local AbysallScheme = {
	BackgroundColor = Color3.fromRGB(30, 30, 30),
	AccentColor = Color3.fromRGB(100, 150, 255),
	FontColor = Color3.fromRGB(240, 240, 240),
}

local AbysallState = nil

local function generateRandomString()
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local result = ""
	for i = 1, 12 do
		local idx = math.random(1, #chars)
		result = result .. chars:sub(idx, idx)
	end
	return result
end

local function initAbysall(coreGui)
	if AbysallState then return AbysallState end
	AbysallState = {
		LiveNotifications = 0,
		Notifications = 1,
		Container = Instance.new("ScreenGui"),
	}
	AbysallState.Container.Name = generateRandomString()
	AbysallState.Container.Parent = coreGui
	AbysallState.Container.DisplayOrder = 32767
	AbysallState.Container.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	return AbysallState
end

function Notification.Abysall(self, a, b, c)
	local Title, Desc, Delay
	local SoundId = nil
	local SoundMuted = false
	if type(a) == "table" then
		Title = a.Title or a.TitleText or "..."
		Desc = a.Description or a.Desc or "..."
		Delay = a.Delay or a.Duration or 5
		SoundId = a.SoundId
		if a.Sound == false then SoundMuted = true end
	else
		Title, Desc, Delay = a, b, c
	end
	local IsInstance = typeof(Delay) == "Instance"
	local Duration = IsInstance and 0 or math.max(tonumber(Delay) or 5, 0.25)

	local state = initAbysall(self.CoreGui)

	if not SoundMuted then
		local playId = SoundId
		if playId == nil then playId = self.AbysallSoundId end
		if playId ~= false and playId ~= nil then
			playSound(playId)
		end
	end

	task.spawn(function()
		local Notification2 = Instance.new("Frame")
		local Line = Instance.new("Frame")
		local Warning = Instance.new("ImageLabel")
		local UICorner = Instance.new("UICorner")
		local UICorner2 = Instance.new("UICorner")
		local Title2 = Instance.new("TextLabel")
		local Description = Instance.new("TextLabel")

		Notification2.Name = "Notification"
		Notification2.Parent = state.Container
		Notification2.BackgroundColor3 = AbysallScheme.BackgroundColor
		Notification2.BackgroundTransparency = 0.4
		Notification2.BorderSizePixel = 0
		Notification2.Position = UDim2.new(1, 5, 0, 60 + (60 * state.LiveNotifications))
		Notification2.Size = UDim2.new(0, 420, 0, 50)
		Notification2:SetAttribute("ID", state.Notifications)
		Notification2:SetAttribute("CurrentPosition", Notification2.Position)

		Line.Name = "Line"
		Line.Parent = Notification2
		Line.BackgroundColor3 = AbysallScheme.AccentColor
		Line.BorderSizePixel = 0
		Line.Position = UDim2.new(0, 0, 1, -3)
		Line.Size = UDim2.new(0, 0, 0, 3)

		Warning.Name = "Warning"
		Warning.Parent = Notification2
		Warning.BackgroundTransparency = 1
		Warning.Position = UDim2.new(0, 10, 0, 5)
		Warning.Size = UDim2.new(0, 40, 0, 40)
		Warning.Image = "rbxassetid://3944668821"
		Warning.ImageColor3 = AbysallScheme.AccentColor
		Warning.ScaleType = Enum.ScaleType.Fit

		UICorner.CornerRadius = UDim.new(0, 20)
		UICorner.Parent = Warning

		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = Notification2

		Title2.Name = "Title"
		Title2.Parent = Notification2
		Title2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Title2.BackgroundTransparency = 1
		Title2.Position = UDim2.new(0, 60, 0.155, 0)
		Title2.Size = UDim2.new(0, 205, 0, 15)
		Title2.Text = Title or "..."
		Title2.TextColor3 = AbysallScheme.FontColor
		Title2.TextSize = 10
		Title2.TextStrokeTransparency = 0.75
		Title2.TextXAlignment = Enum.TextXAlignment.Left

		Description.Name = "Description"
		Description.Parent = Notification2
		Description.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Description.BackgroundTransparency = 1
		Description.Position = UDim2.new(0, 60, 0.483, 0)
		Description.Size = UDim2.new(0, 205, 0, 18)
		Description.Text = Desc or "..."
		Description.TextColor3 = AbysallScheme.FontColor
		Description.TextTransparency = 0.1
		Description.TextSize = 10
		Description.TextStrokeTransparency = 0.75
		Description.TextXAlignment = Enum.TextXAlignment.Left

		state.LiveNotifications += 1
		state.Notifications += 1

		TweenService:Create(
			Notification2,
			TweenInfo.new(1, Enum.EasingStyle.Exponential),
			{ Position = UDim2.new(1, -430, 0, Notification2.Position.Y.Offset) }
		):Play()

		task.wait(0.25)
		if IsInstance then
			Delay.Destroying:Wait()
		else
			TweenService:Create(
				Line,
				TweenInfo.new(Duration - 0.25, Enum.EasingStyle.Linear),
				{ Size = UDim2.new(0, 400, 0, 3) }
			):Play()
			task.wait(Duration - 0.25)
		end

		Notification2:SetAttribute("Destroying", true)

		TweenService:Create(
			Notification2,
			TweenInfo.new(0.75, Enum.EasingStyle.Exponential, Enum.EasingDirection.In),
			{ Position = UDim2.new(1, 5, 0, Notification2.Position.Y.Offset) }
		):Play()

		state.LiveNotifications -= 1

		local NotifId = Notification2:GetAttribute("ID")

		for _, Object in state.Container:GetChildren() do
			if Object.Name == "Notification"
				and Object:GetAttribute("ID")
				and Object:GetAttribute("ID") > NotifId
				and Object:GetAttribute("Destroying") ~= true
				and Object.Position.Y.Offset ~= 60
			then
				local NewY = Object:GetAttribute("CurrentPosition").Y.Offset - 60
				Object:SetAttribute("CurrentPosition", UDim2.new(1, -430, 0, NewY))
				TweenService:Create(
					Object,
					TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut),
					{ Position = UDim2.new(1, -430, 0, NewY) }
				):Play()
			end
		end

		task.wait(0.75)
		Notification2:Destroy()
	end)
end

-- ==============================
-- CrystalMoon (new version)
-- ==============================
local crystalTweenService = TweenService
local crystalPlayers = Players
local crystalUserInputService = UserInputService

local CrystalMoon = {}
CrystalMoon.__index = CrystalMoon

local crystalThemes = {
	dark = {
		bgTop = Color3.fromRGB(34, 38, 74),
		bgBottom = Color3.fromRGB(19, 21, 44),
		bgTransparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.45),
			NumberSequenceKeypoint.new(1, 0.55),
		}),
		stroke = Color3.fromRGB(150, 130, 255),
		strokeTransparency = 0.45,
		title = Color3.fromRGB(238, 242, 255),
		message = Color3.fromRGB(158, 168, 208),
		textStroke = 1,
		iconBg = Color3.fromRGB(52, 48, 104),
		iconBgTransparency = 0.35,
		iconStroke = Color3.fromRGB(150, 130, 255),
		iconStrokeTransparency = 0.4,
		iconGradTop = Color3.fromRGB(58, 52, 116),
		iconGradBottom = Color3.fromRGB(34, 32, 72),
		iconGradTransparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.4),
			NumberSequenceKeypoint.new(1, 0.5),
		}),
		track = Color3.fromRGB(255, 255, 255),
		trackTransparency = 0.86,
	},
	light = {
		bgTop = Color3.fromRGB(255, 255, 255),
		bgBottom = Color3.fromRGB(255, 255, 255),
		bgTransparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
		stroke = Color3.fromRGB(230, 230, 250),
		strokeTransparency = 0.65,
		title = Color3.fromRGB(255, 255, 255),
		message = Color3.fromRGB(225, 230, 250),
		textStroke = 0.35,
		iconBg = Color3.fromRGB(80, 70, 140),
		iconBgTransparency = 0.85,
		iconStroke = Color3.fromRGB(200, 190, 255),
		iconStrokeTransparency = 0.6,
		iconGradTop = Color3.fromRGB(100, 90, 180),
		iconGradBottom = Color3.fromRGB(70, 60, 140),
		iconGradTransparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.8),
			NumberSequenceKeypoint.new(1, 0.9),
		}),
		track = Color3.fromRGB(255, 255, 255),
		trackTransparency = 0.9,
	},
}

local crystalDefaults = {
	maxNotifications = 5,
	defaultDuration = 4,
	width = 260,
	minWidth = 180,
	maxWidth = 280,
	slideInTime = 0.45,
	slideOutTime = 0.32,
	repositionTime = 0.22,
	soundVolume = 0.5,
	defaultSoundId = 3318713980,
	displayOrder = 1000,
}

local crystalMobileStyle = {
	padding = 10,
	gap = 6,
	iconSize = 26,
	titleSize = 13,
	messageSize = 11,
	cornerRadius = 10,
	maxWidth = 240,
}

local crystalDesktopStyle = {
	padding = 12,
	gap = 8,
	iconSize = 30,
	titleSize = 14,
	messageSize = 12,
	cornerRadius = 12,
	maxWidth = 280,
}

local crystalAccentColor = Color3.fromRGB(126, 231, 255)
local crystalAccentAltColor = Color3.fromRGB(167, 139, 250)

local function crystalDetectMobile()
	local platform = crystalUserInputService:GetPlatform()
	if platform == Enum.Platform.Android or platform == Enum.Platform.IOS then
		return true
	end
	if crystalUserInputService.TouchEnabled and not crystalUserInputService.KeyboardEnabled then
		return true
	end
	return false
end

local function crystalNormalizeAsset(v)
	if type(v) == "number" then
		return "rbxassetid://" .. v
	end
	if type(v) == "string" then
		if v:match("^%d+$") then
			return "rbxassetid://" .. v
		end
		return v
	end
	return ""
end

local function crystalCancelThread(t)
	if t then
		pcall(task.cancel, t)
	end
end

local function crystalMakeStroke(parent, color, transparency, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Transparency = transparency
	s.Thickness = thickness
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.LineJoinMode = Enum.LineJoinMode.Round
	s.Parent = parent
	return s
end

local function crystalApplyThemeToItem(item, t)
	if item.bgGrad then
		item.bgGrad.Color = ColorSequence.new(t.bgTop, t.bgBottom)
		item.bgGrad.Transparency = t.bgTransparency
	end
	if item.innerStroke then
		item.innerStroke.Color = t.stroke
		item.innerStroke.Transparency = t.strokeTransparency
	end
	if item.titleLabel then
		item.titleLabel.TextColor3 = t.title
		item.titleLabel.TextStrokeTransparency = t.textStroke
	end
	if item.messageLabel then
		item.messageLabel.TextColor3 = t.message
		item.messageLabel.TextStrokeTransparency = t.textStroke
	end
	if item.iconHolder then
		item.iconHolder.BackgroundColor3 = t.iconBg
		item.iconHolder.BackgroundTransparency = t.iconBgTransparency
	end
	if item.iconStroke then
		item.iconStroke.Color = t.iconStroke
		item.iconStroke.Transparency = t.iconStrokeTransparency
	end
	if item.iconGrad then
		item.iconGrad.Color = ColorSequence.new(t.iconGradTop, t.iconGradBottom)
		item.iconGrad.Transparency = t.iconGradTransparency
	end
	if item.track then
		item.track.BackgroundColor3 = t.track
		item.track.BackgroundTransparency = t.trackTransparency
	end
end

function CrystalMoon.new(config)
	config = config or {}
	local self = setmetatable({}, CrystalMoon)

	self.themeName = config.Theme or "dark"
	if not crystalThemes[self.themeName] then
		self.themeName = "dark"
	end
	self.theme = crystalThemes[self.themeName]

	self.cfg = {
		maxNotifications = config.MaxNotifications or crystalDefaults.maxNotifications,
		defaultDuration = config.DefaultDuration or crystalDefaults.defaultDuration,
		width = config.Width or crystalDefaults.width,
		minWidth = config.MinWidth or crystalDefaults.minWidth,
		maxWidth = config.MaxWidth or crystalDefaults.maxWidth,
		slideInTime = config.SlideInTime or crystalDefaults.slideInTime,
		slideOutTime = config.SlideOutTime or crystalDefaults.slideOutTime,
		repositionTime = config.RepositionTime or crystalDefaults.repositionTime,
		soundVolume = config.SoundVolume or crystalDefaults.soundVolume,
		displayOrder = config.DisplayOrder or crystalDefaults.displayOrder,
	}

	local ds = config.DefaultSoundId
	if ds == nil then ds = crystalDefaults.defaultSoundId end
	self.cfg.defaultSoundId = ds

	self.items = {}
	self.nextId = 0
	self.destroyed = false

	self:refreshMetrics()

	local parent = config.Parent
	if not parent then
		local player = crystalPlayers.LocalPlayer
		if player then
			parent = player:WaitForChild("PlayerGui")
		else
			local sg = Instance.new("ScreenGui")
			sg.Name = "CrystalMoon"
			sg.Parent = game:GetService("CoreGui")
			parent = sg
		end
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "CrystalMoon"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.DisplayOrder = self.cfg.displayOrder
	gui.Parent = parent
	self.gui = gui

	pcall(function()
		gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	end)

	local soundFolder = Instance.new("Folder")
	soundFolder.Name = "Sounds"
	soundFolder.Parent = gui
	self.soundFolder = soundFolder

	self.vpConn = nil
	local cam = workspace.CurrentCamera
	if cam then
		self.vpConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			self:onViewportChanged()
		end)
	end

	return self
end

function CrystalMoon:SetTheme(name)
	if not crystalThemes[name] then return false end
	self.themeName = name
	self.theme = crystalThemes[name]

	for _, item in ipairs(self.items) do
		if not item.removing and item.wrapper then
			crystalApplyThemeToItem(item, self.theme)
		end
	end
	return true
end

function CrystalMoon:GetTheme()
	return self.themeName
end

function CrystalMoon:refreshMetrics()
	self.isMobile = crystalDetectMobile()
	local style = self.isMobile and crystalMobileStyle or crystalDesktopStyle

	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)

	local pad = style.padding
	local avail = math.max(140, vp.X - pad * 2)

	local width
	if self.isMobile then
		width = math.min(avail, style.maxWidth)
	else
		local lo = math.min(self.cfg.minWidth, avail)
		local hi = math.min(self.cfg.maxWidth, avail)
		width = math.clamp(self.cfg.width, lo, hi)
	end

	self.metrics = {
		width = width,
		padding = pad,
		gap = style.gap,
		iconSize = style.iconSize,
		titleSize = style.titleSize,
		messageSize = style.messageSize,
		cornerRadius = style.cornerRadius,
		isMobile = self.isMobile,
	}
end

function CrystalMoon:onViewportChanged()
	if self.destroyed then return end
	self:refreshMetrics()

	for _, item in ipairs(self.items) do
		if not item.removing then
			self:applyMetrics(item)
		end
	end
	self:relayout()
end

function CrystalMoon:applyMetrics(item)
	local m = self.metrics
	local textW = math.max(0, m.width - 20 - m.iconSize - 10)

	item.width = m.width
	item.wrapper.Size = UDim2.new(0, m.width, 0, item.lastHeight or 0)
	item.textCol.Size = UDim2.new(0, textW, 0, 0)

	if item.iconHolder then
		item.iconHolder.Size = UDim2.new(0, m.iconSize, 0, m.iconSize)
	end
	if item.titleLabel then
		item.titleLabel.TextSize = m.titleSize
	end
	if item.messageLabel then
		item.messageLabel.TextSize = m.messageSize
	end
end

function CrystalMoon:createNotification(data, id)
	local m = self.metrics
	local t = self.theme
	local width = m.width
	local pad = m.padding
	local accent = data.Accent or crystalAccentColor

	local wrapper = Instance.new("Frame")
	wrapper.Name = "Notif_" .. id
	wrapper.AnchorPoint = Vector2.new(1, 0)
	wrapper.Position = UDim2.new(1, -pad, 0, pad)
	wrapper.Size = UDim2.new(0, width, 0, 0)
	wrapper.BackgroundTransparency = 1
	wrapper.BorderSizePixel = 0
	wrapper.Parent = self.gui

	local initialOffset = width + pad + 20

	local inner = Instance.new("Frame")
	inner.Name = "Body"
	inner.Size = UDim2.new(1, 0, 0, 0)
	inner.Position = UDim2.new(0, -initialOffset, 0, 0)
	inner.AutomaticSize = Enum.AutomaticSize.Y
	inner.BackgroundColor3 = Color3.new(1, 1, 1)
	inner.BorderSizePixel = 0
	inner.ClipsDescendants = false
	inner.Parent = wrapper

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, m.cornerRadius)
	corner.Parent = inner

	local bgGrad = Instance.new("UIGradient")
	bgGrad.Color = ColorSequence.new(t.bgTop, t.bgBottom)
	bgGrad.Rotation = 135
	bgGrad.Transparency = t.bgTransparency
	bgGrad.Parent = inner

	local innerStroke = crystalMakeStroke(inner, t.stroke, t.strokeTransparency, 1)

	local up = Instance.new("UIPadding")
	up.PaddingTop = UDim.new(0, m.isMobile and 8 or 10)
	up.PaddingBottom = UDim.new(0, m.isMobile and 8 or 10)
	up.PaddingLeft = UDim.new(0, 0)
	up.PaddingRight = UDim.new(0, 0)
	up.Parent = inner

	local vList = Instance.new("UIListLayout")
	vList.FillDirection = Enum.FillDirection.Vertical
	vList.SortOrder = Enum.SortOrder.LayoutOrder
	vList.Padding = UDim.new(0, m.gap)
	vList.HorizontalAlignment = Enum.HorizontalAlignment.Center
	vList.Parent = inner

	local row = Instance.new("Frame")
	row.Name = "Header"
	row.LayoutOrder = 1
	row.Size = UDim2.new(1, -20, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.Parent = inner

	local hList = Instance.new("UIListLayout")
	hList.FillDirection = Enum.FillDirection.Horizontal
	hList.SortOrder = Enum.SortOrder.LayoutOrder
	hList.Padding = UDim.new(0, 10)
	hList.VerticalAlignment = Enum.VerticalAlignment.Top
	hList.Parent = row

	local iconHolder = Instance.new("Frame")
	iconHolder.Name = "Icon"
	iconHolder.LayoutOrder = 1
	iconHolder.Size = UDim2.new(0, m.iconSize, 0, m.iconSize)
	iconHolder.BackgroundColor3 = t.iconBg
	iconHolder.BackgroundTransparency = t.iconBgTransparency
	iconHolder.BorderSizePixel = 0
	iconHolder.Parent = row

	local ihCorner = Instance.new("UICorner")
	ihCorner.CornerRadius = UDim.new(0, 8)
	ihCorner.Parent = iconHolder

	local iconGrad = Instance.new("UIGradient")
	iconGrad.Color = ColorSequence.new(t.iconGradTop, t.iconGradBottom)
	iconGrad.Rotation = 135
	iconGrad.Transparency = t.iconGradTransparency
	iconGrad.Parent = iconHolder

	local iconStroke = crystalMakeStroke(iconHolder, t.iconStroke, t.iconStrokeTransparency, 1)

	local iconUrl = crystalNormalizeAsset(data.Icon)
	local hasIcon = iconUrl ~= ""

	local iconImg = Instance.new("ImageLabel")
	iconImg.Name = "Image"
	iconImg.Size = UDim2.new(1, -12, 1, -12)
	iconImg.Position = UDim2.new(0, 6, 0, 6)
	iconImg.BackgroundTransparency = 1
	iconImg.Image = iconUrl
	iconImg.ImageColor3 = (data.IconTint == false) and Color3.new(1, 1, 1) or accent
	iconImg.ScaleType = Enum.ScaleType.Fit
	iconImg.Visible = hasIcon
	iconImg.Parent = iconHolder

	local dot = Instance.new("Frame")
	dot.Name = "Crystal"
	dot.Size = UDim2.new(0, 10, 0, 10)
	dot.AnchorPoint = Vector2.new(0.5, 0.5)
	dot.Position = UDim2.new(0.5, 0, 0.5, 0)
	dot.BackgroundColor3 = Color3.new(1, 1, 1)
	dot.BorderSizePixel = 0
	dot.Visible = not hasIcon
	dot.Parent = iconHolder

	local dotCorner = Instance.new("UICorner")
	dotCorner.CornerRadius = UDim.new(1, 0)
	dotCorner.Parent = dot

	local dotGrad = Instance.new("UIGradient")
	dotGrad.Color = ColorSequence.new(accent, crystalAccentAltColor)
	dotGrad.Rotation = 45
	dotGrad.Parent = dot

	local textW = math.max(0, width - 20 - m.iconSize - 10)

	local textCol = Instance.new("Frame")
	textCol.Name = "TextColumn"
	textCol.LayoutOrder = 2
	textCol.Size = UDim2.new(0, textW, 0, 0)
	textCol.AutomaticSize = Enum.AutomaticSize.Y
	textCol.BackgroundTransparency = 1
	textCol.BorderSizePixel = 0
	textCol.Parent = row

	local tList = Instance.new("UIListLayout")
	tList.FillDirection = Enum.FillDirection.Vertical
	tList.SortOrder = Enum.SortOrder.LayoutOrder
	tList.Padding = UDim.new(0, 2)
	tList.Parent = textCol

	local rich = (data.RichText ~= false)

	local title = nil
	local titleText = data.Title or ""
	if titleText ~= "" then
		title = Instance.new("TextLabel")
		title.Name = "Title"
		title.LayoutOrder = 1
		title.Size = UDim2.new(1, 0, 0, 0)
		title.AutomaticSize = Enum.AutomaticSize.Y
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamBold
		title.TextSize = m.titleSize
		title.TextColor3 = t.title
		title.TextStrokeTransparency = t.textStroke
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextYAlignment = Enum.TextYAlignment.Top
		title.TextWrapped = true
		title.RichText = rich
		title.Text = titleText
		title.Parent = textCol
	end

	local msg = nil
	local msgText = data.Message or data.Text or ""
	if msgText ~= "" then
		msg = Instance.new("TextLabel")
		msg.Name = "Message"
		msg.LayoutOrder = 2
		msg.Size = UDim2.new(1, 0, 0, 0)
		msg.AutomaticSize = Enum.AutomaticSize.Y
		msg.BackgroundTransparency = 1
		msg.Font = Enum.Font.Gotham
		msg.TextSize = m.messageSize
		msg.TextColor3 = t.message
		msg.TextStrokeTransparency = t.textStroke
		msg.TextXAlignment = Enum.TextXAlignment.Left
		msg.TextYAlignment = Enum.TextYAlignment.Top
		msg.TextWrapped = true
		msg.LineHeight = 1.15
		msg.RichText = rich
		msg.Text = msgText
		msg.Parent = textCol
	end

	local duration = data.Duration
	if duration == nil then duration = self.cfg.defaultDuration end

	local track, fill
	if duration and duration > 0 then
		track = Instance.new("Frame")
		track.Name = "ProgressTrack"
		track.LayoutOrder = 2
		track.Size = UDim2.new(1, -20, 0, 3)
		track.BackgroundColor3 = t.track
		track.BackgroundTransparency = t.trackTransparency
		track.BorderSizePixel = 0
		track.Parent = inner

		local trCorner = Instance.new("UICorner")
		trCorner.CornerRadius = UDim.new(1, 0)
		trCorner.Parent = track

		fill = Instance.new("Frame")
		fill.Name = "Fill"
		fill.Size = UDim2.new(1, 0, 1, 0)
		fill.BackgroundColor3 = Color3.new(1, 1, 1)
		fill.BorderSizePixel = 0
		fill.Parent = track

		local fCorner = Instance.new("UICorner")
		fCorner.CornerRadius = UDim.new(1, 0)
		fCorner.Parent = fill

		local fGrad = Instance.new("UIGradient")
		fGrad.Color = ColorSequence.new(accent, crystalAccentAltColor)
		fGrad.Rotation = 0
		fGrad.Parent = fill
	end

	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "CloseButton"
	closeBtn.Size = UDim2.new(1, 0, 1, 0)
	closeBtn.BackgroundTransparency = 1
	closeBtn.Text = ""
	closeBtn.AutoButtonColor = false
	closeBtn.ZIndex = 10
	closeBtn.Parent = wrapper

	local item = {
		id = id,
		wrapper = wrapper,
		inner = inner,
		textCol = textCol,
		fill = fill,
		track = track,
		iconHolder = iconHolder,
		iconGrad = iconGrad,
		iconStroke = iconStroke,
		innerStroke = innerStroke,
		bgGrad = bgGrad,
		titleLabel = title,
		messageLabel = msg,
		dot = dot,
		dotGrad = dotGrad,
		width = width,
		lastHeight = 0,
		justCreated = true,
		removing = false,
	}

	local function syncHeight()
		wrapper.Size = UDim2.new(0, item.width, 0, inner.AbsoluteSize.Y)
	end
	item.sizeConn = inner:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		syncHeight()
		if not item.removing then
			self:relayout()
		end
	end)

	closeBtn.MouseButton1Click:Connect(function()
		self:Dismiss(id)
	end)

	return item
end

function CrystalMoon:relayout()
	if self.destroyed then return end
	local m = self.metrics
	local y = m.padding

	for _, item in ipairs(self.items) do
		if not item.removing then
			local h = item.wrapper.AbsoluteSize.Y
			if h <= 0 then
				break
			end
			item.lastHeight = h

			local targetPos = UDim2.new(1, -m.padding, 0, y)

			if item.justCreated then
				item.justCreated = false
				item.wrapper.Position = targetPos
			else
				local curY = item.wrapper.Position.Y.Offset
				if math.abs(curY - y) > 0.5 then
					crystalTweenService:Create(
						item.wrapper,
						TweenInfo.new(self.cfg.repositionTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Position = targetPos }
					):Play()
				end
			end

			y = y + h + m.gap
		end
	end
end

function CrystalMoon:playSound(soundId)
	if soundId == false then return end
	local id = soundId
	if id == nil then id = self.cfg.defaultSoundId end
	if id == nil or id == false or id == "" then return end

	local sound = Instance.new("Sound")
	sound.SoundId = crystalNormalizeAsset(id)
	sound.Volume = self.cfg.soundVolume
	sound.Parent = self.soundFolder

	local ok = pcall(function()
		sound:Play()
	end)
	if not ok then
		sound:Destroy()
		return
	end

	task.delay(8, function()
		if sound and sound.Parent then
			sound:Destroy()
		end
	end)
end

function CrystalMoon:startNotification(item, data)
	local duration = data.Duration
	if duration == nil then duration = self.cfg.defaultDuration end

	task.spawn(function()
		if self.destroyed or item.removing then return end
		task.wait()
		if self.destroyed or item.removing or not item.wrapper then return end

		self:relayout()

		local slideIn = crystalTweenService:Create(
			item.inner,
			TweenInfo.new(self.cfg.slideInTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Position = UDim2.new(0, 0, 0, 0) }
		)
		slideIn:Play()
		item.slideTween = slideIn

		if duration and duration > 0 then
			if item.fill then
				local progTween = crystalTweenService:Create(
					item.fill,
					TweenInfo.new(duration, Enum.EasingStyle.Linear),
					{ Size = UDim2.new(0, 0, 1, 0) }
				)
				progTween:Play()
				item.progressTween = progTween
			end

			item.timer = task.delay(duration, function()
				if not self.destroyed then
					self:Dismiss(item.id)
				end
			end)
		end
	end)
end

function CrystalMoon:destroyItem(item, instant)
	if item.removing and not instant then return end
	item.removing = true

	crystalCancelThread(item.timer)
	item.timer = nil

	if item.progressTween then
		item.progressTween:Cancel()
		item.progressTween = nil
	end
	if item.slideTween then
		item.slideTween:Cancel()
		item.slideTween = nil
	end
	if item.sizeConn then
		item.sizeConn:Disconnect()
		item.sizeConn = nil
	end

	if instant then
		if item.wrapper then
			item.wrapper:Destroy()
			item.wrapper = nil
		end
		return
	end

	local m = self.metrics
	local offset = item.width + m.padding + 20

	local outTween = crystalTweenService:Create(
		item.inner,
		TweenInfo.new(self.cfg.slideOutTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Position = UDim2.new(0, offset, 0, 0) }
	)
	item.slideTween = outTween
	outTween:Play()

	outTween.Completed:Connect(function()
		if item.wrapper then
			item.wrapper:Destroy()
			item.wrapper = nil
		end
	end)
end

function CrystalMoon:Notify(input)
	if self.destroyed then return nil end

	local data
	if typeof(input) == "string" then
		data = { Message = input }
	elseif typeof(input) == "table" then
		data = input
	else
		return nil
	end

	self.nextId = self.nextId + 1
	local id = self.nextId

	local item = self:createNotification(data, id)
	table.insert(self.items, item)

	while #self.items > self.cfg.maxNotifications do
		local oldest = table.remove(self.items, 1)
		self:destroyItem(oldest, true)
	end

	self:relayout()
	self:playSound(data.SoundId)
	self:startNotification(item, data)

	return id
end

function CrystalMoon:Dismiss(id)
	for i, item in ipairs(self.items) do
		if item.id == id then
			table.remove(self.items, i)
			self:destroyItem(item, false)
			self:relayout()
			return true
		end
	end
	return false
end

function CrystalMoon:DismissAll()
	for i = #self.items, 1, -1 do
		local item = table.remove(self.items, i)
		self:destroyItem(item, false)
	end
end

function CrystalMoon:Destroy()
	if self.destroyed then return end
	self.destroyed = true

	if self.vpConn then
		self.vpConn:Disconnect()
		self.vpConn = nil
	end

	for _, item in ipairs(self.items) do
		crystalCancelThread(item.timer)
		if item.progressTween then item.progressTween:Cancel() end
		if item.slideTween then item.slideTween:Cancel() end
		if item.sizeConn then item.sizeConn:Disconnect() end
	end
	self.items = {}

	if self.gui then
		self.gui:Destroy()
		self.gui = nil
	end
end

function CrystalMoon:IsMobile()
	return self.metrics and self.metrics.isMobile or false
end

local CrystalInstance = nil

local function getCrystalMoon(coreGui)
	if CrystalInstance then return CrystalInstance end
	CrystalInstance = CrystalMoon.new({
		DefaultSoundId = Notification.DefaultSoundId,
		SoundVolume = Notification.DefaultVolume,
		Parent = coreGui,
	})
	return CrystalInstance
end

function Notification.CrystalMoon(self, opts)
	opts = opts or {}
	local cm = getCrystalMoon(self.CoreGui)
	return cm:Notify({
		Title = opts.Title or "Notification",
		Message = opts.Message or opts.Description or "",
		Duration = opts.Duration,
		Icon = opts.Icon or self.CrystalMoonIcon,
		Accent = opts.Accent,
		IconTint = opts.IconTint,
		RichText = opts.RichText,
		SoundId = opts.SoundId,
	})
end

function Notification.Notify(self, opts)
	opts = opts or {}
	local style = string.lower(tostring(opts.Style or self.DefaultStyle))
	if style == "stx" then
		return self:STX(opts)
	elseif style == "doors" then
		return self:Doors(opts)
	elseif style == "abysall" then
		return self:Abysall(opts)
	else
		return self:CrystalMoon(opts)
	end
end

function Notification.SetCrystalTheme(self, name)
	if CrystalInstance then
		return CrystalInstance:SetTheme(name)
	end
	return false
end

function Notification.Dismiss(self)
	if CrystalInstance then
		CrystalInstance:DismissAll()
	end
end

function Notification.Destroy(self)
	if CrystalInstance then
		CrystalInstance:Destroy()
		CrystalInstance = nil
	end
	if DoorsState then
		DoorsState.GUI:Destroy()
		DoorsState = nil
	end
	if AbysallState then
		AbysallState.Container:Destroy()
		AbysallState = nil
	end
	local stx = self.CoreGui:FindFirstChild("STX_Nofitication")
	if stx then stx:Destroy() end
end

return Notification
