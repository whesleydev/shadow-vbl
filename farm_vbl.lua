-- ============================================================
-- LUNAR | FARM VBL (Volleyball Legends)
-- Usa os servicos Knit do jogo. Tudo OFF por padrao.
-- place 85395484560711
-- ============================================================

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local Replicated = game:GetService("ReplicatedStorage")
local LP         = Players.LocalPlayer

local Farm = {}
Farm.Cfg = {
	Enabled   = false,
	AutoServe = false,
	AutoSpike = false,
	BallChase = false,
	AutoSpin  = false,
	AutoClaim = false,
	AutoTeam  = false,
	TeamName  = "",
	ChainDist = 6,
	ServeCd   = 2.5,
	SpinCd    = 6,
	ClaimCd   = 30,
	TeamCd    = 1,
}

local function log(msg)
	if _G.LunarLog then
		table.insert(_G.LunarLog, { tag = "farm", msg = msg, t = os.clock() })
	end
	print("[LUNAR/farm] " .. msg)
end

-- ------------------------------------------------------------
-- Knit: resolver servico por nome
-- ------------------------------------------------------------
local function knitService(name)
	local pkgs = Replicated:FindFirstChild("Packages")
	if not pkgs then return nil end
	for _, idx in ipairs(pkgs:GetChildren()) do
		local knit = idx:FindFirstChild("knit")
		local services = knit and knit:FindFirstChild("Services")
		if services then
			local svc = services:FindFirstChild(name)
			if svc then return svc end
		end
	end
	return nil
end

local function fn(service, remoteName)
	local svc = knitService(service)
	if not svc then return nil end
	local rf = svc:FindFirstChild("RF")
	local r = rf and rf:FindFirstChild(remoteName, true)
	if r then return r end
	return svc:FindFirstChild(remoteName, true)
end

local function call(service, remoteName, ...)
	local r = fn(service, remoteName)
	if not r then return false, "remote ausente: " .. service .. "." .. remoteName end
	local ok, res = pcall(function(...) return r:InvokeServer(...) end, ...)
	if not ok then
		ok, res = pcall(function(...) return r:InvokeServer(...) end)
	end
	return ok, res
end

Farm.call = call
Farm.service = knitService

-- ------------------------------------------------------------
-- Cooldown helper
-- ------------------------------------------------------------
local last = {}
local function ready(key, cd)
	local now = os.clock()
	if last[key] and (now - last[key]) < cd then return false end
	last[key] = now
	return true
end

-- ------------------------------------------------------------
-- Bola
-- ------------------------------------------------------------
local function findBall()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			local n = obj.Name:lower()
			if (n:find("volleyball") or n:find("^ball") or n == "ball") and obj.Name ~= "BallShadowIndicator" then
				return obj
			end
		end
	end
	return nil
end

local function char()
	local c = LP.Character
	return c, c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
end

-- ------------------------------------------------------------
-- Acoes
-- ------------------------------------------------------------
local function doServe()
	if not ready("serve", Farm.Cfg.ServeCd) then return end
	local ok, res = call("GameService", "Serve")
	log("serve -> " .. tostring(ok) .. " " .. tostring(res))
end

local function doSpike()
	if not ready("spike", 0.6) then return end
	local ball = findBall()
	if not ball then return end
	local ok, res = call("BallService", "Interact")
	log("interact -> " .. tostring(ok))
end

local function chaseBall()
	if not ready("chase", 0.1) then return end
	local ball = findBall()
	local _, hrp = char()
	if not ball or not hrp then return end
	local d = (ball.Position - hrp.Position).Magnitude
	if d > Farm.Cfg.ChainDist then
		hrp.CFrame = CFrame.new(ball.Position + Vector3.new(0, 2.5, 0))
	end
end

local function doSpin()
	if not ready("spin", Farm.Cfg.SpinCd) then return end
	local ok, res = call("IdleService", "SpinWheel")
	log("spin -> " .. tostring(ok) .. " " .. tostring(res))
end

local function doClaim()
	if not ready("claim", Farm.Cfg.ClaimCd) then return end
	call("RewardService", "RequestReward")
	call("LevelService", "ClaimLevelRewards")
	call("MasteryService", "RequestClaim")
	call("LeaderboardRewardService", "RequestReward")
	log("claim rodado")
end

-- clica em botao de time na GUI
local function doTeam()
	if Farm.Cfg.TeamName == "" then return end
	if not ready("team", Farm.Cfg.TeamCd) then return end
	local pg = LP:FindFirstChild("PlayerGui")
	if not pg then return end
	local wanted = Farm.Cfg.TeamName:lower()
	for _, obj in ipairs(pg:GetDescendants()) do
		if obj:IsA("TextButton") or obj:IsA("ImageButton") then
			local label = (obj.Text ~= "" and obj.Text or obj.Name or ""):lower()
			if label:find(wanted, 1, true) then
				pcall(function() obj:Activate() end)
				local act = obj:FindFirstChildOfClass("TextButton")
				if obj.Activated then pcall(function() obj.Activated:Fire() end) end
				log("time clicado: " .. label)
				return
			end
		end
	end
end

-- ------------------------------------------------------------
-- Loop
-- ------------------------------------------------------------
local conn

local function tick()
	if not Farm.Cfg.Enabled then return end
	if Farm.Cfg.AutoServe then doServe() end
	if Farm.Cfg.AutoSpike then doSpike() end
	if Farm.Cfg.BallChase then chaseBall() end
	if Farm.Cfg.AutoSpin then doSpin() end
	if Farm.Cfg.AutoClaim then doClaim() end
	if Farm.Cfg.AutoTeam then doTeam() end
end

function Farm:Start()
	if conn then return end
	self.Cfg.Enabled = true
	conn = RunService.Heartbeat:Connect(function()
		local ok, err = pcall(tick)
		if not ok then log("erro no loop: " .. tostring(err)) end
	end)
	log("farm iniciado")
end

function Farm:Stop()
	self.Cfg.Enabled = false
	if conn then conn:Disconnect(); conn = nil end
	log("farm parado")
end

function Farm:Toggle(on)
	if on then self:Start() else self:Stop() end
end

_G.LunarFarm = Farm
return Farm
