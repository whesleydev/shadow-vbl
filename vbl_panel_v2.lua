-- LUNAR | VBL Panel (WindUI) | Luau (Delta/Arceus)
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

-- ===== HITBOX (logica da engine VBL) =====
local Hitbox=(function()
    local C={Enabled=false,SizeMultiplier=5,Color=Color3.fromRGB(255,80,80),Transparency=0.35,Material=Enum.Material.ForceField,CanCollide=false,CanQuery=true,CanTouch=true,CastShadow=true}
    local M={}; local orig={}; local conn=nil
    local function getTarget() for _,m in ipairs(WS:GetChildren()) do if m:IsA("Model") and m.Name:match("^CLIENT_BALL_%d+$") then return m end end return nil end
    local function store(model) if orig[model] then return end; orig[model]={}; for _,p in ipairs(model:GetDescendants()) do if p:IsA("BasePart") then orig[model][p]={Size=p.Size,Color=p.Color,Transparency=p.Transparency,Material=p.Material,CanCollide=p.CanCollide,CanQuery=p.CanQuery,CanTouch=p.CanTouch,CastShadow=p.CastShadow} end end end
    local function apply(model) if not model then return end; store(model); for _,p in ipairs(model:GetDescendants()) do if p:IsA("BasePart") then local o=orig[model][p]; if o then p.Size=o.Size*C.SizeMultiplier; p.Color=C.Color; p.Transparency=C.Transparency; p.Material=C.Material; p.CanCollide=C.CanCollide; p.CanQuery=C.CanQuery; p.CanTouch=C.CanTouch; p.CastShadow=C.CastShadow end end end end
    local function restore(model) if not model or not orig[model] then return end; for part,o in pairs(orig[model]) do if part and part.Parent then part.Size=o.Size; part.Color=o.Color; part.Transparency=o.Transparency; part.Material=o.Material; part.CanCollide=o.CanCollide; part.CanQuery=o.CanQuery; part.CanTouch=o.CanTouch; part.CastShadow=o.CastShadow end end; orig[model]=nil end
    local function update() local m=getTarget(); if not m then return end; if not C.Enabled then restore(m); return end; apply(m) end
    function M.enable() C.Enabled=true; if conn then return end; conn=RunService.RenderStepped:Connect(update) end
    function M.disable() C.Enabled=false; if conn then conn:Disconnect(); conn=nil end; local ks={}; for m in pairs(orig) do ks[#ks+1]=m end; for _,m in ipairs(ks) do restore(m) end; orig={} end
    function M.setSize(v) local ks={}; for m in pairs(orig) do ks[#ks+1]=m end; for _,m in ipairs(ks) do restore(m) end; orig={}; C.SizeMultiplier=v end
    function M.setTransparency(v) C.Transparency=v end
    function M.setColor(c) C.Color=c end
    return M
end)()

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

local Thb=Window:Tab({Title="HITBOX",Icon="solar:target-bold"})
Thb:Toggle({Title="Ativar Hitbox",Value=false,Callback=function(s) if s then Hitbox.enable() else Hitbox.disable() end end})
Thb:Slider({Title="Tamanho",Step=1,Value={Min=1,Max=20,Default=5},Callback=function(v) Hitbox.setSize(v) end})
Thb:Slider({Title="Transparencia",Step=0.05,Value={Min=0,Max=1,Default=0.35},Callback=function(v) Hitbox.setTransparency(v) end})
do local cols={Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(120,255,140),Color3.fromRGB(255,220,80),Color3.fromRGB(200,120,255)}; local ci=1; Thb:Button({Title="Trocar cor",Callback=function() ci=ci%#cols+1; Hitbox.setColor(cols[ci]) end}) end

local Tvis=Window:Tab({Title="VISUAL",Icon="solar:eye-bold"})
Tvis:Toggle({Title="Ball ESP",Value=false,Callback=function(s) CFG.ballesp=s end})
Tvis:Toggle({Title="Player Chams",Value=false,Callback=function(s) CFG.chams=s end})

local Tmis=Window:Tab({Title="MISC",Icon="solar:settings-bold"})
Tmis:Toggle({Title="Anti-AFK",Value=false,Callback=function(s) CFG.antiafk=s end})
Tmis:Button({Title="Status remotes",Callback=function() WindUI:Notify({Title="LUNAR",Content="BallService: "..tostring(BS~=nil).." | Interact: "..tostring(REM.Interact~=nil),Duration=5}) end})
Tmis:Button({Title="Unload",Color=Color3.fromRGB(150,50,50),Callback=function() CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false;CFG.ballesp=false;CFG.chams=false; if ballHL then ballHL:Destroy() end; for _,hl in pairs(playerHL) do if hl then hl:Destroy() end end; Window:Destroy() end})

WindUI:Notify({Title="LUNAR · VBL",Content="Painel WindUI carregado",Duration=4})
