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
-- ===== SKINS + MODAL + MOVIMENTO =====
local BALLSKIN="ClassicBall"; local BALLCHANGER=false; local ballClones={}
local JERSEY="DragonTuxedoJersey"; local JERSEY_ON=false
local SPEED=16; local JUMP=50; local HIP=0; local running=true
local function ballAssets() local a=RS:FindFirstChild("Assets"); return a and a:FindFirstChild("Ball") end
local function getBallSkinList() local out={}; local bf=ballAssets(); if bf then for _,c in ipairs(bf:GetChildren()) do if c:IsA("Model") then out[#out+1]=c.Name end end end; table.sort(out); if #out==0 then out={"ClassicBall"} end; return out end
local function stripBall(m) local r=ballClones[m]; if not r then return end; if r.h then r.h:Destroy() end; for p,t in pairs(r.saved) do if p.Parent then p.Transparency=t.t end end; ballClones[m]=nil end
local function skinBall(m,src)
    local d=m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart"); if not d then return end
    local saved={}; for _,p in ipairs(m:GetDescendants()) do if p:IsA("BasePart") then saved[p]={t=p.Transparency}; p.Transparency=1 end end
    local h=src:Clone(); h.Parent=m; local pieces={}; if h:IsA("BasePart") then pieces[#pieces+1]=h end; for _,c in ipairs(h:GetDescendants()) do if c:IsA("BasePart") then pieces[#pieces+1]=c end end
    h:PivotTo(d.CFrame)
    for _,p in ipairs(pieces) do p.Anchored=false; p.CanCollide=false; p.Massless=true; local w=Instance.new("WeldConstraint"); w.Part0=d; w.Part1=p; w.Parent=p end
    ballClones[m]={h=h,saved=saved}
end
local function applyBallSkins()
    if not BALLCHANGER then return end
    local bf=ballAssets(); local src=bf and bf:FindFirstChild(BALLSKIN); if not src then return end
    for _,m in ipairs(WS:GetChildren()) do if m:IsA("Model") and m.Name:match("^CLIENT_BALL_") and not ballClones[m] then skinBall(m,src) end end
    for m in pairs(ballClones) do if not m.Parent then stripBall(m) end end
end
local function getJerseyList()
    local out={}; local seen={}
    local content=RS:FindFirstChild("Content"); local item=content and content:FindFirstChild("Item"); local ent=item and item:FindFirstChild("Entities")
    if ent then for _,mod in ipairs(ent:GetChildren()) do if mod:IsA("ModuleScript") then local ok,d=pcall(require,mod); local nm=mod.Name; if string.find(nm,"Jersey") or (ok and type(d)=="table" and d.Type=="Jersey") then if not seen[nm] then seen[nm]=true; out[#out+1]=nm end end end end end
    if #out==0 then local a=RS:FindFirstChild("Assets"); local j=a and a:FindFirstChild("Jersey"); if j then for _,c in ipairs(j:GetChildren()) do if not seen[c.Name] then seen[c.Name]=true; out[#out+1]=c.Name end end end end
    table.sort(out); if #out==0 then out={"DragonTuxedoJersey"} end; return out
end
local function applyJersey()
    if not JERSEY_ON then return end
    local ch=LP.Character; if not ch or not ch:FindFirstChild("UpperTorso") then return end
    local tools=RS:FindFirstChild("Tools"); local jm=tools and tools:FindFirstChild("Jersey"); if not jm then return end
    local ok,T=pcall(require,jm); if not ok or type(T)~="table" or not T.set then return end
    pcall(T.set,{Player=LP,Character=ch,Id=JERSEY,TeamName=nil})
end
local function applyMovement()
    local ch=LP.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if hum then pcall(function() hum.WalkSpeed=SPEED; hum.UseJumpPower=true; hum.JumpPower=JUMP; hum.HipHeight=HIP end) end
end
LP.CharacterAdded:Connect(function() task.wait(1); applyMovement() end)
task.spawn(function() while running do pcall(applyBallSkins) task.wait(1) end end)
task.spawn(function() while running do pcall(applyJersey) task.wait(2) end end)
local function openModal(title,items,onPick)
    local host=gethui and gethui() or game:GetService("CoreGui")
    local sg=Instance.new("ScreenGui"); sg.Name="LunarModal"; sg.ResetOnSpawn=false; sg.DisplayOrder=200; sg.Parent=host
    local bg=Instance.new("Frame"); bg.Size=UDim2.fromScale(1,1); bg.BackgroundColor3=Color3.new(0,0,0); bg.BackgroundTransparency=0.5; bg.BorderSizePixel=0; bg.Parent=sg
    local f=Instance.new("Frame"); f.Size=UDim2.fromOffset(300,400); f.Position=UDim2.fromScale(0.5,0.5); f.AnchorPoint=Vector2.new(0.5,0.5); f.BackgroundColor3=Color3.fromRGB(18,18,24); f.BorderSizePixel=0; f.Parent=bg
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,12)
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-50,0,30); t.Position=UDim2.fromOffset(14,6); t.BackgroundTransparency=1; t.Text=title; t.TextColor3=Color3.fromRGB(230,230,240); t.Font=Enum.Font.GothamBold; t.TextSize=14; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=f
    local xb=Instance.new("TextButton"); xb.Size=UDim2.fromOffset(26,26); xb.Position=UDim2.new(1,-34,0,7); xb.BackgroundColor3=Color3.fromRGB(60,40,46); xb.Text="x"; xb.TextColor3=Color3.fromRGB(240,200,200); xb.Font=Enum.Font.GothamBold; xb.Parent=f; Instance.new("UICorner",xb).CornerRadius=UDim.new(1,0); xb.Activated:Connect(function() sg:Destroy() end)
    local sc=Instance.new("ScrollingFrame"); sc.Size=UDim2.new(1,-20,1,-48); sc.Position=UDim2.fromOffset(10,40); sc.BackgroundTransparency=1; sc.BorderSizePixel=0; sc.ScrollBarThickness=4; sc.CanvasSize=UDim2.new(0,0,0,#items*36+10); sc.Parent=f
    for i,it in ipairs(items) do
        local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-6,0,30); b.Position=UDim2.fromOffset(0,(i-1)*36); b.BackgroundColor3=Color3.fromRGB(30,30,38); b.BorderSizePixel=0; b.Text="  "..it; b.TextXAlignment=Enum.TextXAlignment.Left; b.TextColor3=Color3.fromRGB(215,218,232); b.Font=Enum.Font.Gotham; b.TextSize=12; b.Parent=sc; Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
        b.Activated:Connect(function() pcall(onPick,it); sg:Destroy() end)
    end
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
Tball:Section({Title="Hitbox"})
Tball:Toggle({Title="Ativar Hitbox",Value=false,Callback=function(s) if s then Hitbox.enable() else Hitbox.disable() end end})
Tball:Slider({Title="Hitbox Tamanho",Step=1,Value={Min=1,Max=20,Default=5},Callback=function(v) Hitbox.setSize(v) end})
Tball:Slider({Title="Hitbox Transparencia",Step=0.05,Value={Min=0,Max=1,Default=0.35},Callback=function(v) Hitbox.setTransparency(v) end})
do local P={{"Vermelho",255,80,80},{"Azul",80,160,255},{"Verde",120,255,140},{"Amarelo",255,220,80},{"Roxo",200,120,255},{"Branco",255,255,255}}; for _,c in ipairs(P) do Tball:Button({Title="Hitbox · "..c[1],Color=Color3.fromRGB(c[2],c[3],c[4]),Callback=function() Hitbox.setColor(Color3.fromRGB(c[2],c[3],c[4])) end}) end end

local Tvis=Window:Tab({Title="VISUAL",Icon="solar:eye-bold"})
Tvis:Toggle({Title="Ball ESP",Value=false,Callback=function(s) CFG.ballesp=s end})
Tvis:Toggle({Title="Player Chams",Value=false,Callback=function(s) CFG.chams=s end})
Tvis:Section({Title="Skins"})
Tvis:Button({Title="Escolher Skin da Bola",Callback=function() openModal("Skin da Bola",getBallSkinList(),function(nm) BALLSKIN=nm; BALLCHANGER=true; applyBallSkins(); WindUI:Notify({Title="Skin",Content=nm,Duration=2}) end) end})
Tvis:Button({Title="Escolher Jersey",Callback=function() openModal("Jersey",getJerseyList(),function(nm) JERSEY=nm; WindUI:Notify({Title="Jersey",Content=nm,Duration=2}) end) end})
Tvis:Toggle({Title="Ativar Jersey",Value=false,Callback=function(s) JERSEY_ON=s; if s then applyJersey() end end})

local Tmis=Window:Tab({Title="MISC",Icon="solar:settings-bold"})
Tmis:Toggle({Title="Anti-AFK",Value=false,Callback=function(s) CFG.antiafk=s end})
Tmis:Button({Title="Status remotes",Callback=function() WindUI:Notify({Title="LUNAR",Content="BallService: "..tostring(BS~=nil).." | Interact: "..tostring(REM.Interact~=nil),Duration=5}) end})
Tmis:Button({Title="Unload",Color=Color3.fromRGB(150,50,50),Callback=function() running=false; BALLCHANGER=false; JERSEY_ON=false; pcall(function() Ghost.disable() end); pcall(function() Hitbox.disable() end); CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false;CFG.ballesp=false;CFG.chams=false; if ballHL then ballHL:Destroy() end; for _,hl in pairs(playerHL) do if hl then hl:Destroy() end end; Window:Destroy() end})

WindUI:Notify({Title="LUNAR · VBL",Content="Painel WindUI carregado",Duration=4})

local Ttools=Window:Tab({Title="Tools",Icon="solar:settings-bold"})
Ttools:Toggle({Title="Modo Ghost (noclip + flutuar)",Value=false,Callback=function(s) if s then Ghost.enable() else Ghost.disable() end end})
Ttools:Slider({Title="Velocidade",Step=1,Value={Min=16,Max=300,Default=16},Callback=function(v) SPEED=v; applyMovement() end})
Ttools:Slider({Title="Forca do pulo",Step=1,Value={Min=50,Max=300,Default=50},Callback=function(v) JUMP=v; applyMovement() end})
Ttools:Slider({Title="Altura (HipHeight)",Step=0.5,Value={Min=0,Max=10,Default=0},Callback=function(v) HIP=v; applyMovement() end})
Ttools:Button({Title="Reset movimento",Callback=function() SPEED=16; JUMP=50; HIP=0; applyMovement() end})
