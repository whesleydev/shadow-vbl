-- ============================================================
-- LUNAR | RECON
-- Sniffer de remotes + superficie de exploit pra VBL (Knit).
-- Nao altera nada: so observa. Log vai pra _G.LunarLog.
-- ============================================================

local Players    = game:GetService("Players")
local Replicated = game:GetService("ReplicatedStorage")
local HttpService= game:GetService("HttpService")
local LP         = Players.LocalPlayer

local Recon = {}

_G.LunarLog = _G.LunarLog or {}
local Log = _G.LunarLog

local function push(tag, msg)
	table.insert(Log, { tag = tag, msg = msg, t = os.clock() })
	if #Log > 500 then table.remove(Log, 1) end
	print(("[LUNAR/%s] %s"):format(tag, msg))
end
Recon.log = push

-- ------------------------------------------------------------
-- 1. Invetario de remotes
-- ------------------------------------------------------------
function Recon.listRemotes()
	local out = {}
	for _, obj in ipairs(Replicated:GetDescendants()) do
		if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
			table.insert(out, {
				class = obj.ClassName,
				name  = obj.Name,
				path  = obj:GetFullName(),
				obj   = obj,
			})
		end
	end
	push("recon", ("%d remotes encontrados"):format(#out))
	return out
end

-- prefixo curto que o jogo usa: Services.X.Y.Z
local function shortPath(full)
	local s = full:gsub("^ReplicatedStorage%.", "")
	s = s:gsub("Packages%._Index%.sleitnick_knit@[%d%.]+%.knit%.", "")
	return s
end

-- ------------------------------------------------------------
-- 2. Hook global de trafego
-- ------------------------------------------------------------
local watched = setmetatable({}, { __mode = "k" })
local namecallHooked = false

local function installNamecall()
	if namecallHooked then return end
	namecallHooked = true
	local old
	old = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		local tag = watched[self]
		if tag and (method == "FireServer" or method == "InvokeServer") then
			local args = table.pack(...)
			local out = {}
			for i = 1, args.n do
				out[i] = describe(args[i])
			end
			push(method == "FireServer" and "send" or "invoke",
				tag .. "(" .. table.concat(out, ", ") .. ")")
		end
		return old(self, ...)
	end)
end

local function register(remote)
	if watched[remote] then return false end
	watched[remote] = shortPath(remote:GetFullName())
	installNamecall()
	return true
end

function Recon.hookAll()
	local n = 0
	for _, obj in ipairs(Replicated:GetDescendants()) do
		if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
			local ok, added = pcall(register, obj)
			if ok and added then n = n + 1 end
		end
	end
	push("recon", ("hook instalado em %d remotes"):format(n))
end

-- ------------------------------------------------------------
-- 3. Superficie de exploit (candidatos)
-- ------------------------------------------------------------
local HOT = {
	"Buy", "Purchase", "Sell", "Salvage", "Recycle", "Grant", "Give", "Reward",
	"Claim", "Spin", "Roll", "Skip", "Award", "Craft", "Upgrade", "Invest",
	"Prestige", "Level", "XP", "Cash", "Coin", "Token", "Gem", "Crate",
	"Open", "Unlock", "Equip", "Use", "Teleport", "ChangeTarget", "PlayerData",
	"Set", "Save", "Dispatch", "Commands", "Profile",
}

function Recon.candidates()
	local hits = {}
	for _, r in ipairs(Recon.listRemotes()) do
		for _, kw in ipairs(HOT) do
			if r.name:lower():find(kw:lower(), 1, true) then
				table.insert(hits, r)
				break
			end
		end
	end
	push("recon", ("%d candidatos"):format(#hits))
	return hits
end

function Recon.printCandidates()
	for _, r in ipairs(Recon.candidates()) do
		push("hit", r.class .. "  " .. shortPath(r.path))
	end
end

-- ------------------------------------------------------------
-- 4. Probe manual (chama e loga retorno)
-- ------------------------------------------------------------
function Recon.find(name)
	for _, obj in ipairs(Replicated:GetDescendants()) do
		if (obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")) and obj.Name == name then
			return obj
		end
	end
	return nil
end

function Recon.invoke(name, ...)
	local r = Recon.find(name)
	if not r then push("probe", "remote nao achado: " .. name) return nil end
	if r:IsA("RemoteFunction") then
		local ok, res = pcall(function() return r:InvokeServer(...) end)
		push("probe", name .. " -> " .. (ok and describe(res) or ("ERRO " .. tostring(res))))
		return res
	else
		local ok, err = pcall(function() r:FireServer(...) end)
		push("probe", name .. " fire " .. (ok and "ok" or tostring(err)))
	end
end

function Recon.dump()
	local data = {
		placeId = game.PlaceId,
		jobId   = game.JobId,
		player  = LP.Name,
		remotes = {},
		log     = Log,
	}
	for _, r in ipairs(Recon.listRemotes()) do
		table.insert(data.remotes, { class = r.class, path = shortPath(r.path) })
	end
	local json = HttpService:JSONEncode(data)
	push("recon", "dump gerado (" .. #json .. " bytes)")
	return json
end

_G.LunarRecon = Recon
return Recon
