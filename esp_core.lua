-- ============================================================
-- LUNAR | ESP CORE
-- Renderizado em Drawing API (2D) + Highlight (chams).
-- R6 e R15, mobile-safe, cleanup garantido.
-- ============================================================

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace  = workspace

local LP     = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local ESP = {}
ESP.Enabled = false
ESP.Cfg = {
	Box        = false,
	Corner     = false,
	Skeleton   = false,
	Health     = false,
	Name       = false,
	Distance   = false,
	Tracer     = false,
	Chams      = false,
	TeamCheck  = true,
	MaxDist    = 700,
	Color      = Color3.fromRGB(193, 0, 255),
	Thickness  = 1,
	TextSize   = 13,
	TextOutline= true,
	Refresh    = 1,     -- 1 = todo frame, 2 = metade dos frames (mobile fraco)
}

-- ------------------------------------------------------------
-- Drawing API (fallback silencioso)
-- ------------------------------------------------------------
local HAS_DRAWING = pcall(function()
	local d = Drawing.new("Line")
	d:Remove()
end)

local function newDrawing(class)
	if not HAS_DRAWING then return nil end
	local ok, d = pcall(function() return Drawing.new(class) end)
	if not ok then return nil end
	return d
end

-- ------------------------------------------------------------
-- Esqueleto
-- ------------------------------------------------------------
local BONES_R15 = {
	{"Head", "UpperTorso"},
	{"UpperTorso", "LowerTorso"},
	{"UpperTorso", "LeftUpperArm"},
	{"LeftUpperArm", "LeftLowerArm"},
	{"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"},
	{"RightUpperArm", "RightLowerArm"},
	{"RightLowerArm", "RightHand"},
	{"LowerTorso", "LeftUpperLeg"},
	{"LeftUpperLeg", "LeftLowerLeg"},
	{"LeftLowerLeg", "LeftFoot"},
	{"LowerTorso", "RightUpperLeg"},
	{"RightUpperLeg", "RightLowerLeg"},
	{"RightLowerLeg", "RightFoot"},
}

local BONES_R6 = {
	{"Head", "Torso"},
	{"Torso", "Left Arm"},
	{"Torso", "Right Arm"},
	{"Torso", "Left Leg"},
	{"Torso", "Right Leg"},
}

local function bonesFor(char)
	if char:FindFirstChild("UpperTorso") then
		return BONES_R15
	end
	if char:FindFirstChild("Torso") then
		return BONES_R6
	end
	return nil
end

-- ------------------------------------------------------------
-- Utilidades
-- ------------------------------------------------------------
local function worldToScreen(pos)
	local sp, onScreen = Camera:WorldToViewportPoint(pos)
	return Vector2.new(sp.X, sp.Y), onScreen and sp.Z > 0, sp.Z
end

local function bodyAABB(char)
	local minV, maxV
	for _, part in ipairs(char:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			local half = part.Size / 2
			for _, sx in ipairs({-1, 1}) do
				for _, sy in ipairs({-1, 1}) do
					for _, sz in ipairs({-1, 1}) do
						local w = part.CFrame * (half * Vector3.new(sx, sy, sz))
						if not minV then
							minV, maxV = w, w
						else
							minV = Vector3.new(math.min(minV.X, w.X), math.min(minV.Y, w.Y), math.min(minV.Z, w.Z))
							maxV = Vector3.new(math.max(maxV.X, w.X), math.max(maxV.Y, w.Y), math.max(maxV.Z, w.Z))
						end
					end
				end
			end
		end
	end
	return minV, maxV
end

local function getPool()
	ESP._pool = ESP._pool or {}
	return ESP._pool
end

local function destroyEntry(entry)
	if not entry then return end
	if entry.box then pcall(function() entry.box:Remove() end) end
	if entry.tracer then pcall(function() entry.tracer:Remove() end) end
	if entry.name then pcall(function() entry.name:Remove() end) end
	if entry.dist then pcall(function() entry.dist:Remove() end) end
	if entry.healthBg then pcall(function() entry.healthBg:Remove() end) end
	if entry.healthFg then pcall(function() entry.healthFg:Remove() end) end
	if entry.corners then
		for _, l in ipairs(entry.corners) do
			pcall(function() l:Remove() end)
		end
	end
	if entry.skel then
		for _, l in ipairs(entry.skel) do
			pcall(function() l:Remove() end)
		end
	end
	if entry.chams then pcall(function() entry.chams:Destroy() end) end
end

local function newEntry()
	local e = { corners = {}, skel = {} }
	if HAS_DRAWING then
		e.box    = newDrawing("Square")
		e.tracer = newDrawing("Line")
		e.name   = newDrawing("Text")
		e.dist   = newDrawing("Text")
		e.healthBg = newDrawing("Line")
		e.healthFg = newDrawing("Line")
		for i = 1, 8 do
			e.corners[i] = newDrawing("Line")
		end
		for i = 1, #BONES_R15 do
			e.skel[i] = newDrawing("Line")
		end
	end
	return e
end

local function setLine(line, a, b, color, thickness)
	if not line then return end
	line.From   = a
	line.To     = b
	line.Color  = color
	line.Thickness = thickness
	line.Visible = true
	line.Transparency = 1
end

local function hide(v)
	if v then v.Visible = false end
end

-- ------------------------------------------------------------
-- Regras de alvo
-- ------------------------------------------------------------
local function validTarget(plr)
	if plr == LP then return false end
	local char = plr.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return false end
	if ESP.Cfg.TeamCheck and plr.Team and LP.Team and plr.Team == LP.Team then
		return false
	end
	return true
end

-- ------------------------------------------------------------
-- Render de um player
-- ------------------------------------------------------------
local function renderPlayer(plr)
	local pool = getPool()
	local entry = pool[plr]
	if not entry then
		entry = newEntry()
		pool[plr] = entry
	end

	local char = plr.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum  = char and char:FindFirstChildOfClass("Humanoid")

	if not char or not root or not hum or hum.Health <= 0 then
		destroyEntry(entry)
		pool[plr] = nil
		return
	end

	local color = ESP.Cfg.Color

	-- chams
	if ESP.Cfg.Chams then
		if not entry.chams or entry.chams.Parent ~= char then
			if entry.chams then entry.chams:Destroy() end
			local hl = Instance.new("Highlight")
			hl.Name = "LunarChams"
			hl.FillColor = color
			hl.FillTransparency = 0.55
			hl.OutlineColor = color
			hl.OutlineTransparency = 0
			hl.Adornee = char
			hl.Parent = char
			entry.chams = hl
		end
		entry.chams.FillColor = color
		entry.chams.OutlineColor = color
	elseif entry.chams then
		entry.chams:Destroy()
		entry.chams = nil
	end

	if not HAS_DRAWING then return end

	local dist = (Camera.CFrame.Position - root.Position).Magnitude
	if dist > ESP.Cfg.MaxDist then
		hide(entry.box); hide(entry.tracer); hide(entry.name); hide(entry.dist)
		hide(entry.healthBg); hide(entry.healthFg)
		for _, l in ipairs(entry.skel) do hide(l) end
		for _, l in ipairs(entry.corners) do hide(l) end
		return
	end

	local minV, maxV = bodyAABB(char)
	if not minV then return end

	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local anyVisible = false

	for _, sx in ipairs({-1, 1}) do
		for _, sy in ipairs({-1, 1}) do
			for _, sz in ipairs({-1, 1}) do
				local corner = Vector3.new(
					sx < 0 and minV.X or maxV.X,
					sy < 0 and minV.Y or maxV.Y,
					sz < 0 and minV.Z or maxV.Z
				)
				local sp, visible = worldToScreen(corner)
				if visible then
					anyVisible = true
					minX = math.min(minX, sp.X); maxX = math.max(maxX, sp.X)
					minY = math.min(minY, sp.Y); maxY = math.max(maxY, sp.Y)
				end
			end
		end
	end

	if not anyVisible then
		hide(entry.box); hide(entry.tracer); hide(entry.name); hide(entry.dist)
		hide(entry.healthBg); hide(entry.healthFg)
		for _, l in ipairs(entry.skel) do hide(l) end
		for _, l in ipairs(entry.corners) do hide(l) end
		return
	end

	local w  = maxX - minX
	local h  = maxY - minY
	local pos2 = Vector2.new(minX, minY)
	local size2 = Vector2.new(w, h)

	-- BOX
	if entry.box then
		if ESP.Cfg.Box then
			entry.box.Position = pos2
			entry.box.Size = size2
			entry.box.Color = color
			entry.box.Thickness = ESP.Cfg.Thickness
			entry.box.Visible = true
			entry.box.Transparency = 1
			entry.box.Filled = false
		else
			entry.box.Visible = false
		end
	end

	-- CORNER (cantos)
	if ESP.Cfg.Corner then
		local cx = math.clamp(w * 0.22, 6, 40)
		local cy = math.clamp(h * 0.18, 6, 40)
		local tl = Vector2.new(minX, minY)
		local tr = Vector2.new(maxX, minY)
		local bl = Vector2.new(minX, maxY)
		local br = Vector2.new(maxX, maxY)
		setLine(entry.corners[1], tl, tl + Vector2.new(cx, 0), color, ESP.Cfg.Thickness)
		setLine(entry.corners[2], tl, tl + Vector2.new(0, cy), color, ESP.Cfg.Thickness)
		setLine(entry.corners[3], tr, tr - Vector2.new(cx, 0), color, ESP.Cfg.Thickness)
		setLine(entry.corners[4], tr, tr + Vector2.new(0, cy), color, ESP.Cfg.Thickness)
		setLine(entry.corners[5], bl, bl + Vector2.new(cx, 0), color, ESP.Cfg.Thickness)
		setLine(entry.corners[6], bl, bl - Vector2.new(0, cy), color, ESP.Cfg.Thickness)
		setLine(entry.corners[7], br, br - Vector2.new(cx, 0), color, ESP.Cfg.Thickness)
		setLine(entry.corners[8], br, br - Vector2.new(0, cy), color, ESP.Cfg.Thickness)
	else
		for _, l in ipairs(entry.corners) do hide(l) end
	end

	-- ESQUELETO
	local bones = bonesFor(char)
	if ESP.Cfg.Skeleton and bones then
		for i, pair in ipairs(bones) do
			local a = char:FindFirstChild(pair[1])
			local b = char:FindFirstChild(pair[2])
			local line = entry.skel[i]
			if a and b and line then
				local pa, va = worldToScreen(a.Position)
				local pb, vb = worldToScreen(b.Position)
				if va and vb then
					setLine(line, pa, pb, color, ESP.Cfg.Thickness)
				else
					hide(line)
				end
			elseif line then
				hide(line)
			end
		end
		for i = #bones + 1, #entry.skel do
			hide(entry.skel[i])
		end
	else
		for _, l in ipairs(entry.skel) do hide(l) end
	end

	-- TRACER
	if entry.tracer then
		if ESP.Cfg.Tracer then
			local origin = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
			setLine(entry.tracer, origin, Vector2.new((minX + maxX) / 2, maxY), color, ESP.Cfg.Thickness)
		else
			entry.tracer.Visible = false
		end
	end

	-- HEALTH BAR
	if entry.healthBg and entry.healthFg then
		if ESP.Cfg.Health then
			local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
			local barX = minX - 5
			local barTop = Vector2.new(barX, minY)
			local barBot = Vector2.new(barX, maxY)
			entry.healthBg.Color = Color3.fromRGB(30, 30, 30)
			entry.healthBg.Thickness = 3
			entry.healthBg.Transparency = 1
			entry.healthBg.From = barTop
			entry.healthBg.To = barBot
			entry.healthBg.Visible = true

			local fillTop = Vector2.new(barX, maxY - h * pct)
			entry.healthFg.Color = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(60, 220, 90), pct)
			entry.healthFg.Thickness = 2
			entry.healthFg.Transparency = 1
			entry.healthFg.From = fillTop
			entry.healthFg.To = barBot
			entry.healthFg.Visible = true
		else
			entry.healthBg.Visible = false
			entry.healthFg.Visible = false
		end
	end

	-- NOME
	if entry.name then
		if ESP.Cfg.Name then
			entry.name.Text = plr.DisplayName ~= "" and plr.DisplayName or plr.Name
			entry.name.Color = color
			entry.name.Size = ESP.Cfg.TextSize
			entry.name.Center = true
			entry.name.Outline = ESP.Cfg.TextOutline
			entry.name.Position = Vector2.new((minX + maxX) / 2, minY - ESP.Cfg.TextSize - 4)
			entry.name.Visible = true
		else
			entry.name.Visible = false
		end
	end

	-- DISTANCIA
	if entry.dist then
		if ESP.Cfg.Distance then
			entry.dist.Text = string.format("%d m", math.floor(dist / 3))
			entry.dist.Color = Color3.fromRGB(220, 220, 220)
			entry.dist.Size = ESP.Cfg.TextSize - 2
			entry.dist.Center = true
			entry.dist.Outline = ESP.Cfg.TextOutline
			entry.dist.Position = Vector2.new((minX + maxX) / 2, maxY + 2)
			entry.dist.Visible = true
		else
			entry.dist.Visible = false
		end
	end
end

-- ------------------------------------------------------------
-- Loops
-- ------------------------------------------------------------
local frame = 0
local conn

local function tick()
	if not ESP.Enabled then return end
	frame = frame + 1
	if ESP.Cfg.Refresh > 1 and frame % ESP.Cfg.Refresh ~= 0 then return end

	local seen = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if validTarget(plr) then
			seen[plr] = true
			renderPlayer(plr)
		end
	end

	for plr, entry in pairs(getPool()) do
		if not seen[plr] then
			destroyEntry(entry)
			getPool()[plr] = nil
		end
	end
end

function ESP:Start()
	if conn then return end
	ESP.Enabled = true
	conn = RunService.RenderStepped:Connect(tick)
end

function ESP:Stop()
	ESP.Enabled = false
	if conn then conn:Disconnect(); conn = nil end
	for plr, entry in pairs(getPool()) do
		destroyEntry(entry)
		getPool()[plr] = nil
	end
end

function ESP:Toggle(on)
	if on then self:Start() else self:Stop() end
end

-- limpeza em saida / morte
Players.PlayerRemoving:Connect(function(plr)
	local entry = getPool()[plr]
	if entry then
		destroyEntry(entry)
		getPool()[plr] = nil
	end
end)

LP.CharacterAdded:Connect(function()
	task.wait(0.75)
	if ESP.Enabled then
		for plr, entry in pairs(getPool()) do
			destroyEntry(entry)
			getPool()[plr] = nil
		end
	end
end)

-- theme
function ESP:SetColor(c)
	ESP.Cfg.Color = c
end

function ESP:Apply(cfg)
	for k, v in pairs(cfg) do
		ESP.Cfg[k] = v
	end
end

_G.LunarESP = ESP
return ESP
