--// UI Template

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ══════════════════════════════════════════════════════════════
--  THEMES
-- ══════════════════════════════════════════════════════════════
local themes = {
	["Orange Sunshine"] = {
		bgDark      = Color3.fromRGB(45, 34, 26),
		bgMid       = Color3.fromRGB(62, 48, 36),
		bgLight     = Color3.fromRGB(78, 62, 48),
		accent      = Color3.fromRGB(245, 171, 74),
		accentDark  = Color3.fromRGB(210, 140, 50),
		text        = Color3.fromRGB(245, 240, 235),
		textDim     = Color3.fromRGB(195, 175, 155),
		hover       = Color3.fromRGB(85, 68, 52),
		tabActive   = Color3.fromRGB(245, 171, 74),
		tabInactive = Color3.fromRGB(62, 48, 36),
		titleText   = Color3.fromRGB(245, 235, 220),
		subtitleText= Color3.fromRGB(210, 190, 170),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Ocean Blue"] = {
		bgDark      = Color3.fromRGB(18, 32, 52),
		bgMid       = Color3.fromRGB(26, 47, 75),
		bgLight     = Color3.fromRGB(35, 62, 98),
		accent      = Color3.fromRGB(66, 165, 245),
		accentDark  = Color3.fromRGB(40, 130, 210),
		text        = Color3.fromRGB(225, 240, 255),
		textDim     = Color3.fromRGB(140, 175, 210),
		hover       = Color3.fromRGB(40, 70, 110),
		tabActive   = Color3.fromRGB(66, 165, 245),
		tabInactive = Color3.fromRGB(26, 47, 75),
		titleText   = Color3.fromRGB(200, 230, 255),
		subtitleText= Color3.fromRGB(150, 190, 230),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Midnight Navy"] = {
		bgDark      = Color3.fromRGB(15, 18, 30),
		bgMid       = Color3.fromRGB(22, 27, 45),
		bgLight     = Color3.fromRGB(30, 37, 60),
		accent      = Color3.fromRGB(100, 130, 200),
		accentDark  = Color3.fromRGB(70, 95, 160),
		text        = Color3.fromRGB(210, 220, 240),
		textDim     = Color3.fromRGB(120, 135, 165),
		hover       = Color3.fromRGB(35, 42, 68),
		tabActive   = Color3.fromRGB(100, 130, 200),
		tabInactive = Color3.fromRGB(22, 27, 45),
		titleText   = Color3.fromRGB(200, 215, 245),
		subtitleText= Color3.fromRGB(140, 160, 200),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Lavender Purple"] = {
		bgDark      = Color3.fromRGB(32, 26, 48),
		bgMid       = Color3.fromRGB(45, 36, 65),
		bgLight     = Color3.fromRGB(58, 48, 82),
		accent      = Color3.fromRGB(180, 140, 220),
		accentDark  = Color3.fromRGB(145, 105, 185),
		text        = Color3.fromRGB(235, 225, 245),
		textDim     = Color3.fromRGB(165, 145, 190),
		hover       = Color3.fromRGB(62, 50, 88),
		tabActive   = Color3.fromRGB(180, 140, 220),
		tabInactive = Color3.fromRGB(45, 36, 65),
		titleText   = Color3.fromRGB(230, 220, 245),
		subtitleText= Color3.fromRGB(180, 160, 210),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Cherry Red"] = {
		bgDark      = Color3.fromRGB(48, 20, 22),
		bgMid       = Color3.fromRGB(68, 28, 30),
		bgLight     = Color3.fromRGB(88, 38, 40),
		accent      = Color3.fromRGB(230, 60, 70),
		accentDark  = Color3.fromRGB(190, 40, 50),
		text        = Color3.fromRGB(245, 225, 225),
		textDim     = Color3.fromRGB(190, 130, 135),
		hover       = Color3.fromRGB(95, 42, 45),
		tabActive   = Color3.fromRGB(230, 60, 70),
		tabInactive = Color3.fromRGB(68, 28, 30),
		titleText   = Color3.fromRGB(255, 230, 230),
		subtitleText= Color3.fromRGB(210, 150, 155),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(255, 100, 100),
	},
	["Golden Amber"] = {
		bgDark      = Color3.fromRGB(42, 32, 18),
		bgMid       = Color3.fromRGB(58, 44, 25),
		bgLight     = Color3.fromRGB(75, 58, 32),
		accent      = Color3.fromRGB(245, 190, 60),
		accentDark  = Color3.fromRGB(200, 155, 40),
		text        = Color3.fromRGB(245, 235, 215),
		textDim     = Color3.fromRGB(195, 175, 140),
		hover       = Color3.fromRGB(82, 62, 35),
		tabActive   = Color3.fromRGB(245, 190, 60),
		tabInactive = Color3.fromRGB(58, 44, 25),
		titleText   = Color3.fromRGB(255, 240, 210),
		subtitleText= Color3.fromRGB(210, 190, 150),
		orange      = Color3.fromRGB(255, 180, 50),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Rose Pink"] = {
		bgDark      = Color3.fromRGB(45, 25, 32),
		bgMid       = Color3.fromRGB(62, 34, 44),
		bgLight     = Color3.fromRGB(80, 44, 56),
		accent      = Color3.fromRGB(240, 140, 170),
		accentDark  = Color3.fromRGB(200, 110, 140),
		text        = Color3.fromRGB(245, 230, 235),
		textDim     = Color3.fromRGB(190, 150, 165),
		hover       = Color3.fromRGB(88, 50, 64),
		tabActive   = Color3.fromRGB(240, 140, 170),
		tabInactive = Color3.fromRGB(62, 34, 44),
		titleText   = Color3.fromRGB(255, 235, 240),
		subtitleText= Color3.fromRGB(215, 170, 185),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Arctic White"] = {
		bgDark      = Color3.fromRGB(38, 40, 45),
		bgMid       = Color3.fromRGB(52, 55, 62),
		bgLight     = Color3.fromRGB(68, 72, 80),
		accent      = Color3.fromRGB(170, 210, 240),
		accentDark  = Color3.fromRGB(130, 175, 210),
		text        = Color3.fromRGB(240, 242, 248),
		textDim     = Color3.fromRGB(160, 170, 185),
		hover       = Color3.fromRGB(75, 80, 90),
		tabActive   = Color3.fromRGB(170, 210, 240),
		tabInactive = Color3.fromRGB(52, 55, 62),
		titleText   = Color3.fromRGB(245, 248, 255),
		subtitleText= Color3.fromRGB(190, 200, 215),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Forest Green"] = {
		bgDark      = Color3.fromRGB(20, 32, 22),
		bgMid       = Color3.fromRGB(28, 45, 30),
		bgLight     = Color3.fromRGB(38, 58, 40),
		accent      = Color3.fromRGB(76, 175, 80),
		accentDark  = Color3.fromRGB(56, 142, 60),
		text        = Color3.fromRGB(225, 240, 225),
		textDim     = Color3.fromRGB(140, 175, 145),
		hover       = Color3.fromRGB(48, 68, 50),
		tabActive   = Color3.fromRGB(76, 175, 80),
		tabInactive = Color3.fromRGB(28, 45, 30),
		titleText   = Color3.fromRGB(210, 240, 215),
		subtitleText= Color3.fromRGB(160, 200, 165),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Cyber Cyan"] = {
		bgDark      = Color3.fromRGB(15, 30, 35),
		bgMid       = Color3.fromRGB(22, 42, 50),
		bgLight     = Color3.fromRGB(30, 55, 65),
		accent      = Color3.fromRGB(0, 230, 230),
		accentDark  = Color3.fromRGB(0, 190, 190),
		text        = Color3.fromRGB(220, 245, 245),
		textDim     = Color3.fromRGB(120, 180, 185),
		hover       = Color3.fromRGB(38, 65, 75),
		tabActive   = Color3.fromRGB(0, 230, 230),
		tabInactive = Color3.fromRGB(22, 42, 50),
		titleText   = Color3.fromRGB(200, 255, 255),
		subtitleText= Color3.fromRGB(140, 200, 205),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
	["Slate Gray"] = {
		bgDark      = Color3.fromRGB(28, 30, 36),
		bgMid       = Color3.fromRGB(40, 43, 52),
		bgLight     = Color3.fromRGB(52, 56, 68),
		accent      = Color3.fromRGB(140, 160, 200),
		accentDark  = Color3.fromRGB(110, 130, 170),
		text        = Color3.fromRGB(230, 235, 245),
		textDim     = Color3.fromRGB(150, 160, 180),
		hover       = Color3.fromRGB(60, 65, 78),
		tabActive   = Color3.fromRGB(140, 160, 200),
		tabInactive = Color3.fromRGB(40, 43, 52),
		titleText   = Color3.fromRGB(235, 240, 250),
		subtitleText= Color3.fromRGB(170, 180, 205),
		orange      = Color3.fromRGB(255, 167, 38),
		white       = Color3.fromRGB(255, 255, 255),
		red         = Color3.fromRGB(229, 115, 115),
	},
}

local themeNames = { "Orange Sunshine", "Ocean Blue", "Midnight Navy", "Lavender Purple", "Cherry Red", "Golden Amber", "Rose Pink", "Arctic White", "Forest Green", "Cyber Cyan", "Slate Gray" }
local currentThemeName = "Orange Sunshine"
local C = themes[currentThemeName]

-- ══════════════════════════════════════════════════════════════
--  THEME TRACKING
-- ══════════════════════════════════════════════════════════════
local themeElements = {}

local function registerTheme(obj, prop, key)
	if not themeElements[obj] then
		themeElements[obj] = {}
	end
	table.insert(themeElements[obj], { prop = prop, key = key })
end

local function applyTheme(name)
	local t = themes[name]
	if not t then return end
	currentThemeName = name
	C = t
	for obj, entries in pairs(themeElements) do
		if obj and obj.Parent then
			for _, entry in ipairs(entries) do
				obj[entry.prop] = t[entry.key]
			end
		else
			themeElements[obj] = nil
		end
	end
end

-- ══════════════════════════════════════════════════════════════
--  HELPER
-- ══════════════════════════════════════════════════════════════
local function new(class, props, children)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		if k ~= "Parent" then
			inst[k] = v
		end
	end
	if children then
		for _, ch in ipairs(children) do
			ch.Parent = inst
		end
	end
	if props.Parent then inst.Parent = props.Parent end
	return inst
end

local function tween(obj, info, goals)
	return TweenService:Create(obj, info or TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goals):Play()
end

local function addCorner(parent, radius)
	return new("UICorner", { CornerRadius = UDim.new(0, radius or 8), Parent = parent })
end

local function addStroke(parent, color, thickness)
	return new("UIStroke", { Color = color or C.accent, Thickness = thickness or 1.5, Parent = parent })
end

local function addPadding(parent, t, b, l, r)
	return new("UIPadding", {
		PaddingTop    = UDim.new(0, t or 6),
		PaddingBottom = UDim.new(0, b or 6),
		PaddingLeft   = UDim.new(0, l or 8),
		PaddingRight  = UDim.new(0, r or 8),
		Parent        = parent,
	})
end

-- ══════════════════════════════════════════════════════════════
--  SCREEN GUI
-- ══════════════════════════════════════════════════════════════
local screenGui = new("ScreenGui", {
	Name = "UITemplate",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	Parent = playerGui,
})

-- ══════════════════════════════════════════════════════════════
--  MAIN FRAME
-- ══════════════════════════════════════════════════════════════
local mainFrame = new("Frame", {
	Name = "Main",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 520, 0, 360),
	BackgroundColor3 = C.bgDark,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = screenGui,
})
addCorner(mainFrame, 10)
local mainStroke = addStroke(mainFrame, C.accent, 2)
registerTheme(mainFrame, "BackgroundColor3", "bgDark")
registerTheme(mainStroke, "Color", "accent")

local shadow = new("ImageLabel", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 4),
	Size = UDim2.new(1, 30, 1, 30),
	BackgroundTransparency = 1,
	Image = "rbxassetid://5554236805",
	ImageColor3 = Color3.fromRGB(0, 0, 0),
	ImageTransparency = 0.6,
	ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(23, 23, 277, 277),
	Parent = mainFrame,
})
mainFrame.ZIndex = shadow.ZIndex + 1

-- ══════════════════════════════════════════════════════════════
--  TITLE BAR
-- ══════════════════════════════════════════════════════════════
local titleBar = new("TextButton", {
	Name = "TitleBar",
	Size = UDim2.new(1, 0, 0, 42),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	Text = "",
	ZIndex = 2,
	Parent = mainFrame,
})
registerTheme(titleBar, "BackgroundColor3", "bgMid")

new("Frame", {
	Size = UDim2.new(1, 0, 0, 10),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = mainFrame,
})
registerTheme(mainFrame, "BackgroundColor3", "bgDark")

new("Frame", {
	Size = UDim2.new(1, 0, 0, 12),
	Position = UDim2.new(0, 0, 1, -12),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = mainFrame,
})

new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, -3),
	Size = UDim2.new(0.7, 0, 0, 18),
	BackgroundTransparency = 1,
	Text = "Test",
	TextColor3 = C.titleText,
	Font = Enum.Font.GothamMedium,
	TextSize = 15,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 3,
	Parent = titleBar,
})

new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 11),
	Size = UDim2.new(0.8, 0, 0, 12),
	BackgroundTransparency = 1,
	Text = "Test",
	TextColor3 = C.subtitleText,
	Font = Enum.Font.SourceSans,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 3,
	Parent = titleBar,
})

-- ── MINIMIZE BUTTON ──
local minimizeBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -12, 0.5, 0),
	Size = UDim2.new(0, 26, 0, 26),
	BackgroundColor3 = C.hover,
	BorderSizePixel = 0,
	Text = "—",
	TextColor3 = C.text,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	ZIndex = 4,
	Parent = titleBar,
})
addCorner(minimizeBtn, 6)
registerTheme(minimizeBtn, "BackgroundColor3", "hover")
registerTheme(minimizeBtn, "TextColor3", "text")

minimizeBtn.MouseEnter:Connect(function()
	tween(minimizeBtn, nil, { BackgroundColor3 = C.accent, TextColor3 = C.bgDark })
end)
minimizeBtn.MouseLeave:Connect(function()
	tween(minimizeBtn, nil, { BackgroundColor3 = C.hover, TextColor3 = C.text })
end)

-- ── SETTINGS BUTTON ──
local settingsBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -44, 0.5, 0),
	Size = UDim2.new(0, 26, 0, 26),
	BackgroundColor3 = C.hover,
	BorderSizePixel = 0,
	Text = "⚙",
	TextColor3 = C.text,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	ZIndex = 4,
	Parent = titleBar,
})
addCorner(settingsBtn, 6)
registerTheme(settingsBtn, "BackgroundColor3", "hover")
registerTheme(settingsBtn, "TextColor3", "text")

settingsBtn.MouseEnter:Connect(function()
	tween(settingsBtn, nil, { BackgroundColor3 = C.accent, TextColor3 = C.bgDark })
end)
settingsBtn.MouseLeave:Connect(function()
	tween(settingsBtn, nil, { BackgroundColor3 = C.hover, TextColor3 = C.text })
end)

-- ══════════════════════════════════════════════════════════════
--  CONTENT AREA
-- ══════════════════════════════════════════════════════════════
local contentFrame = new("Frame", {
	Name = "Content",
	Position = UDim2.new(0, 0, 0, 42),
	Size = UDim2.new(1, 0, 1, -42),
	BackgroundTransparency = 1,
	ZIndex = 2,
	Parent = mainFrame,
})

-- ══════════════════════════════════════════════════════════════
--  TAB BAR
-- ══════════════════════════════════════════════════════════════
local tabBar = new("Frame", {
	Name = "TabBar",
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = contentFrame,
})
registerTheme(tabBar, "BackgroundColor3", "bgMid")

local tabNames = { "Test", "Test", "Test" }
local tabButtons = {}
local tabPages = {}
local activeTab = 1
local settingsMode = false

local pageContainer = new("Frame", {
	Name = "Pages",
	Position = UDim2.new(0, 0, 0, 36),
	Size = UDim2.new(1, 0, 1, -36),
	BackgroundColor3 = C.bgDark,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = contentFrame,
})
registerTheme(pageContainer, "BackgroundColor3", "bgDark")

for i, name in ipairs(tabNames) do
	local tabBtn = new("TextButton", {
		Name = "Tab_" .. i,
		Position = UDim2.new((i - 1) / #tabNames, 0, 0, 0),
		Size = UDim2.new(1 / #tabNames, 0, 1, 0),
		BackgroundColor3 = i == 1 and C.tabActive or C.tabInactive,
		BorderSizePixel = 0,
		Text = name,
		TextColor3 = i == 1 and C.bgDark or C.textDim,
		Font = Enum.Font.SourceSans,
		TextSize = 14,
		ZIndex = 3,
		Parent = tabBar,
	})
	tabButtons[i] = tabBtn
	registerTheme(tabBtn, "BackgroundColor3", i == 1 and "tabActive" or "tabInactive")
	registerTheme(tabBtn, "TextColor3", i == 1 and "bgDark" or "textDim")

	local page = new("ScrollingFrame", {
		Name = "Page_" .. i,
		Size = UDim2.new(1, -16, 1, -8),
		Position = UDim2.new(0, 8, 0, 4),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = C.accent,
		ZIndex = 3,
		Parent = pageContainer,
	})
	addPadding(page, 4, 4, 4, 4)
	registerTheme(page, "ScrollBarImageColor3", "accent")

	local list = new("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
		Parent = page,
	})
	list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
	end)

	tabPages[i] = page
end

-- ══════════════════════════════════════════════════════════════
--  SETTINGS PAGE
-- ══════════════════════════════════════════════════════════════
local settingsPage = new("ScrollingFrame", {
	Name = "SettingsPage",
	Size = UDim2.new(1, -16, 1, -8),
	Position = UDim2.new(0, 8, 0, 4),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Visible = false,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.accent,
	ZIndex = 10,
	Parent = pageContainer,
})
addPadding(settingsPage, 4, 4, 4, 4)
registerTheme(settingsPage, "ScrollBarImageColor3", "accent")

local settingsList = new("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 8),
	Parent = settingsPage,
})
settingsList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	settingsPage.CanvasSize = UDim2.new(0, 0, 0, settingsList.AbsoluteContentSize.Y + 12)
end)

-- ══════════════════════════════════════════════════════════════
--  TAB / SETTINGS NAVIGATION
-- ══════════════════════════════════════════════════════════════
local function deactivateAllTabs()
	for i, btn in ipairs(tabButtons) do
		btn.BackgroundColor3 = C.tabInactive
		btn.TextColor3 = C.textDim
		registerTheme(btn, "BackgroundColor3", "tabInactive")
		registerTheme(btn, "TextColor3", "textDim")
	end
end

local function activateTab(idx)
	deactivateAllTabs()
	settingsMode = false
	settingsBtn.TextColor3 = C.text
	tabButtons[idx].BackgroundColor3 = C.tabActive
	tabButtons[idx].TextColor3 = C.bgDark
	registerTheme(tabButtons[idx], "BackgroundColor3", "tabActive")
	registerTheme(tabButtons[idx], "TextColor3", "bgDark")
	settingsPage.Visible = false
	for i, page in ipairs(tabPages) do
		page.Visible = (i == idx)
	end
	activeTab = idx
end

local function showSettings()
	settingsMode = true
	deactivateAllTabs()
	settingsBtn.TextColor3 = C.accent
	for _, page in ipairs(tabPages) do
		page.Visible = false
	end
	settingsPage.Visible = true
end

for i = 1, #tabNames do
	tabButtons[i].MouseButton1Click:Connect(function() activateTab(i) end)
end

settingsBtn.MouseButton1Click:Connect(function()
	if settingsMode then
		activateTab(activeTab)
	else
		showSettings()
	end
end)

activateTab(1)

-- ══════════════════════════════════════════════════════════════
--  TOGGLE BUTTON HELPER
-- ══════════════════════════════════════════════════════════════
local function makeToggle(parent, text, default, callback, key)
	local toggled = default or false

	local frame = new("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = C.bgMid,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = parent,
	})
	addCorner(frame, 6)
	registerTheme(frame, "BackgroundColor3", "bgMid")

	new("TextLabel", {
		Position = UDim2.new(0, 12, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.new(0.65, 0, 0, 20),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = C.text,
		Font = Enum.Font.SourceSans,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
		Parent = frame,
	})

	local track = new("Frame", {
		Position = UDim2.new(1, -46, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.new(0, 36, 0, 20),
		BackgroundColor3 = C.bgLight,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = frame,
	})
	addCorner(track, 10)

	local circle = new("Frame", {
		Position = UDim2.new(0, 10, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.new(0, 16, 0, 16),
		BackgroundColor3 = C.white,
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = track,
	})
	addCorner(circle, 8)

	local function updateVisual()
		track.BackgroundColor3 = toggled and C.tabActive or C.bgLight
		circle.BackgroundColor3 = C.white
		tween(circle, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = toggled and UDim2.new(1, -10, 0.5, 0) or UDim2.new(0, 10, 0.5, 0),
		})
	end

	updateVisual()

	local btn = new("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 7,
		Parent = frame,
	})

	btn.MouseButton1Click:Connect(function()
		toggled = not toggled
		updateVisual()
		if callback then callback(toggled) end
	end)

	return {
		frame = frame,
		get = function() return toggled end,
		set = function(v) toggled = v; updateVisual() end,
		toggle = function()
			toggled = not toggled
			updateVisual()
			if callback then callback(toggled) end
		end,
	}
end

-- ══════════════════════════════════════════════════════════════
--  SLIDER HELPER
-- ══════════════════════════════════════════════════════════════
local function makeSlider(parent, text, min, max, default, suffix, key)
	local value = default or min
	local suf = suffix or "s"

	local frame = new("Frame", {
		Size = UDim2.new(1, 0, 0, 52),
		BackgroundColor3 = C.bgMid,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = parent,
	})
	addCorner(frame, 6)
	registerTheme(frame, "BackgroundColor3", "bgMid")

	new("TextLabel", {
		Position = UDim2.new(0, 12, 0, 8),
		Size = UDim2.new(0.6, 0, 0, 18),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = C.text,
		Font = Enum.Font.SourceSans,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
		Parent = frame,
	})

	local valueLabel = new("TextLabel", {
		Position = UDim2.new(1, -12, 0, 8),
		AnchorPoint = Vector2.new(1, 0),
		Size = UDim2.new(0, 40, 0, 18),
		BackgroundTransparency = 1,
		Text = tostring(value) .. suf,
		TextColor3 = C.accent,
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 5,
		Parent = frame,
	})
	registerTheme(valueLabel, "TextColor3", "accent")

	local barBg = new("Frame", {
		Position = UDim2.new(0, 12, 0, 34),
		Size = UDim2.new(1, -24, 0, 8),
		BackgroundColor3 = C.bgLight,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = frame,
	})
	addCorner(barBg, 4)
	registerTheme(barBg, "BackgroundColor3", "bgLight")

	local fill = new("Frame", {
		Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
		BackgroundColor3 = C.tabActive,
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = barBg,
	})
	addCorner(fill, 4)
	registerTheme(fill, "BackgroundColor3", "tabActive")

	local handle = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 14),
		BackgroundColor3 = C.white,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = barBg,
	})
	addCorner(handle, 7)

	local dragging = false

	local hitbox = new("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 8,
		Parent = barBg,
	})

	local function updateSlider(inputX)
		local absPos = barBg.AbsolutePosition.X
		local absSize = barBg.AbsoluteSize.X
		local pct = math.clamp((inputX - absPos) / absSize, 0, 1)
		value = math.floor((min + pct * (max - min)) * 10 + 0.5) / 10
		fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
		handle.Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0)
		valueLabel.Text = tostring(value) .. suf
	end

	hitbox.MouseButton1Down:Connect(function()
		dragging = true
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateSlider(input.Position.X)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	return {
		frame = frame,
		get = function() return value end,
		set = function(v)
			value = math.clamp(v, min, max)
			fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
			handle.Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0)
			valueLabel.Text = tostring(value) .. suf
		end,
	}
end

-- ══════════════════════════════════════════════════════════════
--  ACTION BUTTON HELPER
-- ══════════════════════════════════════════════════════════════
local function makeButton(parent, text, color, callback)
	local frame = new("TextButton", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = color or C.accent,
		BorderSizePixel = 0,
		Text = "",
		ZIndex = 4,
		Parent = parent,
	})
	addCorner(frame, 6)

	new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = C.bgDark,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		ZIndex = 5,
		Parent = frame,
	})

	frame.MouseEnter:Connect(function()
		tween(frame, nil, { BackgroundColor3 = Color3.new(
			math.clamp(color.R * 0.8, 0, 1),
			math.clamp(color.G * 0.8, 0, 1),
			math.clamp(color.B * 0.8, 0, 1)
		) })
	end)
	frame.MouseLeave:Connect(function()
		tween(frame, nil, { BackgroundColor3 = color })
	end)

	frame.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)

	return frame
end

-- ══════════════════════════════════════════════════════════════
--  TAB 1 CONTENT
-- ══════════════════════════════════════════════════════════════
makeToggle(tabPages[1], "Toggle Example", false)
makeSlider(tabPages[1], "Slider Example", 0, 100, 50)
makeButton(tabPages[1], "Button Example", C.accent, function() print("Button pressed!") end)

-- ══════════════════════════════════════════════════════════════
--  TAB 2 CONTENT
-- ══════════════════════════════════════════════════════════════
makeToggle(tabPages[2], "Toggle Example", true)
makeSlider(tabPages[2], "Slider Example", 1, 50, 25)
makeButton(tabPages[2], "Button Example", C.accentDark, function() print("Button pressed!") end)

-- ══════════════════════════════════════════════════════════════
--  TAB 3 CONTENT
-- ══════════════════════════════════════════════════════════════
makeToggle(tabPages[3], "Toggle Example", false)
makeSlider(tabPages[3], "Slider Example", 10, 1000, 500, " studs/s")
makeButton(tabPages[3], "Button Example", C.red, function() print("Button pressed!") end)

-- ══════════════════════════════════════════════════════════════
--  SETTINGS PAGE CONTENT
-- ══════════════════════════════════════════════════════════════
new("TextLabel", {
	Size = UDim2.new(1, 0, 0, 28),
	BackgroundTransparency = 1,
	Text = "⚙  Settings",
	TextColor3 = C.accent,
	Font = Enum.Font.GothamMedium,
	TextSize = 16,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 11,
	Parent = settingsPage,
})

local kbFrame = new("Frame", {
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	ZIndex = 11,
	Parent = settingsPage,
})
addCorner(kbFrame, 6)
addPadding(kbFrame, 0, 0, 10, 10)
registerTheme(kbFrame, "BackgroundColor3", "bgMid")

new("TextLabel", {
	Size = UDim2.new(0.6, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "Toggle UI Keybind",
	TextColor3 = C.text,
	Font = Enum.Font.SourceSans,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 12,
	Parent = kbFrame,
})

local currentToggleKey = Enum.KeyCode.K
local rebinding = false

local kbLabel = new("TextButton", {
	Size = UDim2.new(0, 40, 0, 26),
	Position = UDim2.new(1, -46, 0.5, 0),
	AnchorPoint = Vector2.new(0, 0.5),
	BackgroundColor3 = C.bgLight,
	BorderSizePixel = 0,
	Text = "K",
	TextColor3 = C.accent,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	ZIndex = 12,
	Parent = kbFrame,
})
addCorner(kbLabel, 4)
addStroke(kbLabel, C.accent, 1)
registerTheme(kbLabel, "BackgroundColor3", "bgLight")
registerTheme(kbLabel, "TextColor3", "accent")

kbLabel.MouseButton1Click:Connect(function()
	rebinding = true
	kbLabel.Text = "..."
end)

new("TextLabel", {
	Size = UDim2.new(1, 0, 0, 24),
	BackgroundTransparency = 1,
	Text = "UI Theme",
	TextColor3 = C.text,
	Font = Enum.Font.GothamMedium,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 11,
	Parent = settingsPage,
})

local dropdownOpen = false

local dropdownFrame = new("Frame", {
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	ZIndex = 11,
	Parent = settingsPage,
})
addCorner(dropdownFrame, 6)
registerTheme(dropdownFrame, "BackgroundColor3", "bgMid")

local dropdownBtn = new("TextButton", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = C.bgLight,
	BorderSizePixel = 0,
	Text = "",
	ZIndex = 12,
	Parent = dropdownFrame,
})
addCorner(dropdownBtn, 6)
registerTheme(dropdownBtn, "BackgroundColor3", "bgLight")

local dropdownLabel = new("TextLabel", {
	Position = UDim2.new(0, 10, 0.5, 0),
	AnchorPoint = Vector2.new(0, 0.5),
	Size = UDim2.new(0.85, 0, 0, 20),
	BackgroundTransparency = 1,
	Text = currentThemeName,
	TextColor3 = C.text,
	Font = Enum.Font.SourceSans,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 13,
	Parent = dropdownBtn,
})
registerTheme(dropdownLabel, "TextColor3", "text")

local dropdownArrow = new("TextLabel", {
	Position = UDim2.new(1, -12, 0.5, 0),
	AnchorPoint = Vector2.new(1, 0.5),
	Size = UDim2.new(0, 20, 0, 20),
	BackgroundTransparency = 1,
	Text = "▼",
	TextColor3 = C.textDim,
	Font = Enum.Font.GothamMedium,
	TextSize = 10,
	ZIndex = 13,
	Parent = dropdownBtn,
})
registerTheme(dropdownArrow, "TextColor3", "textDim")

local dropdownOptions = new("ScrollingFrame", {
	Size = UDim2.new(0, 0, 0, math.min(#themeNames * 32 + 16, 300)),
	BackgroundColor3 = C.bgMid,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 200,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.accent,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	CanvasSize = UDim2.new(0, 0, 0, #themeNames * 32 + 16),
	Parent = screenGui,
})
addCorner(dropdownOptions, 6)
addStroke(dropdownOptions, C.accent, 1)
registerTheme(dropdownOptions, "BackgroundColor3", "bgMid")

new("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 4),
	Parent = dropdownOptions,
})
addPadding(dropdownOptions, 4, 4, 4, 4)

local function buildDropdownOptions()
	for _, child in ipairs(dropdownOptions:GetChildren()) do
		if child:IsA("TextButton") then child:Destroy() end
	end

	for i, name in ipairs(themeNames) do
		local isSelected = name == currentThemeName
		local optBtn = new("TextButton", {
			Name = "Option_" .. i,
			Size = UDim2.new(1, -8, 0, 28),
			BackgroundColor3 = isSelected and C.tabActive or C.bgLight,
			BorderSizePixel = 0,
			Text = "",
			ZIndex = 201,
			Parent = dropdownOptions,
		})
		addCorner(optBtn, 4)

		local swatch = new("Frame", {
			Position = UDim2.new(0, 8, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Size = UDim2.new(0, 16, 0, 16),
			BackgroundColor3 = themes[name].accent,
			BorderSizePixel = 0,
			ZIndex = 202,
			Parent = optBtn,
		})
		addCorner(swatch, 4)

		new("TextLabel", {
			Position = UDim2.new(0, 32, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Size = UDim2.new(0.8, 0, 0, 20),
			BackgroundTransparency = 1,
			Text = name,
			TextColor3 = isSelected and C.bgDark or C.text,
			Font = Enum.Font.SourceSans,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 202,
			Parent = optBtn,
		})

		optBtn.MouseEnter:Connect(function()
			if name ~= currentThemeName then
				tween(optBtn, nil, { BackgroundColor3 = C.hover })
			end
		end)
		optBtn.MouseLeave:Connect(function()
			if name ~= currentThemeName then
				tween(optBtn, nil, { BackgroundColor3 = C.bgLight })
			end
		end)

		optBtn.MouseButton1Click:Connect(function()
			currentThemeName = name
			C = themes[name]
			applyTheme(name)
			dropdownLabel.Text = name
			dropdownOpen = false
			dropdownOptions.Visible = false
			dropdownArrow.Text = "▼"
			if settingsMode then
				showSettings()
			else
				activateTab(activeTab)
			end
			buildDropdownOptions()
		end)
	end
end

buildDropdownOptions()

dropdownBtn.MouseButton1Click:Connect(function()
	dropdownOpen = not dropdownOpen
	if dropdownOpen then
		local absPos = dropdownBtn.AbsolutePosition
		local absSize = dropdownBtn.AbsoluteSize
		dropdownOptions.Position = UDim2.new(0, absPos.X, 0, absPos.Y + absSize.Y + 4)
		dropdownOptions.Size = UDim2.new(0, absSize.X, 0, math.min(#themeNames * 32 + 16, 300))
		dropdownOptions.CanvasSize = UDim2.new(0, 0, 0, #themeNames * 32 + 16)
	end
	dropdownOptions.Visible = dropdownOpen
	dropdownArrow.Text = dropdownOpen and "▲" or "▼"
end)

new("TextLabel", {
	Size = UDim2.new(1, 0, 0, 24),
	BackgroundTransparency = 1,
	Text = "UI Template v1.0",
	TextColor3 = C.textDim,
	Font = Enum.Font.SourceSans,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 11,
	Parent = settingsPage,
})

local destroyBtn = new("TextButton", {
	Size = UDim2.new(1, 0, 0, 38),
	BackgroundColor3 = C.red,
	BorderSizePixel = 0,
	Text = "✕  Destroy UI",
	TextColor3 = C.white,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	ZIndex = 11,
	Parent = settingsPage,
})
addCorner(destroyBtn, 6)

destroyBtn.MouseEnter:Connect(function()
	tween(destroyBtn, nil, { BackgroundColor3 = Color3.fromRGB(200, 80, 80) })
end)
destroyBtn.MouseLeave:Connect(function()
	tween(destroyBtn, nil, { BackgroundColor3 = C.red })
end)

destroyBtn.MouseButton1Click:Connect(function()
	tween(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 1,
	})
	task.delay(0.35, function()
		screenGui:Destroy()
	end)
end)

-- ══════════════════════════════════════════════════════════════
--  HIDE / TOGGLE  (K key)
-- ══════════════════════════════════════════════════════════════
local hidden = false

local function toggleUI()
	hidden = not hidden
	mainFrame.Visible = not hidden
end

minimizeBtn.MouseButton1Click:Connect(toggleUI)

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if rebinding then
		if input.UserInputType == Enum.UserInputType.Keyboard then
			currentToggleKey = input.KeyCode
			kbLabel.Text = input.KeyCode.Name
			rebinding = false
		end
		return
	end
	if input.KeyCode == currentToggleKey then
		toggleUI()
	end
end)

-- ══════════════════════════════════════════════════════════════
--  DRAGGABLE
-- ══════════════════════════════════════════════════════════════
do
	local dragging, dragStart, startPos

	titleBar.MouseButton1Down:Connect(function()
		dragging = true
		dragStart = UserInputService:GetMouseLocation()
		startPos = mainFrame.Position
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local current = UserInputService:GetMouseLocation()
			local delta = current - dragStart
			mainFrame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

-- ══════════════════════════════════════════════════════════════
--  ENTRANCE ANIMATION
-- ══════════════════════════════════════════════════════════════
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.BackgroundTransparency = 1
task.delay(0.1, function()
	tween(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 520, 0, 360),
		BackgroundTransparency = 0,
	})
end)