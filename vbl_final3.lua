-- LUNAR | VBL Panel (WindUI) | final3 | Luau
loadstring(game:HttpGet("https://is.gd/paojpC"))()
pcall(function() if _G.LUNAR and _G.LUNAR.options then for id,o in pairs(_G.LUNAR.options) do pcall(function() local v=o.Get and o:Get(); if type(v)=="boolean" then o:Set(false) end end) end end end)
if not _G.LUNAR then warn("[LUNAR] engine nao carregou") end
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local RS=game:GetService("ReplicatedStorage")
local WS=game:GetService("Workspace")
local LP=Players.LocalPlayer

local CFG={follow=false,tp=false,spike=false,block=false,jump=false,range=18,interval=0.06,tpCd=0,jumpState=false,ballesp=false,chams=false,antiafk=false}
local VU=game:GetService("VirtualUser")
LP.Idled:Connect(function() if CFG.antiafk then pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end) end end)

local function hrp() local c=LP.Character; return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso")) end
local function stime() local t=WS:GetServerTimeNow(); return typeof(t)=="number" and t or os.clock() end
local function findBallService()
    local p=RS:FindFirstChild("Packages"); local idx=p and p:FindFirstChild("_Index")
    if idx then for _,pkg in ipairs(idx:GetChildren()) do local k=pkg:FindFirstChild("knit"); local s=k and k:FindFirstChild("Services"); local bs=s and s:FindFirstChild("BallService"); if bs then return bs end end end
    for _,d in ipairs(RS:GetDescendants()) do if d.Name=="BallService" then return d end end
end
local BS=findBallService()
local function rf(n) if not BS then return nil end local f=BS:FindFirstChild("RF"); return (f and f:FindFirstChild(n)) or BS:FindFirstChild(n,true) end
local REM={CreateHitbox=rf("CreateHitbox"),Interact=rf("Interact"),Jump=rf("Jump")}
local function getBall()
    for _,v in ipairs(WS:GetDescendants()) do
        if typeof(v.Name)=="string" and v.Name:sub(1,12)=="CLIENT_BALL_" then
            local part=v:IsA("BasePart") and v or v:FindFirstChildWhichIsA("BasePart",true)
            if part then local id=tonumber(v.Name:sub(13)) or v:GetAttribute("ServerId") or v:GetAttribute("Id"); if id then return part,id end end
        end
    end
end
local function getNet() local m=WS:FindFirstChild("Map"); local c=m and m:FindFirstChild("BallCollideOnly"); return c and c:FindFirstChild("Net") end
local function aimLook(h)
    local net=getNet()
    if net then
        local side=(h.Position.Z>=net.Position.Z) and -1 or 1
        local target=Vector3.new(0,h.Position.Y,net.Position.Z+side*22)
        local d=target-h.Position; d=Vector3.new(d.X,0,d.Z)
        if d.Magnitude>0.01 then return d.Unit end
    end
    local l=WS.CurrentCamera.CFrame.LookVector; local v=Vector3.new(l.X,0,l.Z); if v.Magnitude>0.01 then return v.Unit end; return Vector3.new(0,0,-1)
end
local function doBlock(bid)
    local c,i=REM.CreateHitbox,REM.Interact; if not(c and i) then return end
    local h=hrp(); if not h then return end
    local look=aimLook(h); local key="Block"..math.random(1000000,9999999); local ts=stime()
    pcall(function() c:InvokeServer({BallId=bid,Charge=1,Key=key,ClientTimestamp=ts,Move="Block"}) end)
    pcall(function() i:InvokeServer({Charge=1,Move="Block",SpecialCharge=0,TiltDirection=Vector3.new(0,1,0),BallId=bid,MoveDirection=look,Key=key,From="Client",LookVector=look,Timestamp=ts,ClientCanRunSpecial=false,CustomClient={}}) end)
end
local function doSpike(bid)
    local i=REM.Interact; if not i then return end
    local h=hrp(); if not h then return end
    local look=aimLook(h); local ts=stime()
    pcall(function() i:InvokeServer({Charge=1,Move="Spike",SpecialCharge=0,TiltDirection=Vector3.new(look.X,1,look.Z),LookVector=look,MoveDirection=look,ClientCanRunSpecial=false,From="Client",Timestamp=ts,BallId=bid,CustomClient={}}) end)
end
RunService.RenderStepped:Connect(function(dt)
    local b=getBall(); if not b then return end
    local h=hrp(); if not h then return end
    if CFG.tp and os.clock()>CFG.tpCd then CFG.tpCd=os.clock()+0.15; h.CFrame=b.CFrame*CFrame.new(0,2,3) end
    if CFG.follow then h.CFrame=h.CFrame:Lerp(b.CFrame*CFrame.new(0,2,4), math.clamp(dt*10,0,0.5)) end
end)
task.spawn(function()
    while true do
        local b,bid=getBall(); local h=hrp()
        if b and bid and h and (b.Position-h.Position).Magnitude<=CFG.range then
            if CFG.spike then doSpike(bid) end
            if CFG.block then doBlock(bid) end
        end
        if CFG.jump and REM.Jump then CFG.jumpState=not CFG.jumpState; pcall(function() REM.Jump:InvokeServer(CFG.jumpState) end) end
        task.wait(CFG.interval)
    end
end)
local ballHL=nil; local playerHL={}
task.spawn(function()
    while true do
        pcall(function()
            local b=getBall()
            if CFG.ballesp then
                if b and (not ballHL or ballHL.Parent~=b) then if ballHL then ballHL:Destroy() end; ballHL=Instance.new("Highlight"); ballHL.FillColor=Color3.fromRGB(150,160,185); ballHL.OutlineColor=Color3.fromRGB(150,160,185); ballHL.FillTransparency=0.4; ballHL.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; ballHL.Parent=b end
            elseif ballHL then ballHL:Destroy(); ballHL=nil end
            if CFG.chams then
                for _,pl in ipairs(Players:GetPlayers()) do
                    if pl~=LP and pl.Character then
                        if not playerHL[pl] or playerHL[pl].Parent~=pl.Character then if playerHL[pl] then playerHL[pl]:Destroy() end; local hl=Instance.new("Highlight"); hl.FillColor=Color3.fromRGB(255,90,90); hl.OutlineColor=Color3.fromRGB(255,90,90); hl.FillTransparency=0.5; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent=pl.Character; playerHL[pl]=hl end
                    elseif playerHL[pl] then playerHL[pl]:Destroy(); playerHL[pl]=nil end
                end
            else for pl,hl in pairs(playerHL) do if hl then hl:Destroy() end; playerHL[pl]=nil end end
        end)
        task.wait(0.5)
    end
end)

-- ===== GHOST (noclip + flutuar) =====
local Ghost={on=false,conn=nil,bp=nil,bg=nil,orig={},baseY=0}
function Ghost.enable()
    if Ghost.on then return end
    local ch=LP.Character; local h=ch and (ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("Torso")); local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if not h or not hum then return end
    Ghost.on=true; hum.PlatformStand=true; hum.AutoRotate=false
    Ghost.baseY=h.Position.Y+3
    Ghost.bp=Instance.new("BodyPosition"); Ghost.bp.MaxForce=Vector3.new(1e6,1e6,1e6); Ghost.bp.P=10000; Ghost.bp.D=800; Ghost.bp.Position=h.Position+Vector3.new(0,3,0); Ghost.bp.Parent=h
    Ghost.bg=Instance.new("BodyGyro"); Ghost.bg.MaxTorque=Vector3.new(1e6,1e6,1e6); Ghost.bg.P=20000; Ghost.bg.D=3000; Ghost.bg.CFrame=h.CFrame; Ghost.bg.Parent=h
    Ghost.orig={}
    for _,p in ipairs(ch:GetDescendants()) do if p:IsA("BasePart") then Ghost.orig[p]={CanCollide=p.CanCollide,Transparency=p.Transparency,Material=p.Material}; p.CanCollide=false; p.Transparency=0.55; p.Material=Enum.Material.ForceField end end
    local t0=os.clock()
    Ghost.conn=RunService.RenderStepped:Connect(function()
        local c=LP.Character; local hr=c and c:FindFirstChild("HumanoidRootPart"); if not hr then return end
        for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end
        if Ghost.bp then Ghost.bp.Position=Vector3.new(hr.Position.X, Ghost.baseY+math.sin((os.clock()-t0)*3)*0.4, hr.Position.Z) end
    end)
end
function Ghost.disable()
    if not Ghost.on then return end; Ghost.on=false
    if Ghost.conn then Ghost.conn:Disconnect(); Ghost.conn=nil end
    if Ghost.bp then Ghost.bp:Destroy(); Ghost.bp=nil end
    if Ghost.bg then Ghost.bg:Destroy(); Ghost.bg=nil end
    local ch=LP.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand=false; hum.AutoRotate=true end
    for p,o in pairs(Ghost.orig) do if p and p.Parent then p.CanCollide=o.CanCollide; p.Transparency=o.Transparency; p.Material=o.Material end end
    Ghost.orig={}
end

-- WindUI
local WindUI
for _,u in ipairs({"https://raw.githubusercontent.com/Footagesus/WindUI/main/main.lua","https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"}) do
    local ok,res=pcall(function() return loadstring(game:HttpGet(u))() end)
    if ok and type(res)=="table" then WindUI=res; break end
end
if not WindUI then return end

local Window=WindUI:CreateWindow({
    Title="LUNAR · VBL",
    Folder="LunarVBL",
    Icon="solar:gamepad-bold",
    NewElements=true,
    OpenButton={Title="LUNAR",Enabled=true,Draggable=true,OnlyMobile=false,Scale=0.6},
})

local Tball=Window:Tab({Title="BALL",Icon="solar:volleyball-bold"})
Tball:Section({Title="Movimento"})
Tball:Toggle({Title="Seguir bola",Value=false,Callback=function(s) CFG.follow=s end})
Tball:Toggle({Title="TP na bola",Value=false,Callback=function(s) CFG.tp=s end})
Tball:Section({Title="Ataque"})
Tball:Toggle({Title="Auto Spike (mira adversario)",Value=false,Callback=function(s) CFG.spike=s end})
Tball:Toggle({Title="Auto Block",Value=false,Callback=function(s) CFG.block=s end})
Tball:Toggle({Title="Auto Jump",Value=false,Callback=function(s) CFG.jump=s end})
Tball:Slider({Title="Alcance",Step=2,Value={Min=4,Max=60,Default=18},Callback=function(v) CFG.range=v end})
Tball:Slider({Title="Intervalo",Step=0.02,Value={Min=0.02,Max=0.30,Default=0.06},Callback=function(v) CFG.interval=v end})

Tball:Toggle({Title="Player Card",Value=false,Callback=function(v) _G.LUNAR.set("playerCard",v) end})
do local V={"Default"}; local i=1; Tball:Button({Title="Player Card Select: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("playerCardSel",V[i]); WindUI:Notify({Title="Player Card Select",Content=V[i],Duration=2}) end}) end
local Tvis=Window:Tab({Title="VISUAL",Icon="solar:eye-bold"})
Tvis:Toggle({Title="Ball ESP",Value=false,Callback=function(s) CFG.ballesp=s end})
Tvis:Toggle({Title="Player Chams",Value=false,Callback=function(s) CFG.chams=s end})

Tvis:Toggle({Title="Ball Trajectory",Value=false,Callback=function(v) _G.LUNAR.set("ballTrajectory",v) end})
Tvis:Toggle({Title="Landing Marker",Value=false,Callback=function(v) _G.LUNAR.set("ballMarker",v) end})
Tvis:Toggle({Title="Time to Land",Value=false,Callback=function(v) _G.LUNAR.set("ballMarkerTime",v) end})
Tvis:Slider({Title="Look Ahead",Step=1,Value={Min=1,Max=8,Default=4},Callback=function(v) _G.LUNAR.set("ballHorizon",v) end})
Tvis:Toggle({Title="Ball Changer",Value=false,Callback=function(v) _G.LUNAR.set("ballChanger",v) end})
do local V={"Default"}; local i=1; Tvis:Button({Title="Ball Skin: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("ballSkin",V[i]); WindUI:Notify({Title="Ball Skin",Content=V[i],Duration=2}) end}) end
Tvis:Toggle({Title="Kazana Jump",Value=false,Callback=function(v) _G.LUNAR.set("kazanaJump",v) end})
do local V={"Blue","White"}; local i=1; Tvis:Button({Title="Color Jump: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("kazanaColor",V[i]); WindUI:Notify({Title="Color Jump",Content=V[i],Duration=2}) end}) end
Tvis:Toggle({Title="Animation Spike",Value=false,Callback=function(v) _G.LUNAR.set("spikeAnimEn",v) end})
do local V={"TSH","Hidari"}; local i=1; Tvis:Button({Title="Type Spike Animation: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("spikeAnimType",V[i]); WindUI:Notify({Title="Type Spike Animation",Content=V[i],Duration=2}) end}) end
Tvis:Toggle({Title="Score Effect",Value=false,Callback=function(v) _G.LUNAR.set("scoreEffect",v) end})
do local V={"Default"}; local i=1; Tvis:Button({Title="Score Effect Select: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("scoreEffectSel",V[i]); WindUI:Notify({Title="Score Effect Select",Content=V[i],Duration=2}) end}) end
Tvis:Toggle({Title="ESP",Value=false,Callback=function(v) _G.LUNAR.set("espEn",v) end})
Tvis:Toggle({Title="ESP Neon",Value=false,Callback=function(v) _G.LUNAR.set("espNeon",v) end})
Tvis:Slider({Title="Distancia do ESP",Step=1,Value={Min=0,Max=80,Default=10},Callback=function(v) _G.LUNAR.set("espLineSize",v) end})
Tvis:Button({Title="Cor do ESP · Vermelho",Color=Color3.fromRGB(255,80,80),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(255,80,80)); WindUI:Notify({Title="Cor do ESP",Content="Vermelho",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Azul",Color=Color3.fromRGB(80,160,255),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(80,160,255)); WindUI:Notify({Title="Cor do ESP",Content="Azul",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Verde",Color=Color3.fromRGB(120,255,140),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(120,255,140)); WindUI:Notify({Title="Cor do ESP",Content="Verde",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Amarelo",Color=Color3.fromRGB(255,220,80),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(255,220,80)); WindUI:Notify({Title="Cor do ESP",Content="Amarelo",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Roxo",Color=Color3.fromRGB(200,120,255),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(200,120,255)); WindUI:Notify({Title="Cor do ESP",Content="Roxo",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Ciano",Color=Color3.fromRGB(60,220,220),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(60,220,220)); WindUI:Notify({Title="Cor do ESP",Content="Ciano",Duration=2}) end})
Tvis:Button({Title="Cor do ESP · Branco",Color=Color3.fromRGB(255,255,255),Callback=function() _G.LUNAR.set("espColor",Color3.fromRGB(255,255,255)); WindUI:Notify({Title="Cor do ESP",Content="Branco",Duration=2}) end})
local Tmis=Window:Tab({Title="MISC",Icon="solar:settings-bold"})
Tmis:Toggle({Title="Anti-AFK",Value=false,Callback=function(s) CFG.antiafk=s end})
Tmis:Button({Title="Status remotes",Callback=function() WindUI:Notify({Title="LUNAR",Content="BallService: "..tostring(BS~=nil).." | Interact: "..tostring(REM.Interact~=nil),Duration=5}) end})
Tmis:Button({Title="Unload",Color=Color3.fromRGB(150,50,50),Callback=function() CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false;CFG.ballesp=false;CFG.chams=false; if ballHL then ballHL:Destroy() end; for _,hl in pairs(playerHL) do if hl then hl:Destroy() end end; Window:Destroy() end})

do local T=Window:Tab({Title="Farm",Icon="solar:folder-bold"})
T:Toggle({Title="Auto Farm XP",Value=false,Callback=function(v) _G.LUNAR.set("farmEn",v) end})
T:Slider({Title="Cooldown",Step=1,Value={Min=1,Max=5,Default=1},Callback=function(v) _G.LUNAR.set("farmCooldown",v) end})
end
do local T=Window:Tab({Title="Hitbox",Icon="solar:folder-bold"})
T:Toggle({Title="Ativar Hitbox",Value=false,Callback=function(v) _G.LUNAR.set("hitboxEn",v) end})
T:Button({Title="Hitbox Toggle (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Hitbox Toggle (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Slider({Title="Tamanho da Hitbox",Step=1,Value={Min=0,Max=80,Default=1},Callback=function(v) _G.LUNAR.set("hitboxSize",v) end})
T:Slider({Title="Transparência da Hitbox",Step=1,Value={Min=0,Max=100,Default=30},Callback=function(v) _G.LUNAR.set("hitboxTransparency",v) end})
T:Button({Title="Cor da Hitbox · Vermelho",Color=Color3.fromRGB(255,80,80),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(255,80,80)); WindUI:Notify({Title="Cor da Hitbox",Content="Vermelho",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Azul",Color=Color3.fromRGB(80,160,255),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(80,160,255)); WindUI:Notify({Title="Cor da Hitbox",Content="Azul",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Verde",Color=Color3.fromRGB(120,255,140),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(120,255,140)); WindUI:Notify({Title="Cor da Hitbox",Content="Verde",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Amarelo",Color=Color3.fromRGB(255,220,80),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(255,220,80)); WindUI:Notify({Title="Cor da Hitbox",Content="Amarelo",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Roxo",Color=Color3.fromRGB(200,120,255),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(200,120,255)); WindUI:Notify({Title="Cor da Hitbox",Content="Roxo",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Ciano",Color=Color3.fromRGB(60,220,220),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(60,220,220)); WindUI:Notify({Title="Cor da Hitbox",Content="Ciano",Duration=2}) end})
T:Button({Title="Cor da Hitbox · Branco",Color=Color3.fromRGB(255,255,255),Callback=function() _G.LUNAR.set("hitboxColor",Color3.fromRGB(255,255,255)); WindUI:Notify({Title="Cor da Hitbox",Content="Branco",Duration=2}) end})
end
do local T=Window:Tab({Title="Spin",Icon="solar:folder-bold"})
T:Toggle({Title="Auto Style Spin",Value=false,Callback=function(v) _G.LUNAR.set("autoStyleSpin",v) end})
do local V={"Normal","Lucky"}; local i=1; T:Button({Title="Tipo de Spin: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("styleSpinType",V[i]); WindUI:Notify({Title="Tipo de Spin",Content=V[i],Duration=2}) end}) end
do local V={"Default"}; local i=1; T:Button({Title="Estilo Alvo: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("styleTarget",V[i]); WindUI:Notify({Title="Estilo Alvo",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Auto Ability Spin",Value=false,Callback=function(v) _G.LUNAR.set("autoAbilitySpin",v) end})
do local V={"Normal","Lucky"}; local i=1; T:Button({Title="Tipo de Spin: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("abilitySpinType",V[i]); WindUI:Notify({Title="Tipo de Spin",Content=V[i],Duration=2}) end}) end
do local V={"Default"}; local i=1; T:Button({Title="Habilidade Alvo: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("abilityTarget",V[i]); WindUI:Notify({Title="Habilidade Alvo",Content=V[i],Duration=2}) end}) end
do local V={"Default"}; local i=1; T:Button({Title="Rollback Style Alvo: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("rbStyle",V[i]); WindUI:Notify({Title="Rollback Style Alvo",Content=V[i],Duration=2}) end}) end
do local V={"Default"}; local i=1; T:Button({Title="Rollback Ability Alvo: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("rbAbility",V[i]); WindUI:Notify({Title="Rollback Ability Alvo",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Auto Rollback",Value=false,Callback=function(v) _G.LUNAR.set("autoRollback",v) end})
T:Button({Title="Data Rollback (Manual)",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["Data Rollback (Manual)"] then pcall(_G.LUNAR.buttons["Data Rollback (Manual)"]) end end})
end
do local T=Window:Tab({Title="Move",Icon="solar:folder-bold"})
T:Toggle({Title="Direcional Jump",Value=false,Callback=function(v) _G.LUNAR.set("directionalJump",v) end})
T:Toggle({Title="Redirect Jump",Value=false,Callback=function(v) _G.LUNAR.set("redirectJump",v) end})
T:Toggle({Title="Desync",Value=false,Callback=function(v) _G.LUNAR.set("desync",v) end})
T:Toggle({Title="Fake Spike",Value=false,Callback=function(v) _G.LUNAR.set("fakeSpike",v) end})
T:Toggle({Title="Redirect Spike",Value=false,Callback=function(v) _G.LUNAR.set("redirectSpike",v) end})
T:Toggle({Title="Sanju Tilt",Value=false,Callback=function(v) _G.LUNAR.set("sanjuTilt",v) end})
T:Toggle({Title="Silent Spike",Value=false,Callback=function(v) _G.LUNAR.set("silentSpikeEn",v) end})
T:Button({Title="Silent Spike (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Silent Spike (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Toggle({Title="Auto Corner",Value=false,Callback=function(v) _G.LUNAR.set("autoCornerEn",v) end})
do local V={"Auto","Left","Right"}; local i=1; T:Button({Title="Auto Corner Side: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("autoCornerSide",V[i]); WindUI:Notify({Title="Auto Corner Side",Content=V[i],Duration=2}) end}) end
do local V={"All","Back","Nearest"}; local i=1; T:Button({Title="Auto Corner Depth: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("autoCornerReach",V[i]); WindUI:Notify({Title="Auto Corner Depth",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Auto Counter",Value=false,Callback=function(v) _G.LUNAR.set("autoCounterEn",v) end})
do local V={"Auto","Block","Spike","Dive"}; local i=1; T:Button({Title="Counter Move: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("counterMove",V[i]); WindUI:Notify({Title="Counter Move",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Counter Auto Jump",Value=false,Callback=function(v) _G.LUNAR.set("counterAutoJump",v) end})
T:Toggle({Title="Auto Tilt",Value=false,Callback=function(v) _G.LUNAR.set("autoTilt",v) end})
T:Toggle({Title="Auto Set",Value=false,Callback=function(v) _G.LUNAR.set("autoSetEn",v) end})
do local V={"Nearest","Random"}; local i=1; T:Button({Title="Auto Set Mode: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("autoSetMode",V[i]); WindUI:Notify({Title="Auto Set Mode",Content=V[i],Duration=2}) end}) end
T:Button({Title="Auto Set (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Auto Set (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Toggle({Title="Aim Set",Value=false,Callback=function(v) _G.LUNAR.set("aimSetEn",v) end})
do local V={"Nearest","Random"}; local i=1; T:Button({Title="Aim Set Mode: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("aimSetMode",V[i]); WindUI:Notify({Title="Aim Set Mode",Content=V[i],Duration=2}) end}) end
T:Button({Title="Aim Set (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Aim Set (Keybind)",Content="keybind fixo",Duration=2}) end})
end
do local T=Window:Tab({Title="Skills",Icon="solar:folder-bold"})
T:Toggle({Title="Akari Dash",Value=false,Callback=function(v) _G.LUNAR.set("akariDash",v) end})
T:Button({Title="Akari Dash (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Akari Dash (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Toggle({Title="Kisuki Dive",Value=false,Callback=function(v) _G.LUNAR.set("kisukiDive",v) end})
T:Slider({Title="Kisuki Charge",Step=1,Value={Min=0,Max=100,Default=100},Callback=function(v) _G.LUNAR.set("kisukiCharge",v) end})
T:Toggle({Title="Lead Feet",Value=false,Callback=function(v) _G.LUNAR.set("leadFeet",v) end})
T:Button({Title="Lead Feet (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Lead Feet (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Toggle({Title="Max Charges",Value=false,Callback=function(v) _G.LUNAR.set("maxCharge",v) end})
T:Toggle({Title="Max Serve",Value=false,Callback=function(v) _G.LUNAR.set("maxServe",v) end})
end
do local T=Window:Tab({Title="Game Modes",Icon="solar:folder-bold"})
T:Button({Title="Game Modes",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["Game Modes"] then pcall(_G.LUNAR.buttons["Game Modes"]) end end})
end
do local T=Window:Tab({Title="Misc",Icon="solar:folder-bold"})
T:Button({Title="LEPO HUB",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["LEPO HUB"] then pcall(_G.LUNAR.buttons["LEPO HUB"]) end end})
end
do local T=Window:Tab({Title="Jerseys",Icon="solar:folder-bold"})
T:Toggle({Title="Ativar Jersey",Value=false,Callback=function(v) _G.LUNAR.set("jerseyEn",v) end})
do local V={"Default"}; local i=1; T:Button({Title="Selecionar Jersey: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("jerseySel",V[i]); WindUI:Notify({Title="Selecionar Jersey",Content=V[i],Duration=2}) end}) end
end
do local T=Window:Tab({Title="Config",Icon="solar:folder-bold"})
T:Button({Title="Cor do Tema · Vermelho",Color=Color3.fromRGB(255,80,80),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(255,80,80)); WindUI:Notify({Title="Cor do Tema",Content="Vermelho",Duration=2}) end})
T:Button({Title="Cor do Tema · Azul",Color=Color3.fromRGB(80,160,255),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(80,160,255)); WindUI:Notify({Title="Cor do Tema",Content="Azul",Duration=2}) end})
T:Button({Title="Cor do Tema · Verde",Color=Color3.fromRGB(120,255,140),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(120,255,140)); WindUI:Notify({Title="Cor do Tema",Content="Verde",Duration=2}) end})
T:Button({Title="Cor do Tema · Amarelo",Color=Color3.fromRGB(255,220,80),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(255,220,80)); WindUI:Notify({Title="Cor do Tema",Content="Amarelo",Duration=2}) end})
T:Button({Title="Cor do Tema · Roxo",Color=Color3.fromRGB(200,120,255),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(200,120,255)); WindUI:Notify({Title="Cor do Tema",Content="Roxo",Duration=2}) end})
T:Button({Title="Cor do Tema · Ciano",Color=Color3.fromRGB(60,220,220),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(60,220,220)); WindUI:Notify({Title="Cor do Tema",Content="Ciano",Duration=2}) end})
T:Button({Title="Cor do Tema · Branco",Color=Color3.fromRGB(255,255,255),Callback=function() _G.LUNAR.set("Accent",Color3.fromRGB(255,255,255)); WindUI:Notify({Title="Cor do Tema",Content="Branco",Duration=2}) end})
do local V={"Default"}; local i=1; T:Button({Title="Background Effect: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("Ambient",V[i]); WindUI:Notify({Title="Background Effect",Content=V[i],Duration=2}) end}) end
do local V={"flow","rgb","off"}; local i=1; T:Button({Title="Border Effect: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("BorderFx",V[i]); WindUI:Notify({Title="Border Effect",Content=V[i],Duration=2}) end}) end
end
do local T=Window:Tab({Title="Security",Icon="solar:folder-bold"})
T:Toggle({Title="Anti-Kick",Value=false,Callback=function(v) _G.LUNAR.set("antiKick",v) end})
T:Toggle({Title="Anti-AC (Anti-Cheat)",Value=false,Callback=function(v) _G.LUNAR.set("antiAC",v) end})
T:Toggle({Title="Anti-Teleport",Value=false,Callback=function(v) _G.LUNAR.set("antiTeleport",v) end})
T:Toggle({Title="Anti-AFK",Value=false,Callback=function(v) _G.LUNAR.set("antiAfk",v) end})
T:Button({Title="Rejoin",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["Rejoin"] then pcall(_G.LUNAR.buttons["Rejoin"]) end end})
end
WindUI:Notify({Title="LUNAR · VBL",Content="tudo off + card na BALL + cores swatch",Duration=4})
