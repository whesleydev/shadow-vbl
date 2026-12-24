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

-- ===== ADAPTADOR (lepoui -> WindUI) sobre a MESMA janela =====
local function __makeLib(OuterWindow)
    local Lib={}; local state={}
    function Lib:CreateWindow(cfg)
        local win={Options={}}; Lib._win=win
        function win:AddTab(info)
            local title=(info and info.Title) or "Tab"
            local ok,t=pcall(function() return OuterWindow:Tab({Title=title,Icon="solar:folder-bold"}) end)
            if not ok or not t then return end
            local tab={}
            function tab:AddSection(title,icon) pcall(function() t:Section({Title=tostring(title or "")}) end) end
            function tab:AddToggle(id,inf)
                inf=inf or {}; local v=inf.Default; if v==nil then v=false end; state[id]=v
                pcall(function() t:Toggle({Title=inf.Title or id,Value=v,Callback=function(s) state[id]=s; if inf.Callback then pcall(inf.Callback,s) end end}) end)
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            function tab:AddSlider(id,inf)
                inf=inf or {}; local v=inf.Default or inf.Min or 0; state[id]=v
                pcall(function() t:Slider({Title=inf.Title or id,Step=1,Value={Min=inf.Min or 0,Max=inf.Max or 100,Default=v},Callback=function(x) state[id]=x; if inf.Callback then pcall(inf.Callback,x) end end}) end)
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            function tab:AddDropdown(id,inf)
                inf=inf or {}; local vals=inf.Values or {}; local v=inf.Default or vals[1]; state[id]=v; local i=1
                pcall(function() t:Button({Title=tostring(inf.Title or id)..": "..tostring(v),Callback=function() if #vals>0 then i=i%#vals+1; state[id]=vals[i]; if inf.Callback then pcall(inf.Callback,vals[i]) end; WindUI:Notify({Title=inf.Title or id,Content=tostring(vals[i]),Duration=2}) end end}) end)
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            function tab:AddButton(inf)
                inf=inf or {}
                pcall(function() t:Button({Title=inf.Title or "Button",Callback=function() if inf.Callback then pcall(inf.Callback) end end}) end)
            end
            function tab:AddColorPicker(id,inf)
                inf=inf or {}; local cols={Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(120,255,140),Color3.fromRGB(255,220,80),Color3.fromRGB(200,120,255),Color3.fromRGB(255,255,255)}; state[id]=cols[1]
                for _,c in ipairs(cols) do pcall(function() t:Button({Title=tostring(inf.Title or id).." · cor",Color=c,Callback=function() state[id]=c; if inf.Callback then pcall(inf.Callback,c) end end}) end) end
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            function tab:AddKeybind(id,inf)
                inf=inf or {}; state[id]=inf.Default
                pcall(function() t:Button({Title=tostring(inf.Title or id).." (keybind)",Callback=function() WindUI:Notify({Title=inf.Title or id,Content="keybind fixo",Duration=2}) end}) end)
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            function tab:AddInput(id,inf)
                inf=inf or {}; local v=inf.Default or inf.Value or ""; state[id]=v
                pcall(function() t:Input({Title=inf.Title or id,Desc=inf.Description,Value=v,Placeholder=inf.Placeholder or "",Callback=function(txt) state[id]=txt; if inf.Callback then pcall(inf.Callback,txt) end end}) end)
                win.Options[id]={Set=function(val) state[id]=val; if inf.Callback then pcall(inf.Callback,val) end end,Get=function() return state[id] end}
            end
            return tab
        end
        return win
    end
    return Lib
end
local __LIB = __makeLib(Window)
local function __runShadow(__LIB)
-- BLOQUEIO DE REMOTES

local BlockedRemotes = {
    RequestBan = true,
    SetFlag = true,
    ProccessActionBypasses = true,
    ProcessActionBypasses = true,
    PlayerBanned = true,
    RequestPartyKick = true,
    BanPlayer = true,
    FlagPlayer = true,
    KickPlayer = true,
    ReportPlayer = true,
    ModerationAction = true,
    RequestKick = true,
    AntiCheat = true,
    Detect = true,
    Flag = true,
    Report = true,
    Punish = true,
    Suspect = true,
    SpeedCheck = true,
    FlyCheck = true,
    TeleportCheck = true,
    ValidationCheck = true,
    SecurityCheck = true,
}

local RemoteBlockActive = true

local function installRemoteBlock()
    if not (getrawmetatable and setreadonly and getnamecallmethod and newcclosure) then
        warn("[LEPO] Remote Block: executor sem suporte")
        return nil
    end
    local mt = getrawmetatable(game)
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)
    local newFn = newcclosure(function(self, ...)
        if not RemoteBlockActive then
            return oldNamecall(self, ...)
        end
        local method = getnamecallmethod()
        if method == "InvokeServer" or method == "FireServer" then
            local name = ""
            pcall(function() name = tostring(self.Name or "") end)
            if BlockedRemotes[name] then
                return nil
            end
        end
        return oldNamecall(self, ...)
    end)
    mt.__namecall = newFn
    setreadonly(mt, true)
    return newFn
end

local remoteBlockHook = installRemoteBlock()

task.spawn(function()
    while RemoteBlockActive do
        task.wait(2)
        pcall(function()
            if not remoteBlockHook then
                remoteBlockHook = installRemoteBlock()
            end
        end)
    end
end)

-- LEPO HUB Volleyball Legends - v1.5
-- Primeira Library: https://raw.githubusercontent.com/lekos2/LepoHubUI/refs/heads/main/LepoUInova.txt

local Lib = __LIB

local Window = Lib:CreateWindow({
    Title = "SHADOW",
    SubTitle = "Volleyball Legends - Shadow",
    Theme = "Dark",
--    Accent = Color3.fromRGB(193, 0, 255),
    Discord = false,
    Preview = true,
    Ambient = "particles",
    BorderFx = "flow",
    Preview = true,
    Scale = 1,
    ToggleKey = Enum.KeyCode.RightShift,
    AutoSave = "SHADOW",
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

getgenv().LEPO_G = getgenv().LEPO_G or {}
local G = getgenv().LEPO_G
getgenv().LEPO_HITBOX = getgenv().LEPO_HITBOX or {}

-- FARM SISTEMA

local AF = { enabled = false, interval = 0.01, lastCheck = 0, lastTouch = 0 }
local AF_RS = ReplicatedStorage
local AF_Player = Player
local AF_Cam = Camera
local AF_WS = Workspace

local function afGetRF(name)
    local ok, rf = pcall(function()
        return AF_RS.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService.RF[name]
    end)
    if ok and rf then return rf end
    return nil
end

local AF_CreateHitbox = afGetRF("CreateHitbox")
local AF_Interact = afGetRF("Interact")
local AF_UpdateTilt = afGetRF("UpdateTilt")

local function afIsVisible(gui)
    if not gui then return false end
    local pg = AF_Player:FindFirstChildOfClass("PlayerGui")
    while gui and gui ~= pg do
        if gui:IsA("GuiObject") and not gui.Visible then return false end
        if gui:IsA("ScreenGui") and not gui.Enabled then return false end
        gui = gui.Parent
    end
    return true
end

local function afFindUI(path)
    local pg = AF_Player:FindFirstChildOfClass("PlayerGui")
    if not pg then return nil end
    for seg in tostring(path):gmatch("[^%.]+") do
        pg = pg and pg:FindFirstChild(seg)
    end
    if pg and (pg:IsA("TextButton") or pg:IsA("ImageButton")) then
        return pg
    end
    return nil
end

local function afFireButton(btn)
    if not btn then return false end
    if type(getconnections) ~= "function" then return false end
    local ok, cons = pcall(getconnections, btn.Activated)
    if not ok or not cons then return false end
    for _, c in ipairs(cons) do
        if c.Fire then
            if pcall(function() c:Fire() end) then return true end
        end
    end
    return false
end

local function afFindPlayPad()
    local lobby = AF_WS:FindFirstChild("Volleyball Lobby")
    lobby = lobby and lobby:FindFirstChild("Interactables")
    lobby = lobby and lobby:FindFirstChild("PLAY")
    if not lobby then return nil end
    return lobby:FindFirstChild("Ring")
        or lobby:FindFirstChild("Glow")
        or lobby:FindFirstChildWhichIsA("BasePart", true)
end

local function afWalkTo(targetPos)
    local char = AF_Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum:MoveTo(targetPos)
end

local function afEmPartida()
    return AF_Player:GetAttribute("Gameplay_InGame") == true
end

local function afGetBall()
    for _, v in ipairs(AF_WS:GetDescendants()) do
        if typeof(v.Name) == "string" and v.Name:sub(1, 12) == "CLIENT_BALL_" then
            local part = v:IsA("BasePart") and v or v:FindFirstChildWhichIsA("BasePart", true)
            if part then
                local id = v:GetAttribute("ServerId")
                    or part:GetAttribute("ServerId")
                    or v:GetAttribute("Id")
                    or part:GetAttribute("Id")
                    or tonumber(v.Name:sub(13))
                if id then return part, id end
            end
        end
    end
    return nil, 0
end

local function afGetHRP()
    local c = AF_Player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function afGetTimestamp()
    local ok, t = pcall(function() return AF_WS:GetServerTimeNow() end)
    if ok and typeof(t) == "number" then return t end
    return tick()
end

local function afTick()
    if not AF.enabled then return end
    if os.clock() - AF.lastCheck < 1.2 then return end
    AF.lastCheck = os.clock()

    local backBtn = afFindUI("Interface.RoundOverStats.ReturnContainer.BackBtn")
    if afIsVisible(backBtn) then
        afFireButton(backBtn)
        return
    end

    local pg = AF_Player:FindFirstChildOfClass("PlayerGui")
    local interface = pg and pg:FindFirstChild("Interface")
    local teamSel = interface and interface:FindFirstChild("TeamSelection")

    if afIsVisible(teamSel) then
        local slot = nil
        for _, t in ipairs({"1", "2"}) do
            local teamHolder = teamSel:FindFirstChild(t)
            teamHolder = teamHolder and teamHolder:FindFirstChild("TeamHolder")
            if teamHolder then
                for _, child in ipairs(teamHolder:GetChildren()) do
                    if child:IsA("GuiButton") and afIsVisible(child) then
                        local un = child:FindFirstChild("Username")
                        local hs = child:FindFirstChild("Headshot")
                        local empty = (not un or tostring(un.Text) == "")
                            and (not hs or hs.Visible == false)
                        if empty then slot = child break end
                    end
                end
            end
            if slot then break end
        end
        if slot then
            afFireButton(slot)
            return
        end
        return
    end

    if AF_Player:GetAttribute("Gameplay_InGame") == true then
        return
    end

    local pad = afFindPlayPad()
    local char = AF_Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not pad or not root then return end

    local dist = (Vector3.new(pad.Position.X, root.Position.Y, pad.Position.Z) - root.Position)
        * Vector3.new(1, 0, 1)

    if dist.Magnitude > 4 then
        afWalkTo(pad.Position)
    else
        if (AF.lastTouch or 0) <= os.clock() then
            AF.lastTouch = os.clock() + 3
            if type(getconnections) == "function" then
                pcall(function()
                    for _, c in ipairs(getconnections(pad.Touched)) do
                        c:Fire(root)
                    end
                end)
            end
        end
    end
end

RunService.Heartbeat:Connect(function()
    if not AF.enabled then return end
    if not afEmPartida() then return end
    local ball = select(1, afGetBall())
    local hrp = afGetHRP()
    if ball and hrp then
        pcall(function() hrp.CFrame = ball.CFrame end)
    end
end)

task.spawn(function()
    while true do
        task.wait(AF.interval or 0.01)
        if AF.enabled then
            pcall(afTick)
            if afEmPartida() then
                local ball, bid = afGetBall()
                local hrp = afGetHRP()
                if ball and bid ~= 0 and AF_CreateHitbox and AF_Interact then
                    local look = AF_Cam and AF_Cam.CFrame.LookVector or Vector3.new(0, 0, -1)
                    local move = hrp and hrp.CFrame.LookVector or Vector3.zero
                    local tilt = Vector3.new(0, 1, 0)
                    local ts = afGetTimestamp()
                    local key = "Block" .. math.random(1000000, 9999999)

                    pcall(function()
                        AF_CreateHitbox:InvokeServer({
                            BallId = bid, Charge = 1, Key = key,
                            ClientTimestamp = ts, Move = "Block"
                        })
                    end)

                    pcall(function()
                        AF_Interact:InvokeServer({
                            Charge = 1, Move = "Block", SpecialCharge = 0,
                            TiltDirection = tilt, BallId = bid, MoveDirection = move,
                            Key = key, From = "Client", LookVector = look,
                            Timestamp = ts, ClientCanRunSpecial = false, CustomClient = {}
                        })
                    end)

                    if AF_UpdateTilt then
                        pcall(function() AF_UpdateTilt:InvokeServer(tilt) end)
                    end
                end
            end
        end
    end
end)

-- HITBOX SISTEMA

local Hitbox = getgenv().LEPO_HITBOX
Hitbox.Enabled = false
Hitbox.Size = 1
Hitbox.Transparency = 0.3
Hitbox.Key = Enum.KeyCode.H
Hitbox.ThemeColor = Color3.fromRGB(193, 0, 255)

local function ClearHitbox()
    for _, m in ipairs(Workspace:GetChildren()) do
        if m.Name:match("^CLIENT_BALL_") then
            local b = m:FindFirstChild("Ball.001")
            if b then b:Destroy() end
        end
    end
end

RunService.RenderStepped:Connect(function()
    if not Hitbox.Enabled then return end
    for _, m in ipairs(Workspace:GetChildren()) do
        if m.Name:match("^CLIENT_BALL_") then
            local r = m:FindFirstChildWhichIsA("BasePart", true)
            if r then
                local b = m:FindFirstChild("Ball.001") or Instance.new("Part", m)
                b.Name = "Ball.001"
                b.Shape = Enum.PartType.Ball
                b.Anchored = true
                b.CanCollide = false
                b.Material = Enum.Material.ForceField
                b.Transparency = Hitbox.Transparency
                b.Size = Vector3.new(2, 2, 2) * Hitbox.Size
                b.Color = Hitbox.ThemeColor
                b.CFrame = r.CFrame
            end
        end
    end
end)

-- NEWS PAGE

local FarmTab = Window:AddTab({
    Title = "Farm",
    Icon = "sun",
    Description = "Farms automáticos."
})


FarmTab:AddSection("AUTO FARM", "sun")

FarmTab:AddToggle("farmEn", {
    Title = "Auto Farm XP",
    Description = "Entra na partida e farma XP.",
    Icon = "sun",
    Default = false,
    Callback = function(v)
        AF.enabled = v
    end
})

FarmTab:AddSlider("farmCooldown", {
    Title = "Cooldown",
    Description = "Cooldown entre ações (menor = mais rápido).",
    Icon = "clock",
    Min = 1,
    Max = 5,
    Default = 1,
    Rounding = 0,
    Suffix = " x0.01s",
    Callback = function(v)
        AF.interval = v / 100
    end
})

-- HITBOX PAGE

local HitboxTab = Window:AddTab({
    Title = "Hitbox",
    Icon = "crosshair",
    Description = "Ativação, tamanho e tecla."
})


HitboxTab:AddSection("HITBOX", "crosshair")

HitboxTab:AddToggle("hitboxEn", {
    Title = "Ativar Hitbox",
    Description = "Liga ou desliga a Hitbox.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v)
        Hitbox.Enabled = v
        if not v then ClearHitbox() end
    end
})

HitboxTab:AddKeybind("hitboxKey", {
    Title = "Hitbox Toggle (Keybind)",
    Description = "Key pra ligar/desligar a Hitbox.",
    Icon = "key",
    Default = Enum.KeyCode.H,
    Callback = function()
        Hitbox.Enabled = not Hitbox.Enabled
        if not Hitbox.Enabled then ClearHitbox() end
        if Window.Options["hitboxEn"] then
            Window.Options["hitboxEn"].Set(Hitbox.Enabled, true)
        end
    end,
    ChangedCallback = function(key)
        Hitbox.Key = key
    end
})

HitboxTab:AddSlider("hitboxSize", {
    Title = "Tamanho da Hitbox",
    Description = "Deslize de 0 até 80.",
    Icon = "ruler",
    Min = 0,
    Max = 80,
    Default = 1,
    Rounding = 0,
    Suffix = "",
    Callback = function(v)
        Hitbox.Size = v
    end
})

HitboxTab:AddSlider("hitboxTransparency", {
    Title = "Transparência da Hitbox",
    Description = "Deslize de 0 até 100.",
    Icon = "eye",
    Min = 0,
    Max = 100,
    Default = 30,
    Rounding = 0,
    Suffix = "%",
    Callback = function(v)
        Hitbox.Transparency = v / 100
    end
})

HitboxTab:AddColorPicker("hitboxColor", {
    Title = "Cor da Hitbox",
    Description = "Muda a cor da hitbox.",
    Icon = "palette",
    Default = Color3.fromRGB(193, 0, 255),
    Callback = function(color)
        Hitbox.ThemeColor = color
    end
})

-- SPIN SISTEMA

G.autoSpin = false
G.autoAbilitySpin = false
G.styleSpinType = "Normal"
G.abilitySpinType = "Normal"
G.targetStyle = nil
G.targetAbility = nil
G.AutoRollback = { enabled = false, targetStyle = nil, targetAbility = nil, running = false }
G.luckyCache = { value = nil, stamp = 0 }
G.luckyAbilityCache = { value = nil, stamp = 0 }

local STYLE_LIST = {
    "Ronin", "Hidari", "Jinko", "Timeskip Hinto", "Timeskip Kyamo",
    "Akuto", "Taichou", "Sanju", "Mikage", "Kazana", "Timeskip Okazu",
    "Kisuki", "Bakuri", "Kyamo", "Okazu", "Hirakumi",
    "Kozai", "Azmei", "Uchikai", "Yokai", "Yogan",
    "Sazuroku", "Kyoshin", "Yomosuke", "Oyatsu", "Tsuchiro",
    "Imaezi", "Tonkura", "Ninyoku", "Hinto", "Hakochi", "Yakisukai", "Sagumi", "Koshoti"
}

local ABILITY_LIST = {
    "Shield Breaker", "Magnetic Pull", "Lead Feet", "Extra Touch", "Godly",
    "Redirection Jump", "Curve Spike", "Divine Strength", "Legendary",
    "Steel Block", "Zero Gravity Set", "Rare", "Boom Jump", "Moonball",
    "Common", "Super Sprint", "Team Spirit", "Rolling Thunder"
}

local RB_STYLE_LIST = { "(Nenhum)" }
for _, v in ipairs(STYLE_LIST) do table.insert(RB_STYLE_LIST, v) end

local RB_ABILITY_LIST = { "(Nenhuma)" }
for _, v in ipairs(ABILITY_LIST) do table.insert(RB_ABILITY_LIST, v) end

local function readCurrentStyle()
    local ok, txt = pcall(function() return Player.PlayerGui.Interface.Lobby.Styles.TopPanel.DisplayName.Text end)
    return ok and txt or nil
end

local function readCurrentAbility()
    local ok, txt = pcall(function() return Player.PlayerGui.Interface.Lobby.Abilities.TopPanel.DisplayName.Text end)
    return ok and txt or nil
end

local function readLuckyCount()
    local now = os.clock()
    if now - (G.luckyCache and G.luckyCache.stamp or 0) < 0.3 and G.luckyCache and G.luckyCache.value ~= nil then
        return G.luckyCache.value
    end
    G.luckyCache = G.luckyCache or { value = nil, stamp = 0 }
    for _, name in ipairs({ "LuckySpins", "LuckySpin", "Lucky", "Luckys" }) do
        local n = tonumber(Player:GetAttribute(name))
        if n then G.luckyCache = { value = n, stamp = now } return n end
    end
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        for _, name in ipairs({ "LuckySpins", "LuckySpin", "Lucky", "Luckys" }) do
            local obj = ls:FindFirstChild(name)
            if obj and tonumber(obj.Value) then
                local n = tonumber(obj.Value)
                G.luckyCache = { value = n, stamp = now }
                return n
            end
        end
    end
    local pg = Player:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local hasBuyButton = false
    for _, obj in ipairs(pg:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local txt = obj.Text or ""
            local upper = string.upper(txt)
            local num = string.match(txt, "[Ll][Uu][Cc][Kk][Yy]%s+[Ss][Pp][Ii][Nn][Ss]%s*%-%s*(%d+)")
            if num then
                local n = tonumber(num)
                G.luckyCache = { value = n, stamp = now }
                return n
            end
            if string.find(upper, "BUY LUCKY SPINS", 1, true) then hasBuyButton = true end
        end
    end
    if hasBuyButton then G.luckyCache = { value = 0, stamp = now } return 0 end
    return nil
end

local function readLuckyAbilityCount()
    local now = os.clock()
    if now - (G.luckyAbilityCache and G.luckyAbilityCache.stamp or 0) < 0.3 and G.luckyAbilityCache and G.luckyAbilityCache.value ~= nil then
        return G.luckyAbilityCache.value
    end
    G.luckyAbilityCache = G.luckyAbilityCache or { value = nil, stamp = 0 }
    for _, name in ipairs({ "LuckyAbilitySpins", "LuckyAbilitySpin", "LuckyAbilities" }) do
        local n = tonumber(Player:GetAttribute(name))
        if n then G.luckyAbilityCache = { value = n, stamp = now } return n end
    end
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        for _, name in ipairs({ "LuckyAbilitySpins", "LuckyAbilitySpin", "LuckyAbilities" }) do
            local obj = ls:FindFirstChild(name)
            if obj and tonumber(obj.Value) then
                local n = tonumber(obj.Value)
                G.luckyAbilityCache = { value = n, stamp = now }
                return n
            end
        end
    end
    local pg = Player:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local hasBuyButton = false
    for _, obj in ipairs(pg:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local txt = obj.Text or ""
            local upper = string.upper(txt)
            local num = string.match(txt, "[Ll][Uu][Cc][Kk][Yy]%s+[Aa][Bb][Ii][Ll][Ii][Tt][Yy]%s+[Ss][Pp][Ii][Nn][Ss]%s*%-%s*(%d+)")
            if num then
                local n = tonumber(num)
                G.luckyAbilityCache = { value = n, stamp = now }
                return n
            end
            if string.find(upper, "BUY LUCKY ABILITY SPINS", 1, true) then hasBuyButton = true end
        end
    end
    if hasBuyButton then G.luckyAbilityCache = { value = 0, stamp = now } return 0 end
    return nil
end

local function doSpin(useLucky)
    local StyleService = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.StyleService
    if not StyleService then return false end
    local RF = StyleService:FindFirstChild("RF")
    if not RF then return false end
    local Roll = RF:FindFirstChild("Roll")
    if not Roll then return false end
    local ok = pcall(function() Roll:InvokeServer(useLucky and true or false) end)
    if not ok then pcall(function() Roll:InvokeServer({ Lucky = useLucky }) end) end
    return true
end

local function doAbilitySpin(useLucky)
    local AbilityService = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.AbilityService
    if not AbilityService then return false end
    local RF = AbilityService:FindFirstChild("RF")
    if not RF then return false end
    local Roll = RF:FindFirstChild("Roll")
    if not Roll then return false end
    local ok = pcall(function() Roll:InvokeServer(useLucky and true or false) end)
    if not ok then pcall(function() Roll:InvokeServer({ Lucky = useLucky }) end) end
    return true
end

local function matchesTarget(current, target)
    if not current or not target or target == "" then return false end
    return string.lower(tostring(current)) == string.lower(tostring(target))
end

local function startAutoSpin()
    task.spawn(function()
        while G.autoSpin do
            local cur = readCurrentStyle()
            if cur == G.targetStyle then G.autoSpin = false break end
            doSpin(G.styleSpinType == "Lucky")
            task.wait(0.1)
        end
    end)
end

local function startAutoAbilitySpin()
    task.spawn(function()
        while G.autoAbilitySpin do
            local cur = readCurrentAbility()
            if cur == G.targetAbility then G.autoAbilitySpin = false break end
            doAbilitySpin(G.abilitySpinType == "Lucky")
            task.wait(0.1)
        end
    end)
end

local function triggerDataRollback()
    local R = ReplicatedStorage:WaitForChild("Packages"):WaitForChild("_Index")
        :WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit")
        :WaitForChild("Services"):WaitForChild("SettingsService")
        :WaitForChild("RF"):WaitForChild("UpdateKeybind")
    pcall(function() R:InvokeServer("MouseButton1", true, "Spike\xE2\x80\x8B\x8F") end)
    task.wait(0.2)
    TeleportService:Teleport(game.PlaceId)
end

local function startAutoRollback()
    if G.AutoRollback and G.AutoRollback.running then return end
    G.AutoRollback = G.AutoRollback or { enabled = false, targetStyle = nil, targetAbility = nil, running = false }
    G.AutoRollback.running = true
    G.luckyCache = { value = nil, stamp = 0 }
    G.luckyAbilityCache = { value = nil, stamp = 0 }

    local function finishStop()
        G.AutoRollback.enabled = false
        G.AutoRollback.running = false
    end

    local function triggerRB()
        G.AutoRollback.running = false
        G.AutoRollback.enabled = false
        task.wait(0.4)
        triggerDataRollback()
    end

    task.spawn(function()
        local targetStyle = G.AutoRollback.targetStyle
        local targetAbility = G.AutoRollback.targetAbility
        local wantStyle = targetStyle and targetStyle ~= "" and targetStyle ~= "(Nenhum)"
        local wantAbility = targetAbility and targetAbility ~= "" and targetAbility ~= "(Nenhuma)"
        if not wantStyle and not wantAbility then finishStop() return end

        if wantStyle then
            local cur = readCurrentStyle()
            if not matchesTarget(cur, targetStyle) then
                local safety = 0
                while G.AutoRollback.enabled and safety < 500 do
                    safety = safety + 1
                    cur = readCurrentStyle()
                    if matchesTarget(cur, targetStyle) then break end
                    local luckies = readLuckyCount()
                    if luckies ~= nil and luckies <= 0 then triggerRB() return end
                    doSpin(true)
                    task.wait(0.5)
                end
            end
            if not G.AutoRollback.enabled then finishStop() return end
            if not wantAbility then finishStop() return end
        end

        if wantAbility and G.AutoRollback.enabled then
            local cur2 = readCurrentAbility()
            if not matchesTarget(cur2, targetAbility) then
                local safety = 0
                while G.AutoRollback.enabled and safety < 500 do
                    safety = safety + 1
                    cur2 = readCurrentAbility()
                    if matchesTarget(cur2, targetAbility) then break end
                    local luckies = readLuckyAbilityCount()
                    if luckies ~= nil and luckies <= 0 then triggerRB() return end
                    doAbilitySpin(true)
                    task.wait(0.5)
                end
            end
        end
        finishStop()
    end)
end

-- SPIN PAGE

local SpinTab = Window:AddTab({
    Title = "Spin",
    Icon = "coin",
    Description = "Auto Spin, estilo, habilidade e rollback."
})


SpinTab:AddSection("AUTO STYLE SPIN", "globe")

SpinTab:AddToggle("autoStyleSpin", {
    Title = "Auto Style Spin",
    Description = "Gira até pegar o estilo alvo.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.autoSpin = v

        if v then
            if not G.targetStyle then
                G.autoSpin = false
                if Window.Options["autoStyleSpin"] then
                    Window.Options["autoStyleSpin"].Set(false, true)
                end
                return
            end
            startAutoSpin()
        end
    end
})

SpinTab:AddDropdown("styleSpinType", {
    Title = "Tipo de Spin",
    Description = "Normal ou Lucky.",
    Icon = "coin",
    Values = { "Normal", "Lucky" },
    Default = "Normal",
    Callback = function(v)
        G.styleSpinType = v
    end
})

SpinTab:AddDropdown("styleTarget", {
    Title = "Estilo Alvo",
    Description = "Qual estilo você quer.",
    Icon = "crosshair",
    Values = STYLE_LIST,
    Default = nil,
    Callback = function(v)
        G.targetStyle = v
    end
})

SpinTab:AddSection("AUTO ABILITY SPIN", "bolt")

SpinTab:AddToggle("autoAbilitySpin", {
    Title = "Auto Ability Spin",
    Description = "Gira até pegar a habilidade alvo.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.autoAbilitySpin = v

        if v then
            if not G.targetAbility then
                G.autoAbilitySpin = false
                if Window.Options["autoAbilitySpin"] then
                    Window.Options["autoAbilitySpin"].Set(false, true)
                end
                return
            end
            startAutoAbilitySpin()
        end
    end
})

SpinTab:AddDropdown("abilitySpinType", {
    Title = "Tipo de Spin",
    Description = "Normal ou Lucky.",
    Icon = "coin",
    Values = { "Normal", "Lucky" },
    Default = "Normal",
    Callback = function(v)
        G.abilitySpinType = v
    end
})

SpinTab:AddDropdown("abilityTarget", {
    Title = "Habilidade Alvo",
    Description = "Qual habilidade você quer.",
    Icon = "crosshair",
    Values = ABILITY_LIST,
    Default = nil,
    Callback = function(v)
        G.targetAbility = v
    end
})

SpinTab:AddSection("AUTO ROLLBACK", "thunder")

SpinTab:AddDropdown("rbStyle", {
    Title = "Rollback Style Alvo",
    Description = "Estilo que você quer no rollback.",
    Icon = "crosshair",
    Values = RB_STYLE_LIST,
    Default = "(Nenhum)",
    Callback = function(v)
        if v == "(Nenhum)" then
            G.AutoRollback.targetStyle = nil
        else
            G.AutoRollback.targetStyle = v
        end
    end
})

SpinTab:AddDropdown("rbAbility", {
    Title = "Rollback Ability Alvo",
    Description = "Habilidade que você quer no rollback.",
    Icon = "crosshair",
    Values = RB_ABILITY_LIST,
    Default = "(Nenhuma)",
    Callback = function(v)
        if v == "(Nenhuma)" then
            G.AutoRollback.targetAbility = nil
        else
            G.AutoRollback.targetAbility = v
        end
    end
})

SpinTab:AddToggle("autoRollback", {
    Title = "Auto Rollback",
    Description = "Gira até pegar o alvo e teleporta se acabar lucky.",
    Icon = "thunder",
    Default = false,
    Callback = function(v)
        G.AutoRollback = G.AutoRollback or {
            enabled = false,
            targetStyle = nil,
            targetAbility = nil,
            running = false
        }
        G.AutoRollback.enabled = v

        if v then
            if not G.AutoRollback.targetStyle and not G.AutoRollback.targetAbility then
                G.AutoRollback.enabled = false
                if Window.Options["autoRollback"] then
                    Window.Options["autoRollback"].Set(false, true)
                end
                return
            end
            startAutoRollback()
        else
            G.AutoRollback.running = false
        end
    end
})

SpinTab:AddSection("MANUAL", "trash")

SpinTab:AddButton({
    Title = "Data Rollback (Manual)",
    Description = "Volta absolutamente tudo — estilo, habilidade, nível, tudo.",
    Icon = "trash",
    ButtonText = "Executar",
    Variant = "ghost",
    Callback = function()
        triggerDataRollback()
    end
})

-- MOVE SISTEMA

local _GP_RS = ReplicatedStorage
local _GP_WS = Workspace
local _GP_UIS = UserInputService
local _GP_RUN = RunService
local _GP_PLR = Players
local _GP_LP = Player
local _GP_CAM = Camera
local _GP_CS = CollectionService
local _GP_TS = TweenService

local _GP_BALL, _GP_DOMOVE, _GP_SERVE, _GP_EFFECTS, _GP_ANIM
pcall(function()
    _GP_BALL = _GP_RS.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService
    _GP_DOMOVE = _GP_BALL.RE.DoMove
    _GP_SERVE = _GP_RS.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.GameService.RF.Serve
    _GP_EFFECTS = _GP_BALL.RE.Effects
end)
pcall(function()
    _GP_ANIM = require(ReplicatedFirst.Controllers.AnimationController)
end)

local LHUI = getgenv().LEPO_LHUI or {}
getgenv().LEPO_LHUI = LHUI
LHUI.CameraJump = false
LHUI.SpikeCamera = false
LHUI.Desync = false
LHUI.AutoTilt = false
LHUI.ESPEnabled = false
LHUI.ESPNeon = false
LHUI.ESPLineSize = 10
LHUI.BallTrajectory = false
LHUI.BallMarker = false
LHUI.BallMarkerTime = true
LHUI.BallHorizon = 4

G.redirectSpike = false
G.redirectInstalled = false
G.sanjuTilt = false
G.sanjuInstalled = false
G.fakeSpike = false
G.autoCorner = { enabled = false, side = "Auto", reach = "All", drift = Vector3.zero, steer = nil, aimed = false, installAimed = false }
G.autoCounter = { enabled = false, move = "Auto", netRange = 9, lateral = 14, reach = 16, delay = 0.05, cooldown = 0.5, autoJump = true, firing = false, lastFire = 0 }
G.autoSet = { enabled = false, mode = "Nearest", lookVector = nil, direction = nil, tilt = nil, connection = nil, fireKey = Enum.KeyCode.F }
G.aimSet = { enabled = false, mode = "Nearest", direction = nil, targetName = nil, connection = nil, hooked = false, fireKey = Enum.KeyCode.V }

local function gpGetNearestBall()
    local nearest, dist = nil, math.huge
    local c = _GP_LP.Character
    if not c then return nil, nil end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return nil, nil end
    for _, m in ipairs(_GP_WS:GetChildren()) do
        if m:IsA("Model") and m.Name:match("^CLIENT_BALL_%d+$") then
            for _, p in ipairs(m:GetDescendants()) do
                if p:IsA("BasePart") then
                    local d = (p.Position - r.Position).Magnitude
                    if d < dist then dist = d nearest = p end
                    break
                end
            end
        end
    end
    return nearest, dist
end

local function gpEnableRedirect()
    G.redirectSpike = true
    if G.redirectInstalled then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        local a = { ... }
        if self == _GP_BALL.RF.Interact and m == "InvokeServer" then
            local d = a[1]
            if type(d) == "table" and d.Move == "Spike" and G.redirectSpike then
                local dir = _GP_CAM.CFrame.LookVector
                d.LookVector = dir
                d.Direction = dir
            end
            return old(self, d)
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
    G.redirectInstalled = true
end
local function gpDisableRedirect() G.redirectSpike = false end

local function gpEnableSanju()
    G.sanjuTilt = true
    if G.sanjuInstalled then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        local a = { ... }
        if self == _GP_BALL.RF.Interact and m == "InvokeServer" then
            local d = a[1]
            if type(d) == "table" and d.Move == "Spike" and G.sanjuTilt then
                if d.TiltDirection and d.LookVector then
                    local td = d.TiltDirection
                    if math.abs(td.X) > 0.01 or math.abs(td.Z) > 0.01 then
                        local lk = d.LookVector
                        local b = Vector3.new(td.X, 0, td.Z)
                        d.LookVector = Vector3.new(lk.X + b.X * 0.3, lk.Y, lk.Z + b.Z * 0.3).Unit
                        d.TiltDirection = Vector3.new(td.X * 1.35, td.Y, td.Z * 1.35)
                    end
                end
            end
            return old(self, d)
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
    G.sanjuInstalled = true
end
local function gpDisableSanju() G.sanjuTilt = false end

local function gpFireNewSpike()
    if firesignal and _GP_DOMOVE then
        local aimDir = _GP_CAM.CFrame.LookVector
        pcall(firesignal, _GP_DOMOVE.OnClientEvent, "Spike", false, false, aimDir)
    end
end

local function onJumpRequest()
    local char = _GP_LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end
    if G.fakeSpike then
        if _GP_ANIM and _GP_ANIM.PlayAnimation then
            hum.Jump = true
            _GP_ANIM:PlayAnimation("SpikeJump")
            task.delay(0.28, function() _GP_ANIM:PlayAnimation("Spike") end)
        else
            hum.Jump = true
        end
    end
    if LHUI.CameraJump and _GP_CAM then
        task.defer(function()
            task.wait(0.03)
            local dir = Vector3.new(_GP_CAM.CFrame.LookVector.X, 0, _GP_CAM.CFrame.LookVector.Z)
            if dir.Magnitude > 0 then
                hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + dir.Unit)
                hum.AutoRotate = false
            end
        end)
    end
end
_GP_UIS.JumpRequest:Connect(onJumpRequest)

local spikeCameraEnabled = false
local olharConexao = nil

local function atualizarSpikeCamera()
    if not spikeCameraEnabled then return end
    local char = _GP_LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end
    pcall(function()
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.Jumping or st == Enum.HumanoidStateType.Freefall then
            local cl = _GP_CAM.CFrame.LookVector
            local dh = Vector3.new(-cl.X, 0, -cl.Z)
            if dh.Magnitude > 0 then
                hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.atan2(dh.X, dh.Z), 0)
            end
        end
    end)
end
local function iniciarSpikeCamera()
    if olharConexao then olharConexao:Disconnect() end
    olharConexao = _GP_RUN.RenderStepped:Connect(atualizarSpikeCamera)
end
local function pararSpikeCamera()
    if olharConexao then olharConexao:Disconnect() olharConexao = nil end
end

local autoTiltEnabled = false
_GP_RUN.RenderStepped:Connect(function()
    if not autoTiltEnabled then return end
    local char = _GP_LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local estado = hum:GetState()
    local noAr = (estado == Enum.HumanoidStateType.Jumping or estado == Enum.HumanoidStateType.Freefall)
    if noAr then
        local look = _GP_CAM.CFrame.LookVector
        local moveDir = Vector3.new(look.X, 0, look.Z).Unit
        if moveDir.Magnitude > 0 then hum:Move(moveDir, false) end
    end
end)

local desyncEnabled = false
local desyncConnection = nil

local function enableDesync()
    if desyncConnection then return end
    local doMove = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService.RE.DoMove
    desyncConnection = UserInputService.JumpRequest:Connect(function()
        if desyncEnabled then
            task.wait(0.03)
            if firesignal then firesignal(doMove.OnClientEvent, "Spike", false, false) end
        end
    end)
    desyncEnabled = true
end
local function disableDesync()
    if desyncConnection then desyncConnection:Disconnect() desyncConnection = nil end
    desyncEnabled = false
end

local AC = G.autoCorner
AC.physics = function()
    local ok, mod = pcall(require, _GP_RS.Common.Physics)
    return ok and mod or nil
end
AC.bounds = function()
    local phy = AC.physics()
    if phy and phy._getCourtlines then
        local ok, lines = pcall(phy._getCourtlines)
        if ok and lines and lines:IsA("BasePart") then
            return lines.Position, lines.Size * 0.5, lines.Position.Y
        end
    end
    local map = _GP_WS:FindFirstChild("Map")
    local court = map and map:FindFirstChild("Court")
    if court then
        return court.Position, court.Size * 0.5 - Vector3.new(1, 0, 1), court.Position.Y + court.Size.Y * 0.5
    end
    return nil
end
AC.trackBall = function(part, prevPos, dt)
    if dt <= 0 then return end
    AC.drift = (part.Position - prevPos) / dt
end
AC.origin = function()
    local ball = gpGetNearestBall()
    local c = _GP_LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not ball then return root and root.Position or Vector3.zero end
    local drift = AC.drift
    if not root or typeof(drift) ~= "Vector3" or drift.Magnitude < 1 then return ball.Position end
    local gap = ball.Position - root.Position
    local closing = drift - root.AssemblyLinearVelocity
    local speed = closing:Dot(closing)
    if speed < 1 then return ball.Position end
    local reach = math.clamp(-gap:Dot(closing) / speed, 0, 0.45)
    return ball.Position + drift * reach
end

local function gpCornerPoint()
    local c = _GP_LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local centre, half, surfaceY = AC.bounds()
    if not root or not centre then return nil end
    local halfX = math.max(half.X - 2, 1)
    local halfZ = math.max(half.Z - 2, 1)
    local map = _GP_WS:FindFirstChild("Map")
    local collide = map and map:FindFirstChild("BallCollideOnly")
    local net = collide and collide:FindFirstChild("Net")
    local netZ = net and net.Position.Z or centre.Z
    local idx = _GP_LP.Team and _GP_LP.Team:GetAttribute("Index")
    local sign
    if idx == 1 then sign = 1 elseif idx == 2 then sign = -1
    else sign = (root.Position.Z < netZ) and 1 or -1 end
    local deepZ = centre.Z + sign * halfZ
    local leftX = centre.X + sign * halfX
    local rightX = centre.X - sign * halfX
    local pivot = AC.origin()
    local standoff = math.abs(root.Position.Z - netZ)
    local hugging = 1 - math.clamp(standoff / (half.Z / 3), 0, 1)
    AC.lean = hugging
    local shortZ = centre.Z + sign * halfZ * 0.3
    local reach = AC.reach
    local wantsNear = reach == "Nearest" or (reach ~= "Back" and hugging > 0)
    local side = AC.side
    if side == "Left" then return Vector3.new(leftX, surfaceY, wantsNear and shortZ or deepZ)
    elseif side == "Right" then return Vector3.new(rightX, surfaceY, wantsNear and shortZ or deepZ) end
    local corners = {}
    if reach ~= "Nearest" then
        corners[#corners + 1] = { at = Vector3.new(leftX, surfaceY, deepZ), reward = 0 }
        corners[#corners + 1] = { at = Vector3.new(rightX, surfaceY, deepZ), reward = 0 }
    end
    if wantsNear then
        corners[#corners + 1] = { at = Vector3.new(leftX, surfaceY, shortZ), reward = 0.45 * hugging }
        corners[#corners + 1] = { at = Vector3.new(rightX, surfaceY, shortZ), reward = 0.45 * hugging }
    end
    if #corners == 0 then return Vector3.new(leftX, surfaceY, deepZ) end
    local heading = _GP_CAM and _GP_CAM.CFrame.LookVector or root.CFrame.LookVector
    heading = Vector3.new(heading.X, 0, heading.Z)
    if heading.Magnitude < 0.01 then return corners[1].at end
    heading = heading.Unit
    local aligned = {}
    for _, cc in ipairs(corners) do
        local line = Vector3.new(cc.at.X - pivot.X, 0, cc.at.Z - pivot.Z)
        if line.Magnitude > 0.01 then
            aligned[#aligned + 1] = { spot = cc.at, dot = line.Unit:Dot(heading), reward = cc.reward }
        end
    end
    if #aligned == 0 then return corners[1].at end
    local pick
    for _, e in ipairs(aligned) do if not pick or e.dot > pick.dot then pick = e end end
    local wanted = pick.spot.X >= centre.X
    local best
    for _, e in ipairs(aligned) do
        if (e.spot.X >= centre.X) == wanted then
            if not best or e.reward > (best.score or 0) then best = { spot = e.spot, score = e.reward } end
        end
    end
    return best and best.spot or pick.spot
end

AC.facing = function()
    local spot = gpCornerPoint()
    if not spot then return nil end
    local pivot = AC.origin()
    local flat = Vector3.new(spot.X - pivot.X, 0, spot.Z - pivot.Z)
    local root = _GP_LP.Character and _GP_LP.Character:FindFirstChild("HumanoidRootPart")
    if root then
        local map = _GP_WS:FindFirstChild("Map")
        local collide = map and map:FindFirstChild("BallCollideOnly")
        local net = collide and collide:FindFirstChild("Net")
        local netZ = net and net.Position.Z
        if netZ then
            local sign = (netZ < root.Position.Z) and 1 or -1
            if flat.Z * sign >= 0 then flat = Vector3.new(spot.X - root.Position.X, 0, spot.Z - root.Position.Z) end
            if flat.Z * sign >= 0 then flat = Vector3.new(flat.X, 0, -sign * math.max(math.abs(flat.Z), 1)) end
        end
    end
    if flat.Magnitude < 0.01 then return nil end
    return flat.Unit
end

AC.installAimed = function()
    if AC.aimed then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        if self == _GP_BALL.RF.Interact and m == "InvokeServer" then
            local d = (...)
            if AC.enabled and type(d) == "table" and (d.Move == "Spike" or d.Move == "ServeSpike") then
                local steer = AC.steer
                if typeof(steer) == "Vector3" then
                    local flat = Vector3.new(steer.X, 0, steer.Z)
                    if flat.Magnitude > 0.01 then
                        flat = flat.Unit
                        local aim = (flat - Vector3.new(0, 0.35, 0)).Unit
                        d.LookVector = aim
                        d.Direction = aim
                    end
                end
            end
            return old(self, d)
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
    AC.aimed = true
end

_GP_UIS.JumpRequest:Connect(function()
    if not AC.enabled then return end
    local c = _GP_LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local ball = gpGetNearestBall()
    local prevPos = ball and ball.Position
    local t0 = os.clock()
    task.defer(function()
        task.wait(0.03)
        if ball and prevPos and ball.Parent then AC.trackBall(ball, prevPos, os.clock() - t0) end
        local steer = AC.facing()
        if steer and steer.Magnitude > 0 then
            AC.steer = steer
            root.CFrame = CFrame.lookAt(root.Position, root.Position + steer.Unit)
        end
    end)
end)

local acSeen = { ball = nil, last = nil, stamp = 0 }
_GP_RUN.RenderStepped:Connect(function()
    if not AC.enabled then return end
    local ball = gpGetNearestBall()
    if not ball then return end
    local now = os.clock()
    if acSeen.ball == ball and acSeen.last and now > acSeen.stamp then
        AC.drift = (ball.Position - acSeen.last) / (now - acSeen.stamp)
    end
    acSeen.ball = ball acSeen.last = ball.Position acSeen.stamp = now
end)

local CTR = G.autoCounter
local function ctrAutoRange()
    local map = _GP_WS:FindFirstChild("Map")
    local court = map and map:FindFirstChild("Court")
    if court then
        local size = court.Size
        -- Aumentei a área para pegar a bola vindo de qualquer canto
        CTR.netRange = size.Z * 0.8 
        CTR.lateral = size.X * 0.9
        CTR.reach = math.max(size.Z * 0.7, 25)
    else
        CTR.netRange = 20
        CTR.lateral = 25
        CTR.reach = 25
    end
end
local function ctrGetNet()
    local t = _GP_CS:GetTagged("Net")[1]
    if t and t:IsA("BasePart") then return t end
    local map = _GP_WS:FindFirstChild("Map")
    local collide = map and map:FindFirstChild("BallCollideOnly")
    return collide and collide:FindFirstChild("Net")
end
local function ctrOwnSide(root, netZ)
    local idx = _GP_LP.Team and _GP_LP.Team:GetAttribute("Index")
    if idx == 1 then return -1 elseif idx == 2 then return 1 end
    return (root.Position.Z >= netZ) and 1 or -1
end
local function ctrFindThreat(root, net)
    local netZ = net.Position.Z
    local netTop = net.Position.Y + net.Size.Y * 0.5
    local side = ctrOwnSide(root, netZ)
    local myGap = (root.Position.Z - netZ) * side
    if myGap < 0 or myGap > CTR.netRange then return nil end
    local ball = gpGetNearestBall()
    if not ball then return nil end
    if ball.Position.Y < netTop - 3 then return nil end
    if math.abs(ball.Position.Z - netZ) > CTR.netRange + 6 then return nil end
    if math.abs(ball.Position.X - root.Position.X) > CTR.lateral then return nil end
    for _, p in ipairs(_GP_PLR:GetPlayers()) do
        local hostile = p ~= _GP_LP and (_GP_LP.Team == nil or p.Team ~= _GP_LP.Team)
        if hostile then
            local cc = p.Character
            local eR = cc and cc:FindFirstChild("HumanoidRootPart")
            if eR and cc:GetAttribute("Jumping") then
                local eG = (eR.Position.Z - netZ) * side
                if eG < 0 and -eG <= CTR.netRange + 4
                    and (ball.Position - eR.Position).Magnitude <= CTR.reach
                    and math.abs(eR.Position.X - root.Position.X) <= CTR.lateral then
                    return ball, netZ, side
                end
            end
        end
    end
    return nil
end
local function ctrPickMove(ball, netZ, side)
    if CTR.move ~= "Auto" then return CTR.move end
    if (ball.Position.Z - netZ) * side > 0 then return "Spike" end
    return "Block"
end
local function ctrFire(move, ball)
    if CTR.firing then return end
    local c = _GP_LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    CTR.firing = true
    task.spawn(function()
        if CTR.autoJump then
            pcall(function()
                local hum = c:FindFirstChildOfClass("Humanoid")
                if hum then hum.Jump = true end
            end)
        end
        if CTR.delay > 0 then task.wait(CTR.delay) end
        if move == "Spike" and ball then
            local ok = false
            if _GP_BALL and _GP_BALL.RF and _GP_BALL.RF.Interact then
                pcall(function()
                    local d = {
                        Action = "Spike", Move = "Spike",
                        Charge = 1, SpecialCharge = 1e-06,
                        LookVector = root.CFrame.LookVector,
                        TiltDirection = root.CFrame.LookVector,
                        MoveDirection = root.CFrame.LookVector,
                        From = "Client",
                    }
                    if _GP_BALL.RF.Interact:IsA("RemoteFunction") then
                        _GP_BALL.RF.Interact:InvokeServer(d)
                    else
                        _GP_BALL.RF.Interact:FireServer(d)
                    end
                    ok = true
                end)
            end
            if not ok then
                local vim = VirtualInputManager
                if vim then
                    vim:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                    task.wait(0.03)
                    vim:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                end
            end
        else
            local vim = VirtualInputManager
            if vim then
                vim:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                task.wait(0.03)
                vim:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
            end
        end
        CTR.lastFire = os.clock()
        CTR.firing = false
    end)
end
_GP_RUN.Heartbeat:Connect(function()
    if not CTR.enabled or CTR.firing then return end
    if os.clock() - CTR.lastFire < CTR.cooldown then return end
    local c = _GP_LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local net = ctrGetNet()
    if not net then return end
    local ball, netZ, side = ctrFindThreat(root, net)
    if not ball then return end
    ctrFire(ctrPickMove(ball, netZ, side), ball)
end)

local AS_BallService = nil
pcall(function() AS_BallService = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService end)

local function AS_isSameTeam(p)
    local team = _GP_LP.Team
    if not team then return false end
    return p.Team == team
end
local function AS_getTarget(mode)
    local char = _GP_LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local candidates = {}
    for _, p in ipairs(_GP_PLR:GetPlayers()) do
        if p ~= _GP_LP and AS_isSameTeam(p) then
            local c = p.Character
            if c then
                local r = c:FindFirstChild("HumanoidRootPart")
                local h = c:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then table.insert(candidates, r) end
            end
        end
    end
    if #candidates == 0 then return nil end
    if mode == "Random" then return candidates[math.random(1, #candidates)] end
    local best, bestDist = nil, math.huge
    for _, r in ipairs(candidates) do
        local d = (r.Position - root.Position).Magnitude
        if d < bestDist then best = r bestDist = d end
    end
    return best
end
local function AS_getBallId()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if typeof(obj.Name) == "string" and obj.Name:sub(1, 12) == "CLIENT_BALL_" then
            local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
            if part then
                local id = obj:GetAttribute("ServerId") or part:GetAttribute("ServerId")
                    or obj:GetAttribute("Id") or part:GetAttribute("Id") or tonumber(obj.Name:sub(13))
                if id then return id end
            end
        end
    end
    return nil
end
local function AS_calcAutoSet()
    local char = _GP_LP.Character
    if not char then G.autoSet.lookVector, G.autoSet.direction, G.autoSet.tilt = nil, nil, nil return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then G.autoSet.lookVector, G.autoSet.direction, G.autoSet.tilt = nil, nil, nil return end
    local target = AS_getTarget(G.autoSet.mode)
    if not target then G.autoSet.lookVector, G.autoSet.direction, G.autoSet.tilt = nil, nil, nil return end
    local flat = Vector3.new(target.Position.X - root.Position.X, 0, target.Position.Z - root.Position.Z)
    if flat.Magnitude < 0.01 then G.autoSet.lookVector, G.autoSet.direction, G.autoSet.tilt = nil, nil, nil return end
    local unit = flat.Unit
    G.autoSet.lookVector = Vector3.new(unit.X, 0, unit.Z)
    G.autoSet.direction = Vector3.new(unit.X, 0, unit.Z)
    G.autoSet.tilt = Vector3.new(unit.X, 1, unit.Z)
end
function G.autoSet.start()
    if G.autoSet.connection then return end
    G.autoSet.connection = _GP_RUN.Heartbeat:Connect(function()
        if G.autoSet.enabled then AS_calcAutoSet() end
    end)
end
function G.autoSet.stop()
    if G.autoSet.connection then G.autoSet.connection:Disconnect() G.autoSet.connection = nil end
    G.autoSet.lookVector, G.autoSet.direction, G.autoSet.tilt = nil, nil, nil
end
function G.autoSet.fire()
    if not G.autoSet.lookVector then return false, "Sem alvo" end
    local ballId = AS_getBallId()
    if not ballId then return false, "Sem bola" end
    if not AS_BallService or not AS_BallService.RF or not AS_BallService.RF.Interact then return false, "Remote indisponível" end
    local ok = pcall(function()
        AS_BallService.RF.Interact:InvokeServer({
            Charge = 1, Move = "JumpSet", SpecialCharge = 1,
            TiltDirection = G.autoSet.tilt, LookVector = G.autoSet.lookVector,
            Direction = G.autoSet.direction, MoveDirection = Vector3.new(0, 0, 0),
            ClientCanRunSpecial = false, From = "Client",
            Timestamp = Workspace:GetServerTimeNow(), BallId = ballId, CustomClient = {},
        })
    end)
    return ok
end
if not G.autoSet._keyHandler then
    G.autoSet._keyHandler = UserInputService.InputBegan:Connect(function(input, processed)
        if processed then return end
        if UserInputService:GetFocusedTextBox() then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == G.autoSet.fireKey and G.autoSet.enabled then G.autoSet.fire() end
    end)
end

local function AS_calcAimSet()
    local char = _GP_LP.Character
    if not char then G.aimSet.direction, G.aimSet.targetName = nil, nil return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then G.aimSet.direction, G.aimSet.targetName = nil, nil return end
    local target = AS_getTarget(G.aimSet.mode)
    if not target then G.aimSet.direction, G.aimSet.targetName = nil, nil return end
    local flat = Vector3.new(target.Position.X - root.Position.X, 0, target.Position.Z - root.Position.Z)
    if flat.Magnitude < 0.01 then G.aimSet.direction, G.aimSet.targetName = nil, nil return end
    G.aimSet.direction = flat.Unit
    G.aimSet.targetName = target.Parent.Name
end
function G.aimSet.installHook()
    if G.aimSet.hooked then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod and newcclosure) then return end
    local mt = getrawmetatable(game)
    G.aimSet.oldNamecall = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args = { ... }
        if G.aimSet.enabled and AS_BallService and self == AS_BallService.RF.Interact and method == "InvokeServer" then
            local data = args[1]
            if type(data) == "table" and data.Move == "JumpSet" and G.aimSet.direction then
                data.LookVector = Vector3.new(G.aimSet.direction.X, 0, G.aimSet.direction.Z)
                data.TiltDirection = Vector3.new(G.aimSet.direction.X, 1, G.aimSet.direction.Z)
                data.MoveDirection = Vector3.new(0, 0, 0)
            end
            return G.aimSet.oldNamecall(self, data)
        end
        return G.aimSet.oldNamecall(self, ...)
    end)
    setreadonly(mt, true)
    G.aimSet.hooked = true
end
function G.aimSet.start()
    if G.aimSet.connection then return end
    G.aimSet.connection = _GP_RUN.Heartbeat:Connect(function()
        if G.aimSet.enabled then AS_calcAimSet() end
    end)
    G.aimSet.installHook()
end
function G.aimSet.stop()
    if G.aimSet.connection then G.aimSet.connection:Disconnect() G.aimSet.connection = nil end
    G.aimSet.direction, G.aimSet.targetName = nil, nil
end
if not G.aimSet._keyHandler then
    G.aimSet._keyHandler = UserInputService.InputBegan:Connect(function(input, processed)
        if processed then return end
        if UserInputService:GetFocusedTextBox() then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == G.aimSet.fireKey then
            G.aimSet.enabled = not G.aimSet.enabled
            if G.aimSet.enabled then G.aimSet.start() else G.aimSet.stop() end
        end
    end)
end

local DEFAULT_ATTRS = { Multiplier_DiveSpeed = 1, Multiplier_JumpPower = 1, Multiplier_Speed = 1 }
local function gpSetAttr(name, value) pcall(function() Player:SetAttribute(name, value) end) end

-- SKILLS SISTEMA

G.akariDash = false
G.leedFeat = false
G.silentSpike = false
G.maxCharge = false
G.maxChargeHook = false
G.maxServe = false
G.maxServeHook = false

local function gpAkariDash()
    if not G.akariDash then return end
    local c = _GP_LP.Character
    if not c then return end
    local h = c:FindFirstChild("HumanoidRootPart")
    if not h then return end
    local dist = 10
    local dir = nil
    local ball = gpGetNearestBall()
    if ball then
        local flat = Vector3.new(ball.Position.X - h.Position.X, 0, ball.Position.Z - h.Position.Z)
        if flat.Magnitude > 0.01 then
            dir = flat.Unit
            dist = math.clamp(flat.Magnitude - 1, 0, 16)
        end
    end
    if not dir then
        local f = _GP_CAM.CFrame.LookVector
        dir = Vector3.new(f.X, 0, f.Z).Unit
    end
    local restore = getthreadidentity and getthreadidentity()
    if setthreadidentity then pcall(setthreadidentity, 2) end
    pcall(function()
        require(_GP_RS.Content.Effect):Play("KuraiDashFX")({ Player = _GP_LP, Direction = dir })
    end)
    if setthreadidentity and restore then pcall(setthreadidentity, restore) end
    _GP_TS:Create(h, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
        CFrame = CFrame.new(h.Position + dir * dist) * CFrame.Angles(0, math.rad(h.Orientation.Y), 0),
    }):Play()
end

G.kisuki = G.kisuki or { enabled = false, hooked = false, charge = 1 }
local Kisuki = G.kisuki
Kisuki.effect = function(isStrong)
    local char = _GP_LP.Character
    if not char or not char.PrimaryPart then return end
    local assets = _GP_RS:FindFirstChild("Assets")
    local effects = assets and assets:FindFirstChild("Effects")
    local superDive = effects and effects:FindFirstChild("SuperDive")
    if not superDive then return end
    local restore = getthreadidentity and getthreadidentity()
    if setthreadidentity then pcall(setthreadidentity, 2) end
    pcall(function() task.spawn(require(superDive), char, { IsStrong = isStrong }) end)
    if setthreadidentity and restore then pcall(setthreadidentity, restore) end
end
Kisuki.install = function()
    if Kisuki.hooked then return end
    local ok, Knit = pcall(require, _GP_RS.Packages.Knit)
    if not ok then return end
    local found, ctrl = pcall(Knit.GetController, "GameController")
    if not found or type(ctrl) ~= "table" or type(ctrl.Dive) ~= "function" then return end
    local originalDive = ctrl.Dive
    ctrl.Dive = function(self, params, ...)
        if not Kisuki.enabled then return originalDive(self, params, ...) end
        local chargeBlend = math.clamp(Kisuki.charge, 0, 1)
        local styled, special = pcall(require, _GP_RS.Content.Style.Kimiro.Special)
        local tuning = styled and type(special) == "table" and special.Metadata
        if type(tuning) == "table" then
            params = type(params) == "table" and params or {}
            params.MaxForce = tuning.MaxForce
            params.TimeScale = tuning.TimeScale
            params.StretchSpeedFactor = tuning.StretchSpeedFactor
            params.EasingStyle = tuning.EasingStyle
            params.Debounce = tuning.Debounce
            if not params.Target and typeof(tuning.Power) == "NumberRange" then
                local char = _GP_LP.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local moveDir = hum and hum.MoveDirection or Vector3.zero
                if moveDir.Magnitude < 0.5 and char then moveDir = char:GetPivot().LookVector end
                local flat = Vector3.new(moveDir.X, 0, moveDir.Z)
                if flat.Magnitude > 0.01 then
                    params.Target = flat.Unit * (tuning.Power.Min + (tuning.Power.Max - tuning.Power.Min) * chargeBlend)
                end
            end
        end
        local result = originalDive(self, params, ...)
        if result ~= nil then Kisuki.effect(chargeBlend >= 0.5) end
        return result
    end
    Kisuki.hooked = true
end

local LeadFeetConnection = nil
local function UseLeedFeat()
    if not G.leedFeat then return end
    local character = Player.Character
    if not character or not character.PrimaryPart then return end
    local root = character.PrimaryPart
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end
    local metadata = { Acceleration = -10000, TerminalVelocity = -300, Duration = 2 }
    local gameController = nil
    pcall(function()
        local abilityModule = require(ReplicatedStorage.Content.Ability.LeadFeet)
        if type(abilityModule) == "table" and type(abilityModule.Metadata) == "table" then metadata = abilityModule.Metadata end
        gameController = require(ReplicatedStorage.Packages.Knit).GetController("GameController")
        if gameController then gameController.IsBusy:set(false) end
        require(ReplicatedStorage.Content.Effect):Play("LeadFeetFX")({ Player = Player })
        require(ReplicatedFirst.Controllers.GameController.Actions.Move.Jump).stop()
        if gameController then gameController.IsBusy:set(true) end
    end)
    if LeadFeetConnection then LeadFeetConnection:Disconnect() LeadFeetConnection = nil end
    local expiresAt = os.clock() + (metadata.Duration or 2)
    LeadFeetConnection = RunService.Heartbeat:Connect(function(delta)
        if not root.Parent or not humanoid.Parent or humanoid.Health <= 0
            or humanoid.FloorMaterial ~= Enum.Material.Air or os.clock() >= expiresAt then
            if gameController then pcall(function() gameController.IsBusy:set(false) end) end
            if LeadFeetConnection then LeadFeetConnection:Disconnect() LeadFeetConnection = nil end
            return
        end
        local velocity = root.AssemblyLinearVelocity
        local nextY = math.max(velocity.Y + (metadata.Acceleration or -10000) * delta, metadata.TerminalVelocity or -300)
        root.AssemblyLinearVelocity = Vector3.new(velocity.X, nextY, velocity.Z)
    end)
end

local function gpEnableMaxCharge()
    G.maxCharge = true
    if G.maxChargeHook then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        local a = { ... }
        if self == _GP_BALL.RF.Interact and m == "InvokeServer" then
            local d = a[1]
            if type(d) == "table" and d.Move == "Spike" and G.maxCharge then
                d.Charge = 1.0
                d.SpecialCharge = 1.0
            end
            return old(self, d)
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
    G.maxChargeHook = true
end
local function gpDisableMaxCharge() G.maxCharge = false end

local function gpEnableMaxServe()
    G.maxServe = true
    if G.maxServeHook then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        local a = { ... }
        if self == _GP_SERVE and m == "InvokeServer" and G.maxServe then
            a[2] = 5
            return old(self, unpack(a))
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
    G.maxServeHook = true
end
local function gpDisableMaxServe() G.maxServe = false end

-- BOTÕES FLUTUANTES

local AkariDashButton = nil
local AkariDashButtonDragging = false

local function criarBotaoAkariDash()
    if AkariDashButton then return AkariDashButton end
    local ScreenGuiBotao = Instance.new("ScreenGui")
    ScreenGuiBotao.Name = "LepoAkariDashButton"
    ScreenGuiBotao.ResetOnSpawn = false
    ScreenGuiBotao.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() ScreenGuiBotao.Parent = game:GetService("CoreGui") end)
    if not ScreenGuiBotao.Parent then ScreenGuiBotao.Parent = Player:WaitForChild("PlayerGui") end
    AkariDashButton = Instance.new("TextButton")
    AkariDashButton.Size = UDim2.new(0, 50, 0, 50)
    AkariDashButton.Position = UDim2.new(0.15, -25, 0.8, -25)
    AkariDashButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
    AkariDashButton.Text = "Dash"
    AkariDashButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    AkariDashButton.TextScaled = true
    AkariDashButton.Font = Enum.Font.GothamBold
    AkariDashButton.BackgroundTransparency = 0.2
    AkariDashButton.BorderSizePixel = 0
    AkariDashButton.Selectable = false
    AkariDashButton.Visible = false
    AkariDashButton.ZIndex = 100
    AkariDashButton.Parent = ScreenGuiBotao
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = AkariDashButton
    local dragStart, startPos, moved
    AkariDashButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            AkariDashButtonDragging = true moved = false dragStart = input.Position startPos = AkariDashButton.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then AkariDashButtonDragging = false end
            end)
        end
    end)
    AkariDashButton.InputChanged:Connect(function(input)
        if AkariDashButtonDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then moved = true end
            AkariDashButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    AkariDashButton.MouseButton1Click:Connect(function()
        if moved then moved = false return end
        local c = _GP_LP.Character
        if not c then return end
        local h = c:FindFirstChild("HumanoidRootPart")
        if not h then return end
        local dist = 10
        local dir = nil
        local ball = gpGetNearestBall()
        if ball then
            local flat = Vector3.new(ball.Position.X - h.Position.X, 0, ball.Position.Z - h.Position.Z)
            if flat.Magnitude > 0.01 then dir = flat.Unit dist = math.clamp(flat.Magnitude - 1, 0, 16) end
        end
        if not dir then
            local f = _GP_CAM.CFrame.LookVector
            dir = Vector3.new(f.X, 0, f.Z).Unit
        end
        local restore = getthreadidentity and getthreadidentity()
        if setthreadidentity then pcall(setthreadidentity, 2) end
        pcall(function() require(_GP_RS.Content.Effect):Play("KuraiDashFX")({ Player = _GP_LP, Direction = dir }) end)
        if setthreadidentity and restore then pcall(setthreadidentity, restore) end
        _GP_TS:Create(h, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            CFrame = CFrame.new(h.Position + dir * dist) * CFrame.Angles(0, math.rad(h.Orientation.Y), 0),
        }):Play()
    end)
    return AkariDashButton
end

local LeedFeatTouchButton = nil
local LeedFeatDragging = false

local function criarBotaoLeadFeet()
    if LeedFeatTouchButton then return LeedFeatTouchButton end
    local ScreenGuiBotao = Instance.new("ScreenGui")
    ScreenGuiBotao.Name = "LepoLeadFeetButton"
    ScreenGuiBotao.ResetOnSpawn = false
    ScreenGuiBotao.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() ScreenGuiBotao.Parent = game:GetService("CoreGui") end)
    if not ScreenGuiBotao.Parent then ScreenGuiBotao.Parent = Player:WaitForChild("PlayerGui") end
    LeedFeatTouchButton = Instance.new("TextButton")
    LeedFeatTouchButton.Size = UDim2.new(0, 50, 0, 50)
    LeedFeatTouchButton.Position = UDim2.new(0.25, -25, 0.8, -25)
    LeedFeatTouchButton.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
    LeedFeatTouchButton.Text = "LF"
    LeedFeatTouchButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    LeedFeatTouchButton.TextScaled = true
    LeedFeatTouchButton.Font = Enum.Font.GothamBold
    LeedFeatTouchButton.BackgroundTransparency = 0.2
    LeedFeatTouchButton.BorderSizePixel = 0
    LeedFeatTouchButton.Selectable = false
    LeedFeatTouchButton.Visible = false
    LeedFeatTouchButton.ZIndex = 100
    LeedFeatTouchButton.Parent = ScreenGuiBotao
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = LeedFeatTouchButton
    local dragStart, startPos, moved
    LeedFeatTouchButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            LeedFeatDragging = true moved = false dragStart = input.Position startPos = LeedFeatTouchButton.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then LeedFeatDragging = false end
            end)
        end
    end)
    LeedFeatTouchButton.InputChanged:Connect(function(input)
        if LeedFeatDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then moved = true end
            LeedFeatTouchButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    LeedFeatTouchButton.MouseButton1Click:Connect(function()
        if moved then moved = false return end
        local character = Player.Character
        if not character or not character.PrimaryPart then return end
        local root = character.PrimaryPart
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then return end
        local metadata = { Acceleration = -10000, TerminalVelocity = -300, Duration = 2 }
        local gameController = nil
        pcall(function()
            local abilityModule = require(ReplicatedStorage.Content.Ability.LeadFeet)
            if type(abilityModule) == "table" and type(abilityModule.Metadata) == "table" then metadata = abilityModule.Metadata end
            gameController = require(ReplicatedStorage.Packages.Knit).GetController("GameController")
            if gameController then gameController.IsBusy:set(false) end
            require(ReplicatedStorage.Content.Effect):Play("LeadFeetFX")({ Player = Player })
            require(ReplicatedFirst.Controllers.GameController.Actions.Move.Jump).stop()
            if gameController then gameController.IsBusy:set(true) end
        end)
        if LeadFeetConnection then LeadFeetConnection:Disconnect() LeadFeetConnection = nil end
        local expiresAt = os.clock() + (metadata.Duration or 2)
        LeadFeetConnection = RunService.Heartbeat:Connect(function(delta)
            if not root.Parent or not humanoid.Parent or humanoid.Health <= 0
                or humanoid.FloorMaterial ~= Enum.Material.Air or os.clock() >= expiresAt then
                if gameController then pcall(function() gameController.IsBusy:set(false) end) end
                if LeadFeetConnection then LeadFeetConnection:Disconnect() LeadFeetConnection = nil end
                return
            end
            local velocity = root.AssemblyLinearVelocity
            local nextY = math.max(velocity.Y + (metadata.Acceleration or -10000) * delta, metadata.TerminalVelocity or -300)
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, nextY, velocity.Z)
        end)
    end)
    return LeedFeatTouchButton
end

local SilentSpikeButton = nil
local SilentSpikeButtonDragging = false

local function criarBotaoSilentSpike()
    if SilentSpikeButton then return SilentSpikeButton end
    local ScreenGuiBotao = Instance.new("ScreenGui")
    ScreenGuiBotao.Name = "LepoSilentSpikeButton"
    ScreenGuiBotao.ResetOnSpawn = false
    ScreenGuiBotao.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() ScreenGuiBotao.Parent = game:GetService("CoreGui") end)
    if not ScreenGuiBotao.Parent then ScreenGuiBotao.Parent = Player:WaitForChild("PlayerGui") end
    SilentSpikeButton = Instance.new("TextButton")
    SilentSpikeButton.Size = UDim2.new(0, 50, 0, 50)
    SilentSpikeButton.Position = UDim2.new(0.5, -25, 0.85, -25)
    SilentSpikeButton.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
    SilentSpikeButton.Text = "Spike"
    SilentSpikeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    SilentSpikeButton.TextScaled = true
    SilentSpikeButton.Font = Enum.Font.GothamBold
    SilentSpikeButton.BackgroundTransparency = 0.2
    SilentSpikeButton.BorderSizePixel = 0
    SilentSpikeButton.Selectable = false
    SilentSpikeButton.Visible = false
    SilentSpikeButton.ZIndex = 100
    SilentSpikeButton.Parent = ScreenGuiBotao
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = SilentSpikeButton
    local dragStart, startPos, moved
    SilentSpikeButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            SilentSpikeButtonDragging = true moved = false dragStart = input.Position startPos = SilentSpikeButton.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then SilentSpikeButtonDragging = false end
            end)
        end
    end)
    SilentSpikeButton.InputChanged:Connect(function(input)
        if SilentSpikeButtonDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then moved = true end
            SilentSpikeButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    SilentSpikeButton.MouseButton1Click:Connect(function()
        if moved then moved = false return end
        if not G.silentSpike then G.silentSpike = true end
        gpFireNewSpike()
    end)
    return SilentSpikeButton
end

-- MOVE PAGE

local MoveTab = Window:AddTab({
    Title = "Move",
    Icon = "move",
    Description = "Movimentação, spike e automações."
})


MoveTab:AddSection("JUMP", "move")

MoveTab:AddToggle("directionalJump", {
    Title = "Direcional Jump",
    Description = "Olha pra direção ao pular.",
    Icon = "move",
    Default = false,
    Callback = function(v) LHUI.CameraJump = v end
})

MoveTab:AddToggle("redirectJump", {
    Title = "Redirect Jump",
    Description = "Gira a câmera durante spikes.",
    Icon = "camera",
    Default = false,
    Callback = function(v)
        LHUI.SpikeCamera = v
        spikeCameraEnabled = v
        if v then iniciarSpikeCamera() else pararSpikeCamera() end
    end
})

MoveTab:AddSection("SPIKE", "bolt")

MoveTab:AddToggle("desync", {
    Title = "Desync",
    Description = "Faz um desync rápido.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        LHUI.Desync = v
        if v then enableDesync() else disableDesync() end
    end
})

MoveTab:AddToggle("fakeSpike", {
    Title = "Fake Spike",
    Description = "Anim sem bater.",
    Icon = "eye",
    Default = false,
    Callback = function(v) G.fakeSpike = v end
})

MoveTab:AddToggle("redirectSpike", {
    Title = "Redirect Spike",
    Description = "Spike pra onde olha.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v)
        G.redirectSpike = v
        if v then gpEnableRedirect() else gpDisableRedirect() end
    end
})

MoveTab:AddToggle("sanjuTilt", {
    Title = "Sanju Tilt",
    Description = "Tilt extra.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.sanjuTilt = v
        if v then gpEnableSanju() else gpDisableSanju() end
    end
})

MoveTab:AddToggle("silentSpikeEn", {
    Title = "Silent Spike",
    Description = "Ativa o botão flutuante do Silent Spike.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.silentSpike = v
        local btn = criarBotaoSilentSpike()
        if btn then btn.Visible = v end
    end
})

MoveTab:AddKeybind("silentSpikeKey", {
    Title = "Silent Spike (Keybind)",
    Description = "Key do Silent spike.",
    Icon = "key",
    Default = Enum.KeyCode.R,
    Callback = function() gpFireNewSpike() end
})

MoveTab:AddSection("AUTO CORNER", "crosshair")

MoveTab:AddToggle("autoCornerEn", {
    Title = "Auto Corner",
    Description = "Mira nas laterais da quadra inimiga.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v)
        G.autoCorner.enabled = v
        if v then G.autoCorner.installAimed() end
    end
})

MoveTab:AddDropdown("autoCornerSide", {
    Title = "Auto Corner Side",
    Description = "Lado que mira.",
    Icon = "crosshair",
    Values = { "Auto", "Left", "Right" },
    Default = "Auto",
    Callback = function(v) G.autoCorner.side = v end
})

MoveTab:AddDropdown("autoCornerReach", {
    Title = "Auto Corner Depth",
    Description = "Profundidade do canto.",
    Icon = "move",
    Values = { "All", "Back", "Nearest" },
    Default = "All",
    Callback = function(v) G.autoCorner.reach = v end
})

MoveTab:AddSection("AUTO COUNTER", "shield")

MoveTab:AddToggle("autoCounterEn", {
    Title = "Auto Counter",
    Description = "Contra-ataque automático (Block, Spike ou Dive).",
    Icon = "shield",
    Default = false,
    Callback = function(v) 
        G.autoCounter.enabled = v 
    end
})

MoveTab:AddDropdown("counterMove", {
    Title = "Counter Move",
    Description = "Movimento que usa.",
    Icon = "sword",
    Values = { "Auto", "Block", "Spike", "Dive" },
    Default = "Auto",
    Callback = function(v) 
        G.autoCounter.move = v 
    end
})

MoveTab:AddToggle("counterAutoJump", {
    Title = "Counter Auto Jump",
    Description = "Pula automaticamente antes de bater.",
    Icon = "move",
    Default = true,
    Callback = function(v) 
        G.autoCounter.autoJump = v 
    end
})

MoveTab:AddSection("TILT & SETS", "move")

MoveTab:AddToggle("autoTilt", {
    Title = "Auto Tilt",
    Description = "Inclina pra onde olha.",
    Icon = "move",
    Default = false,
    Callback = function(v)
        LHUI.AutoTilt = v
        autoTiltEnabled = v
    end
})

MoveTab:AddToggle("autoSetEn", {
    Title = "Auto Set",
    Description = "Mira e dispara um set no alvo.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v)
        G.autoSet.enabled = v
        if v then G.autoSet.start() else G.autoSet.stop() end
    end
})

MoveTab:AddDropdown("autoSetMode", {
    Title = "Auto Set Mode",
    Description = "Como escolhe o alvo.",
    Icon = "crosshair",
    Values = { "Nearest", "Random" },
    Default = "Nearest",
    Callback = function(v) G.autoSet.mode = v end
})

MoveTab:AddKeybind("autoSetKey", {
    Title = "Auto Set (Keybind)",
    Description = "Key do Auto Set.",
    Icon = "key",
    Default = Enum.KeyCode.F,
    ChangedCallback = function(key) G.autoSet.fireKey = key end
})

MoveTab:AddToggle("aimSetEn", {
    Title = "Aim Set",
    Description = "Auto-mira qualquer JumpSet no alvo.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v)
        G.aimSet.enabled = v
        if v then G.aimSet.start() else G.aimSet.stop() end
    end
})

MoveTab:AddDropdown("aimSetMode", {
    Title = "Aim Set Mode",
    Description = "Como escolhe o alvo.",
    Icon = "crosshair",
    Values = { "Nearest", "Random" },
    Default = "Nearest",
    Callback = function(v) G.aimSet.mode = v end
})

MoveTab:AddKeybind("aimSetKey", {
    Title = "Aim Set (Keybind)",
    Description = "Key do Aim Set (liga/desliga).",
    Icon = "key",
    Default = Enum.KeyCode.V,
    ChangedCallback = function(key) G.aimSet.fireKey = key end
})

MoveTab:AddSection("ATRIBUTOS", "settings")

MoveTab:AddInput("attrDiveSpeed", {
    Title = "Dive Speed Multiplier",
    Description = "Multiplicador de velocidade do dive.",
    Icon = "move",
    Placeholder = "0.95",
    Numeric = true,
    Callback = function(v) gpSetAttr("Multiplier_DiveSpeed", v or DEFAULT_ATTRS.Multiplier_DiveSpeed) end
})

MoveTab:AddInput("attrJumpPower", {
    Title = "Jump Power Multiplier",
    Description = "Multiplicador de força do pulo.",
    Icon = "move",
    Placeholder = "1.1",
    Numeric = true,
    Callback = function(v) gpSetAttr("Multiplier_JumpPower", v or DEFAULT_ATTRS.Multiplier_JumpPower) end
})

MoveTab:AddInput("attrSpeed", {
    Title = "Speed Multiplier",
    Description = "Multiplicador de velocidade geral.",
    Icon = "move",
    Placeholder = "0.85",
    Numeric = true,
    Callback = function(v) gpSetAttr("Multiplier_Speed", v or DEFAULT_ATTRS.Multiplier_Speed) end
})

-- SKILLS PAGE

local SkillsTab = Window:AddTab({
    Title = "Skills",
    Icon = "bolt",
    Description = "Habilidades do VBL."
})


SkillsTab:AddSection("HABILIDADES", "bolt")

SkillsTab:AddToggle("akariDash", {
    Title = "Akari Dash",
    Description = "Dash até a bola + botão flutuante.",
    Icon = "thunder",
    Default = false,
    Callback = function(v)
        G.akariDash = v
        local btn = criarBotaoAkariDash()
        if btn then btn.Visible = v end
    end
})

SkillsTab:AddKeybind("akariDashKey", {
    Title = "Akari Dash (Keybind)",
    Description = "Key do Akari dash.",
    Icon = "key",
    Default = Enum.KeyCode.F,
    Callback = function() if G.akariDash then gpAkariDash() end end
})

SkillsTab:AddToggle("kisukiDive", {
    Title = "Kisuki Dive",
    Description = "Dive do Kisuki.",
    Icon = "move",
    Default = false,
    Callback = function(v)
        G.kisuki.enabled = v
        if v then G.kisuki.install() end
    end
})

SkillsTab:AddSlider("kisukiCharge", {
    Title = "Kisuki Charge",
    Description = "Distância do dive.",
    Icon = "ruler",
    Min = 0, Max = 100, Default = 100,
    Rounding = 0,
    Suffix = "%",
    Callback = function(v) G.kisuki.charge = v / 100 end
})

SkillsTab:AddToggle("leadFeet", {
    Title = "Lead Feet",
    Description = "Lead Feet + botão flutuante.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.leedFeat = v
        local btn = criarBotaoLeadFeet()
        if btn then btn.Visible = v end
    end
})

SkillsTab:AddKeybind("leadFeetKey", {
    Title = "Lead Feet (Keybind)",
    Description = "Key do Lead Feet.",
    Icon = "key",
    Default = Enum.KeyCode.G,
    Callback = function() if G.leedFeat then UseLeedFeat() end end
})

SkillsTab:AddSection("MAXES", "bolt")

SkillsTab:AddToggle("maxCharge", {
    Title = "Max Charges",
    Description = "Todos os espaciais no máximo.",
    Icon = "thunder",
    Default = false,
    Callback = function(v)
        G.maxCharge = v
        if v then gpEnableMaxCharge() else gpDisableMaxCharge() end
    end
})

SkillsTab:AddToggle("maxServe", {
    Title = "Max Serve",
    Description = "Força máxima no saque.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.maxServe = v
        if v then gpEnableMaxServe() else gpDisableMaxServe() end
    end
})

-- VISUALS SISTEMA
G.ballChanger = false
G.ballSkin = "ClassicBall"
G.ballList = {}
G.originals = {}
G.clones = {}
G.seen = {}
G.tshAnim = false
G.hidariAnim = false
G.spikeAnimEnabled = false
G.kazanaEnabled = false
G.kazanaBlue = false
G.kazanaWhite = false
G.playerCard = false
G.playerCardSel = "UltimateChampionPlayerCard"
G.cardList = {}
G.cardConnection = nil
G.isProcessingCard = false
G.scoreEffect = false
G.scoreEffectSel = "SupernovaScoreEffect"
G.effectList = {}
G.hitEffectFired = false
G.hitEffectLocal = false
G.hitEffectConn1 = nil
G.hitEffectConn2 = nil
G.hitEffectConn3 = nil

local function gpLoadBallSkins()
    G.ballList = {}
    local A = _GP_RS:FindFirstChild("Assets")
    local B = A and A:FindFirstChild("Ball")
    if B then
        for _, c in ipairs(B:GetChildren()) do
            if c:IsA("Model") then table.insert(G.ballList, c.Name) end
        end
    end
    table.sort(G.ballList)
    if #G.ballList == 0 then table.insert(G.ballList, "ClassicBall") end
    return G.ballList
end
gpLoadBallSkins()

local function gpSweepBallSkin()
    local bf = _GP_RS:FindFirstChild("Assets")
    bf = bf and bf:FindFirstChild("Ball")
    if not bf then return end
    local function strip(m)
        local h = G.clones[m]
        if h then h:Destroy() G.clones[m] = nil end
        local s = G.originals[m]
        if s then
            for p, r in pairs(s) do
                if p.Parent then pcall(function() p[r.field] = r.value end) end
            end
            G.originals[m] = nil
        end
    end
    local function skin(m)
        local d = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
        local src = bf:FindFirstChild(G.ballSkin)
        if not d or not src then return end
        strip(m)
        local saved = {}
        local function st(p, f, v) saved[p] = {field=f, value=p[f]} p[f] = v end
        for _, p in ipairs(m:GetDescendants()) do
            if p:IsA("BasePart") then st(p, "Transparency", 1) end
        end
        G.originals[m] = saved
        local h = src:Clone()
        h.Parent = m
        local pieces = {}
        if h:IsA("BasePart") then pieces[#pieces+1] = h end
        for _, c in ipairs(h:GetDescendants()) do
            if c:IsA("BasePart") then pieces[#pieces+1] = c end
        end
        h:PivotTo(d.CFrame)
        for _, p in ipairs(pieces) do
            p.Anchored = false p.CanCollide = false p.Massless = true
            local w = Instance.new("WeldConstraint")
            w.Part0 = d w.Part1 = p w.Parent = p
        end
        G.clones[m] = h
    end
    for m in pairs(G.clones) do strip(m) end
    if not G.ballChanger then return end
    for _, m in ipairs(_GP_WS:GetChildren()) do
        if m:IsA("Model") and m.Name:match("^CLIENT_BALL_") then skin(m) end
    end
    if not G.seen.__ballHook then
        G.seen.__ballHook = _GP_WS.ChildAdded:Connect(function(child)
            if not G.ballChanger or not child:IsA("Model") or not child.Name:match("^CLIENT_BALL_") then return end
            task.spawn(function()
                for _ = 1, 40 do
                    if child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart") then break end
                    task.wait(0.05)
                end
                if G.ballChanger and child.Parent then gpSweepBallSkin() end
            end)
        end)
    end
end

local function gpLoadCardList()
    G.cardList = {}
    local E = _GP_RS.Content.Item.Entities
    if E then
        for _, c in ipairs(E:GetChildren()) do
            if c:IsA("ModuleScript") then
                local n = c.Name
                if string.match(n, "Card") or string.match(n, "PlayerCard") then
                    table.insert(G.cardList, n)
                end
            end
        end
    end
    table.sort(G.cardList)
    if #G.cardList == 0 then table.insert(G.cardList, "ContentCreatorPlayerCard") end
    return G.cardList
end
gpLoadCardList()

local function gpFireCardRemote()
    if G.isProcessingCard then return end
    local Remote = _GP_RS.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.PlayerCardService.RE.OnFlashCard
    if Remote and firesignal then
        G.isProcessingCard = true
        pcall(firesignal, Remote.OnClientEvent, {
            ["PlayerCardItemId"] = G.playerCardSel,
            ["Context"] = { ["Custom"] = {}, ["PlacementId"] = "ScoredPoint" },
            ["Player"] = _GP_LP,
        })
        task.wait(0.3)
        G.isProcessingCard = false
    end
end

local function gpChangePlayerCard()
    if not G.playerCard or G.isProcessingCard then return end
    local flashFrame = _GP_LP.PlayerGui.Interface.Persistent:FindFirstChild("FlashPlayerCardFrame")
    if not flashFrame then return end
    local username = flashFrame:FindFirstChild("Username", true)
    if username and username:IsA("TextLabel") then
        local currentText = string.upper(username.Text or "")
        local playerName = string.upper(_GP_LP.Name)
        if string.find(currentText, playerName) then
            flashFrame:Destroy()
            task.wait(0.1)
            gpFireCardRemote()
        end
    end
end

local function gpEnablePlayerCard()
    if G.cardConnection then return end
    G.cardConnection = _GP_LP.PlayerGui.Interface.Persistent.ChildAdded:Connect(function(child)
        if child.Name == "FlashPlayerCardFrame" then
            task.wait(0.1)
            gpChangePlayerCard()
        end
    end)
end
local function gpDisablePlayerCard()
    if G.cardConnection then G.cardConnection:Disconnect() G.cardConnection = nil end
end

local function gpEnableHitEffect()
    if G.hitEffectConn1 then return end
    G.hitEffectFired = false
    G.hitEffectLocal = false
    local Remote = _GP_RS.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService.RE.HitGround
    
    G.hitEffectConn3 = Remote.OnClientEvent:Connect(function(...)
        local args = {...}
        local myName = _GP_LP.Name
        for _, val in pairs(args) do
            if tostring(val) == myName then 
                G.hitEffectLocal = true 
                break 
            end
        end
    end)

    local function fireHitRemote(hitPos)
        if G.hitEffectFired or not G.hitEffectLocal then return end
        if not G.scoreEffect then return end
        G.hitEffectFired = true
        
        local myUsername = _GP_LP.Name
        local targetObject = workspace:FindFirstChild(myUsername)
        local effectId = G.scoreEffectSel
        local hardHit = true
        
        if effectId == "GroundHit1" or effectId == "GroundHit2" then
            hardHit = effectId == "GroundHit2"
            effectId = nil
        end

        if firesignal then
            firesignal(Remote.OnClientEvent, table.unpack({
                hitPos, hardHit, false, 5, effectId, targetObject,
                Vector3.new(-0.000002088591600113432, 1, -0.000004710930170404026)
            }, 1, 7))
        end
        
        task.wait(0.5)
        G.hitEffectFired = false
        G.hitEffectLocal = false
    end

    G.hitEffectConn1 = workspace.ChildAdded:Connect(function(child)
        if child.Name == "HitIndicator" and child.Color == Color3.fromRGB(0, 255, 0) then 
            fireHitRemote(child.Position) 
        end
    end)
    
    G.hitEffectConn2 = workspace.DescendantAdded:Connect(function(child)
        if child.Name == "HitIndicator" and child:IsA("BasePart") and child.Color == Color3.fromRGB(0, 255, 0) then
            fireHitRemote(child.Position)
        end
    end)
end

local function gpDisableHitEffect()
    if G.hitEffectConn1 then G.hitEffectConn1:Disconnect() G.hitEffectConn1 = nil end
    if G.hitEffectConn2 then G.hitEffectConn2:Disconnect() G.hitEffectConn2 = nil end
    if G.hitEffectConn3 then G.hitEffectConn3:Disconnect() G.hitEffectConn3 = nil end
    G.hitEffectFired = false
    G.hitEffectLocal = false
end

local function gpLoadEffectList()
    G.effectList = {}
    local fx = _GP_RS.Assets:FindFirstChild("ScoreEffect")
    if fx then
        for _, c in ipairs(fx:GetChildren()) do
            if c:IsA("ModuleScript") then table.insert(G.effectList, c.Name) end
        end
    end
    table.sort(G.effectList)
    if #G.effectList == 0 then table.insert(G.effectList, "SupernovaScoreEffect") end
    return G.effectList
end
gpLoadEffectList()

_GP_UIS.JumpRequest:Connect(function()
    if not G.kazanaBlue and not G.kazanaWhite then return end
    local c = _GP_LP.Character
    if not c or not c.PrimaryPart then return end
    if os.clock() - (G.seen.kazanaAt or 0) < 0.35 then return end
    G.seen.kazanaAt = os.clock()
    local white = G.kazanaWhite
    local fx = _GP_RS.Assets:FindFirstChild("Effects")
    local mod = fx and fx:FindFirstChild(white and "KazanaWhite" or "KazanaBlue")
    if not mod then return end
    local restore = getthreadidentity and getthreadidentity()
    if setthreadidentity then pcall(setthreadidentity, 2) end
    pcall(function()
        require(mod)(c)
        require(_GP_RS.Tools.Sound).fromName(white and "Kazana_White" or "Kazana_Blue")({})
    end)
    if setthreadidentity and restore then pcall(setthreadidentity, restore) end
end)

pcall(function()
    if not (getrawmetatable and setreadonly and getnamecallmethod) then return end
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = function(self, ...)
        local m = getnamecallmethod()
        local a = {...}
        if self == _GP_BALL.RF.Interact and m == "InvokeServer" then
            local d = a[1]
            if type(d) == "table" and d.Move == "Spike" then
                if G.tshAnim and firesignal and _GP_LP.Character then
                    firesignal(_GP_EFFECTS.OnClientEvent, {
                        Character = _GP_LP.Character, Sound = "PowerSpike", Effect = "SpecialChargeSpikeVFX"})
                elseif G.hidariAnim and firesignal and _GP_LP.Character then
                    firesignal(_GP_EFFECTS.OnClientEvent, {
                        Character = _GP_LP.Character, Sound = "PowerSpike", Effect = "HidariSpikeVFX"})
                end
            end
            return old(self, d)
        end
        return old(self, ...)
    end
    setreadonly(mt, true)
end)

local espCylinders = {}

-- ===== LUNAR ESP CORE (inline) =====
do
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

end
-- ===== /LUNAR ESP CORE =====

-- BALL TRAJECTORY + LANDING MARKER

local GP_GRAVITY = Vector3.new(0, -(Workspace.Gravity or 17), 0)
local GP_BALL_RADIUS = 1.2835
local GP_VEL_SMOOTH = 0.35
local GP_MIN_SPEED = 0.3
local GP_CACHE_TIMEOUT = 3.0
local GP_FLOOR_CACHE = nil

local gpTrailState = {
    trailParts = {},
    markerPart = nil,
    markerBillboard = nil,
    markerLabel = nil,
    lastBall = nil,
    lastPos = nil,
    lastTime = 0,
    velocity = Vector3.zero,
    velSamples = {},
    horizon = 4,
    cachedFall = nil,
    cachedFallT = nil,
    cachedFallAt = 0,
    markerTargetPos = nil,
}

local function gpGetBallForTrail()
    local nearest, dist = nil, math.huge
    local c = _GP_LP.Character
    if not c then return nil end
    local r = c:FindFirstChild("HumanoidRootPart")
    if not r then return nil end
    for _, m in ipairs(_GP_WS:GetChildren()) do
        if m:IsA("Model") and m.Name:match("^CLIENT_BALL_%d+$") then
            for _, p in ipairs(m:GetDescendants()) do
                if p:IsA("BasePart") then
                    local d = (p.Position - r.Position).Magnitude
                    if d < dist then dist = d nearest = p end
                    break
                end
            end
        end
    end
    return nearest
end

local function gpPhysModule()
    local ok, mod = pcall(require, _GP_RS.Common.Physics)
    if ok and type(mod) == "table" then return mod end
    return nil
end

local function gpFloorY(pos)
    local mod = gpPhysModule()
    if mod and mod.calculateFloorHeight then
        local ok, y = pcall(mod.calculateFloorHeight, pos, false)
        if ok and type(y) == "number" and y > -1000 then return y end
    end
    if GP_FLOOR_CACHE then return GP_FLOOR_CACHE end
    local map = _GP_WS:FindFirstChild("Map")
    if map then
        local floor = map:FindFirstChild("Floor")
            or map:FindFirstChild("Court")
            or map:FindFirstChild("Baseplate")
            or (map:FindFirstChild("BallNoCollide") and map.BallNoCollide:FindFirstChild("Floor"))
        if floor and floor:IsA("BasePart") then
            GP_FLOOR_CACHE = floor.Position.Y + floor.Size.Y * 0.5
            return GP_FLOOR_CACHE
        end
    end
    local c = _GP_LP.Character
    local h = c and c:FindFirstChild("HumanoidRootPart")
    if h then
        GP_FLOOR_CACHE = h.Position.Y - 3
        return GP_FLOOR_CACHE
    end
    return 0
end

local function gpProjectile(pos, vel, dt)
    local mod = gpPhysModule()
    if mod and mod.calculateProjectilePosition then
        local ok, p = pcall(mod.calculateProjectilePosition, pos, vel, GP_GRAVITY, dt, Vector3.zero)
        if ok and typeof(p) == "Vector3" then return p end
    end
    return pos + vel * dt + 0.5 * GP_GRAVITY * dt * dt
end

local function gpUpdateBallVel()
    local ball = gpGetBallForTrail()
    if not ball then
        gpTrailState.velocity = Vector3.zero
        gpTrailState.lastBall = nil
        gpTrailState.lastPos = nil
        gpTrailState.velSamples = {}
        return nil
    end
    local now = os.clock()
    if gpTrailState.lastBall ~= ball then
        gpTrailState.velSamples = {}
        gpTrailState.lastPos = ball.Position
        gpTrailState.lastTime = now
        gpTrailState.lastBall = ball
        gpTrailState.velocity = Vector3.zero
        return ball
    end
    if gpTrailState.lastPos then
        local dt = now - gpTrailState.lastTime
        if dt > 0.005 and dt < 0.3 then
            local v = (ball.Position - gpTrailState.lastPos) / dt
            if gpTrailState.velocity.Magnitude > 0 and (v - gpTrailState.velocity).Magnitude > 60 then
                gpTrailState.velSamples = {}
            else
                table.insert(gpTrailState.velSamples, v)
                if #gpTrailState.velSamples > 6 then
                    table.remove(gpTrailState.velSamples, 1)
                end
                local sum = Vector3.zero
                for _, s in ipairs(gpTrailState.velSamples) do sum = sum + s end
                if #gpTrailState.velSamples > 0 then
                    local avg = sum / #gpTrailState.velSamples
                    gpTrailState.velocity = gpTrailState.velocity:Lerp(avg, GP_VEL_SMOOTH)
                end
            end
        end
    end
    gpTrailState.lastBall = ball
    gpTrailState.lastPos = ball.Position
    gpTrailState.lastTime = now
    return ball
end

local Landing = {}

Landing.gravity = function()
    local pulled, value = pcall(function()
        local Game = require(_GP_RS.Configuration.Game)
        local State = require(_GP_RS.Common.State)
        return State.get(_GP_RS, State.Id.Modifier, "BallGravity", Game.Physics.Gravity)
    end)
    if pulled and type(value) == "number" and value > 0 then return value end
    return 17
end

Landing.velocity = function(part)
    local reached, Knit = pcall(require, _GP_RS.Packages.Knit)
    if reached then
        local found, controller = pcall(Knit.GetController, "BallController")
        if found and type(controller) == "table" and type(controller.ActiveBalls) == "table" then
            for _, record in pairs(controller.ActiveBalls) do
                local model = record.Ball
                if model and model.Parent and model:IsAncestorOf(part) and typeof(record.Velocity) == "Vector3" then
                    return record.Velocity
                end
            end
        end
    end
    return gpTrailState.velocity
end

Landing.solve = function(pos, vel, gravity, floorY)
    local drop = pos.Y - floorY
    if drop < 0 then return nil end
    local disc = vel.Y * vel.Y + 2 * gravity * drop
    if disc < 0 then return nil end
    local flight = (vel.Y + math.sqrt(disc)) / gravity
    if flight ~= flight or flight <= 0 or flight > 15 then return nil end
    return flight
end

Landing.netHit = function(pos, vel, gravity, flight)
    local map = _GP_WS:FindFirstChild("Map")
    local collide = map and map:FindFirstChild("BallCollideOnly")
    local net = collide and collide:FindFirstChild("Net")
    if not net then return false end
    local netZ = net.Position.Z
    local gap = netZ - pos.Z
    if math.abs(vel.Z) < 0.01 then return false end
    local moment = gap / vel.Z
    if moment <= 0 or moment >= flight then return false end
    local height = pos.Y + vel.Y * moment - 0.5 * gravity * moment * moment
    local across = pos.X + vel.X * moment
    local top = net.Position.Y + net.Size.Y * 0.5
    local base = net.Position.Y - net.Size.Y * 0.5
    if height > top or height < base then return false end
    return math.abs(across - net.Position.X) <= net.Size.X * 0.5
end

Landing.predict = function(ball)
    local reached, module = pcall(require, _GP_RS.Common.Physics)
    if not reached then return nil end
    local gravity = Landing.gravity()
    local pos = ball.Position
    local vel = Landing.velocity(ball)
    if typeof(vel) ~= "Vector3" then return nil end
    local floorY = module.LastFloorHeight
    if not floorY then
        local found, height = pcall(module.calculateFloorHeight, pos, true)
        floorY = found and height or nil
    end
    if not floorY then return nil end
    local flight = Landing.solve(pos, vel, gravity, floorY)
    if not flight then return nil end
    local spot = Vector3.new(pos.X + vel.X * flight, floorY, pos.Z + vel.Z * flight)
    local probed, ground = pcall(module.calculateFloorHeight, Vector3.new(spot.X, pos.Y, spot.Z), true)
    if probed and type(ground) == "number" and math.abs(ground - floorY) > 0.05 then
        local refined = Landing.solve(pos, vel, gravity, ground)
        if refined then
            flight = refined
            spot = Vector3.new(pos.X + vel.X * flight, ground, pos.Z + vel.Z * flight)
        end
    end
    return spot, module, flight, Landing.netHit(pos, vel, gravity, flight)
end

local function gpEnsureTrail()
    if #gpTrailState.trailParts == 24 then return end
    local folder = _GP_WS:FindFirstChild("LepoHubBallTrace")
    if not folder then
        folder = Instance.new("Folder")
        folder.Name = "LepoHubBallTrace"
        folder.Parent = _GP_WS
    end
    gpTrailState.trailParts = {}
    for i = 1, 24 do
        local p = Instance.new("Part")
        p.Name = "LepoTrail" .. i
        p.Shape = Enum.PartType.Ball
        p.Size = Vector3.new(0.45, 0.45, 0.45)
        p.Anchored = true
        p.CanCollide = false
        p.CanQuery = false
        p.CanTouch = false
        p.Material = Enum.Material.Neon
        p.Color = LHUI.ThemeColor or Color3.fromRGB(193, 0, 255)
        p.Transparency = 1
        p.Parent = folder
        gpTrailState.trailParts[i] = p
    end
end

local function gpEnsureMarker()
    if gpTrailState.markerPart and gpTrailState.markerPart.Parent then return end
    local folder = _GP_WS:FindFirstChild("LepoHubBallTrace")
    if not folder then
        folder = Instance.new("Folder")
        folder.Name = "LepoHubBallTrace"
        folder.Parent = _GP_WS
    end
    local marker = Instance.new("Part")
    marker.Name = "LepoMarker"
    marker.Shape = Enum.PartType.Cylinder
    marker.Size = Vector3.new(0.2, 6, 6)
    marker.Anchored = true
    marker.CanCollide = false
    marker.CanQuery = false
    marker.CanTouch = false
    marker.Material = Enum.Material.Neon
    marker.Color = Color3.fromRGB(193, 0, 255)
    marker.Transparency = 1
    marker.Parent = folder
    gpTrailState.markerPart = marker

    local bb = Instance.new("BillboardGui")
    bb.Name = "Tempo"
    bb.Size = UDim2.fromOffset(160, 22)
    bb.StudsOffset = Vector3.new(0, 2.2, 0)
    bb.AlwaysOnTop = true
    bb.Adornee = marker
    bb.Enabled = false
    bb.Parent = folder
    gpTrailState.markerBillboard = bb

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromScale(1, 1)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 14
    lbl.TextStrokeTransparency = 0.4
    lbl.TextColor3 = Color3.fromRGB(235, 225, 255)
    lbl.Parent = bb
    gpTrailState.markerLabel = lbl
end

local function gpHideTrail()
    for _, p in ipairs(gpTrailState.trailParts) do
        if p and p.Parent then p.Transparency = 1 end
    end
    if gpTrailState.markerPart then gpTrailState.markerPart.Transparency = 1 end
    if gpTrailState.markerBillboard then gpTrailState.markerBillboard.Enabled = false end
end

_GP_RUN.RenderStepped:Connect(function(dt)
    if not (LHUI.BallTrajectory or LHUI.BallMarker) then
        gpHideTrail()
        return
    end
    gpEnsureTrail()
    gpEnsureMarker()
    local ball = gpUpdateBallVel()
    if not ball then
        for _, p in ipairs(gpTrailState.trailParts) do p.Transparency = 1 end
        if gpTrailState.markerPart then gpTrailState.markerPart.Transparency = 1 end
        if gpTrailState.markerBillboard then gpTrailState.markerBillboard.Enabled = false end
        return
    end
    gpTrailState.horizon = LHUI.BallHorizon or 4

    local fall, fallT = nil, nil
    if ball and gpTrailState.lastPos then
        local spot, physics, flight, netted = Landing.predict(ball)
        if spot then
            fall = spot
            fallT = flight
        end
    end
    local now = os.clock()

    if fall then
        gpTrailState.cachedFall = fall
        gpTrailState.cachedFallT = fallT
        gpTrailState.cachedFallAt = now
    end

    local useFall = fall
    local useFallT = fallT
    if not useFall and gpTrailState.cachedFall and (now - gpTrailState.cachedFallAt) < GP_CACHE_TIMEOUT then
        useFall = gpTrailState.cachedFall
        useFallT = gpTrailState.cachedFallT
    end

    if LHUI.BallTrajectory then
        local pos = gpTrailState.lastPos
        local vel = gpTrailState.velocity
        if vel.Magnitude > GP_MIN_SPEED then
            for i, p in ipairs(gpTrailState.trailParts) do
                local t = gpTrailState.horizon * i / #gpTrailState.trailParts
                p.Position = gpProjectile(pos, vel, t)
                p.Transparency = 0.45
                p.Color = LHUI.ThemeColor or Color3.fromRGB(193, 0, 255)
                p.Size = Vector3.new(0.45, 0.45, 0.45)
            end
        else
            for _, p in ipairs(gpTrailState.trailParts) do p.Transparency = 1 end
        end
    else
        for _, p in ipairs(gpTrailState.trailParts) do p.Transparency = 1 end
    end

    if LHUI.BallMarker and useFall then
        local marker = gpTrailState.markerPart
        local floorY = gpFloorY(useFall)
        local target = Vector3.new(useFall.X, floorY + 0.12, useFall.Z)

        if not gpTrailState.markerTargetPos then
            gpTrailState.markerTargetPos = target
        else
            local lerpFactor = math.clamp((dt or 0.016) * 10, 0.15, 1)
            gpTrailState.markerTargetPos = gpTrailState.markerTargetPos:Lerp(target, lerpFactor)
        end

        marker.CFrame = CFrame.new(gpTrailState.markerTargetPos) * CFrame.Angles(0, 0, math.rad(90))
        marker.Transparency = 0.35
        marker.Color = LHUI.ThemeColor or Color3.fromRGB(193, 0, 255)

        if gpTrailState.markerBillboard then
            gpTrailState.markerBillboard.Enabled = LHUI.BallMarkerTime and true or false
            if gpTrailState.markerLabel and LHUI.BallMarkerTime then
                gpTrailState.markerLabel.Text = string.format("%.2fs", useFallT or 0)
            end
        end
    elseif LHUI.BallMarker and not useFall then
        if gpTrailState.markerPart and gpTrailState.markerTargetPos then
            gpTrailState.markerPart.Transparency = 0.7
        end
    else
        if gpTrailState.markerPart then gpTrailState.markerPart.Transparency = 1 end
        if gpTrailState.markerBillboard then gpTrailState.markerBillboard.Enabled = false end
    end
end)

-- GAME MODES SISTEMA

local PartyServiceRF = nil
pcall(function()
    PartyServiceRF = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services.PartyService.RF
end)

local function GameModeButton(parent, title, subtitle, modeName)
    local button = parent:AddButton({
        Title = title,
        Description = subtitle,
        Icon = "game",
        ButtonText = "Entrar",
        Variant = "ghost",
        Callback = function()
            if not PartyServiceRF then
                Window:Notify({
                    Title = "LEPO HUB",
                    Content = "PartyService não disponível.",
                    Type = "error",
                    Duration = 3,
                })
                return
            end
            local RequestTeleport = PartyServiceRF:FindFirstChild("RequestTeleport")
            if RequestTeleport then
                pcall(function()
                    RequestTeleport:InvokeServer(modeName)
                end)
                Window:Notify({
                    Title = "LEPO HUB",
                    Content = "Entrando em: " .. title,
                    Type = "success",
                    Duration = 3,
                })
            end
        end,
    })
    return button
end

-- VISUAIS PAGE

local VisualsTab = Window:AddTab({
    Title = "Visuals",
    Icon = "eye",
    Description = "Efeitos Visuais."
})


VisualsTab:AddSection("BALLS", "eye")

VisualsTab:AddToggle("ballTrajectory", {
    Title = "Ball Trajectory",
    Description = "Mostra o caminho da bola.",
    Icon = "bolt",
    Default = false,
    Callback = function(v) LHUI.BallTrajectory = v end
})

VisualsTab:AddToggle("ballMarker", {
    Title = "Landing Marker",
    Description = "Círculo onde a bola cai.",
    Icon = "crosshair",
    Default = false,
    Callback = function(v) LHUI.BallMarker = v end
})

VisualsTab:AddToggle("ballMarkerTime", {
    Title = "Time to Land",
    Description = "Tempo até cair.",
    Icon = "clock",
    Default = true,
    Callback = function(v) LHUI.BallMarkerTime = v end
})

VisualsTab:AddSlider("ballHorizon", {
    Title = "Look Ahead",
    Description = "Distância da previsão",
    Icon = "ruler",
    Min = 1, Max = 8, Default = 4,
    Rounding = 0,
    Suffix = "s",
    Callback = function(v) LHUI.BallHorizon = v end
})

VisualsTab:AddToggle("ballChanger", {
    Title = "Ball Changer",
    Description = "Troca o visual da bola.",
    Icon = "eye",
    Default = false,
    Callback = function(v)
        G.ballChanger = v
        gpSweepBallSkin()
    end
})

VisualsTab:AddDropdown("ballSkin", {
    Title = "Ball Skin",
    Description = "Skin da bola.",
    Icon = "eye",
    Values = gpLoadBallSkins(),
    Default = "ClassicBall",
    Callback = function(v)
        G.ballSkin = v
        gpSweepBallSkin()
    end
})

VisualsTab:AddSection("KAZANA", "bolt")

VisualsTab:AddToggle("kazanaJump", {
    Title = "Kazana Jump",
    Description = "Ativa o efeito Kazana ao pular.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.kazanaEnabled = v
        if not v then
            G.kazanaBlue = false
            G.kazanaWhite = false
        else
            local cor = "Blue"
            if Window.Options["kazanaColor"] then
                cor = Window.Options["kazanaColor"]:Get() or "Blue"
            end
            G.kazanaBlue = (cor == "Blue")
            G.kazanaWhite = (cor == "White")
        end
    end
})

VisualsTab:AddDropdown("kazanaColor", {
    Title = "Color Jump",
    Description = "Escolha a cor do efeito.",
    Icon = "palette",
    Values = { "Blue", "White" },
    Default = "Blue",
    Callback = function(v)
        if G.kazanaEnabled then
            G.kazanaBlue = (v == "Blue")
            G.kazanaWhite = (v == "White")
        end
    end
})

VisualsTab:AddSection("ANIMATIONS", "move")

VisualsTab:AddToggle("spikeAnimEn", {
    Title = "Animation Spike",
    Description = "Ativa a animação personalizada no spike.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.spikeAnimEnabled = v
        if not v then
            G.tshAnim = false
            G.hidariAnim = false
        else
            local tipo = "TSH"
            if Window.Options["spikeAnimType"] then
                tipo = Window.Options["spikeAnimType"]:Get() or "TSH"
            end
            G.tshAnim = (tipo == "TSH")
            G.hidariAnim = (tipo == "Hidari")
        end
    end
})

VisualsTab:AddDropdown("spikeAnimType", {
    Title = "Type Spike Animation",
    Description = "Escolha o estilo da animação.",
    Icon = "thunder",
    Values = { "TSH", "Hidari" },
    Default = "TSH",
    Callback = function(v)
        if G.spikeAnimEnabled then
            G.tshAnim = (v == "TSH")
            G.hidariAnim = (v == "Hidari")
        end
    end
})

VisualsTab:AddSection("PLAYER CARD", "info")

VisualsTab:AddToggle("playerCard", {
    Title = "Player Card",
    Description = "Troca o player card.",
    Icon = "eye",
    Default = false,
    Callback = function(v)
        G.playerCard = v
        if v then gpEnablePlayerCard() else gpDisablePlayerCard() end
    end
})

VisualsTab:AddDropdown("playerCardSel", {
    Title = "Player Card Select",
    Description = "Card que será usado.",
    Icon = "eye",
    Values = gpLoadCardList(),
    Default = "UltimateChampionPlayerCard",
    Callback = function(v) G.playerCardSel = v end
})

VisualsTab:AddSection("SCORE EFFECT", "bolt")

VisualsTab:AddToggle("scoreEffect", {
    Title = "Score Effect",
    Description = "Troca o efeito do ponto.",
    Icon = "bolt",
    Default = false,
    Callback = function(v)
        G.scoreEffect = v
        if v then gpEnableHitEffect() else gpDisableHitEffect() end
    end
})

VisualsTab:AddDropdown("scoreEffectSel", {
    Title = "Score Effect Select",
    Description = "Efeito que será usado.",
    Icon = "bolt",
    Values = gpLoadEffectList(),
    Default = "SupernovaScoreEffect",
    Callback = function(v) G.scoreEffectSel = v end
})

VisualsTab:AddSection("ESP", "eye")

VisualsTab:AddToggle("espEn", {
    Title = "ESP",
    Description = "Uma linha na cabeça de todos.",
    Icon = "eye",
    Default = false,
    Callback = function(v)
        LHUI.ESPEnabled = v
        if _G.LunarESP then _G.LunarESP:Toggle(v) end
    end
})

VisualsTab:AddToggle("espNeon", {
    Title = "ESP Neon",
    Description = "Alterna o visual neon do ESP.",
    Icon = "sun",
    Default = false,
    Callback = function(v) LHUI.ESPNeon = v end
})

VisualsTab:AddSlider("espLineSize", {
    Title = "Distancia do ESP",
    Description = "Deslize de 0 até 80.",
    Icon = "ruler",
    Min = 0, Max = 80, Default = 10,
    Rounding = 0,
    Callback = function(v)
        LHUI.ESPLineSize = v
        if _G.LunarESP then
            _G.LunarESP.Cfg.MaxDist = math.max(v * 10, 100)
            _G.LunarESP.Cfg.Thickness = math.clamp(math.floor(v / 25) + 1, 1, 4)
        end
    end
})

VisualsTab:AddColorPicker("espColor", {
    Title = "Cor do ESP",
    Description = "Muda a cor da linha do ESP.",
    Icon = "palette",
    Default = Color3.fromRGB(193, 0, 255),
    Callback = function(color)
        LHUI.ThemeColor = color
        if _G.LunarESP then _G.LunarESP:SetColor(color) end
    end
})


VisualsTab:AddToggle("espBox", {
    Title = "Caixa",
    Description = "Caixa em volta do corpo.",
    Icon = "square",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Box = v end end
})

VisualsTab:AddToggle("espCorner", {
    Title = "Cantos",
    Description = "So as pontas da caixa.",
    Icon = "scan",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Corner = v end end
})

VisualsTab:AddToggle("espSkel", {
    Title = "Esqueleto",
    Description = "Ossos em tempo real, R6 e R15.",
    Icon = "bone",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Skeleton = v end end
})

VisualsTab:AddToggle("espChams", {
    Title = "Chams",
    Description = "Corpo inteiro pintado.",
    Icon = "user",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Chams = v end end
})

VisualsTab:AddToggle("espHealth", {
    Title = "Vida",
    Description = "Barra de vida ao lado.",
    Icon = "heart",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Health = v end end
})

VisualsTab:AddToggle("espName", {
    Title = "Nome",
    Description = "Nome acima do player.",
    Icon = "tag",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Name = v end end
})

VisualsTab:AddToggle("espDist", {
    Title = "Distancia",
    Description = "Distancia em metros.",
    Icon = "ruler",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Distance = v end end
})

VisualsTab:AddToggle("espTrace", {
    Title = "Tracer",
    Description = "Linha do centro da tela ate o alvo.",
    Icon = "git-branch",
    Default = false,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.Tracer = v end end
})

VisualsTab:AddToggle("espTeam", {
    Title = "Ignorar time",
    Description = "Nao desenha quem e do seu time.",
    Icon = "users",
    Default = true,
    Callback = function(v) if _G.LunarESP then _G.LunarESP.Cfg.TeamCheck = v end end
})

-- MISC SISTEMA

local Services = {}
pcall(function()
    local knit = ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit
    Services.Pack = knit.Services.PackService.RF
    Services.Level = knit.Services.LevelService
    Services.Quest = knit.Services.QuestService
    Services.Code = knit.Services.CodeService
end)

local function comprarItem(itemName)
    if not Services.Pack then return end
    local Open = Services.Pack:FindFirstChild("Open")
    if Open then Open:InvokeServer(itemName) end
end

local function MiscButton(parent, title, subtitle, acao, iconName)
    local button = parent:AddButton({
        Title = title,
        Description = subtitle,
        Icon = iconName or "wrench",
        ButtonText = "Executar",
        Variant = "ghost",
        Callback = function()
            pcall(function()
                if acao then acao() end
            end)
        end,
    })
    return button
end

-- GAME MODES PAGE

local GameModesTab = Window:AddTab({
    Title = "Game Modes",
    Icon = "game",
    Description = "Entre em qualquer modo."
})


GameModesTab:AddSection("GAMES", "game")

GameModeButton(GameModesTab, "Chaos Mode", "Entra no modo Caos", "ChaosMode")
GameModeButton(GameModesTab, "1v1 Mini Map", "Entra no mapa 1v1 Mini", "OnesMini")
GameModeButton(GameModesTab, "2v2 Ranked", "Entra na fila 2v2 Ranked", "Twos")
GameModeButton(GameModesTab, "3v3 Ranked", "Entra na fila 3v3 Ranked", "Threes")
GameModeButton(GameModesTab, "4v4 Ranked", "Entra na fila 4v4 Ranked", "Fours")
GameModeButton(GameModesTab, "6v6 Ranked", "Entra na fila 6v6 Ranked", "Sixes")
GameModeButton(GameModesTab, "Training", "Entra no modo Treino", "Training")

-- MISC PAGE

local MiscTab = Window:AddTab({
    Title = "Misc",
    Icon = "wrench",
    Description = "Compras, rewards e utilitários."
})


MiscTab:AddSection("BUYS", "coin")

MiscButton(MiscTab, "Buy Emote", "Compra emote.", function()
    comprarItem("Emote1")
end, "coin")

MiscButton(MiscTab, "Buy Effect", "Compra effect.", function()
    comprarItem("ScoreEffect1")
end, "coin")

MiscButton(MiscTab, "Buy Basic Ball", "Compra Basic.", function()
    comprarItem("Basic")
end, "coin")

MiscButton(MiscTab, "Buy Medium Ball", "Compra Medium.", function()
    comprarItem("Medium")
end, "coin")

MiscButton(MiscTab, "Buy Extreme Ball", "Compra Extreme.", function()
    comprarItem("Extreme")
end, "coin")

MiscTab:AddSection("REWARDS", "reward")
MiscButton(MiscTab, "Claim Level Rewards", "Recompensas level.", function()
    if not Services.Level then return end
    local RF = Services.Level:FindFirstChild("RF")
    if not RF then return end
    local claim = RF:FindFirstChild("ClaimLevelRewards")
    if claim then claim:InvokeServer() end
end, "reward")

MiscButton(MiscTab, "Claim Quest Rewards", "Recompensas quest.", function()
    if not Services.Quest then return end
    local RF = Services.Quest:FindFirstChild("RF")
    if not RF then return end
    local ClaimAll = RF:FindFirstChild("ClaimAll")
    if ClaimAll then ClaimAll:InvokeServer(true) end
end, "reward")

MiscButton(MiscTab, "Redeem All Codes", "Resgata todos os códigos novos automaticamente.", function()
    local function httpGetSafe(url)
        local ok, result = pcall(function() return game:HttpGet(url) end)
        if ok and type(result) == "string" and #result > 0 then
            return result
        end
        return nil
    end

    local function fetchCodes()
        local html = httpGetSafe("https://beebom.com/haikyuu-legends-codes/")
        if not html then return {} end
        local codes = {}
        local seen = {}
        for line in string.gmatch(html, "[^\r\n]+") do
            if string.find(line, "(NEW)") then
                local code = string.match(line, "(%u+[%u%d_]+)")
                if code and not seen[code] then
                    seen[code] = true
                    table.insert(codes, code)
                end
            end
            if #codes >= 3 then break end
        end
        return codes
    end

    local codes = fetchCodes()
    if #codes == 0 then
        print("[LEPO HUB] Nenhum código novo encontrado.")
        return
    end

    if not Services.Code then
        print("[LEPO HUB] CodeService não disponível.")
        return
    end

    local RF = Services.Code:FindFirstChild("RF")
    if not RF then return end
    local Redeem = RF:FindFirstChild("Redeem")
    if not Redeem then return end

    for _, code in ipairs(codes) do
        pcall(function()
            Redeem:InvokeServer(code)
        end)
        print("[LEPO HUB] Código resgatado: " .. code)
        task.wait(0.01)
    end
end, "reward")

-- NICK PERSONALIZADO
local Protect = {
    enabled = false,
    customName = "",
    originalName = "",
    originalTitle = "",
    notifConn = nil,
    notifConn2 = nil,
}

Protect.updateNametag = function()
    local char = Player.Character
    if not char then return end
    local nameTag = char:FindFirstChild("Nametag")
    if not nameTag then return end
    local label = nameTag:FindFirstChild("PlayerName")
    if not label or not label:IsA("TextLabel") then return end
    if Protect.enabled and Protect.customName ~= "" then
        label.Text = Protect.customName
    else
        label.Text = Player.Name
    end
end

Protect.updateTitle = function()
    if Protect.enabled and Protect.customName ~= "" then
        pcall(function()
            Player:SetAttribute("User_Title", "<font color='#FF0000'><b>Pro</b></font>")
        end)
    else
        Player:SetAttribute("User_Title", Protect.originalTitle or "")
    end
end

Protect.processNotification = function(notification)
    if not notification or not Protect.enabled or Protect.customName == "" then return end
    task.wait(0.2)
    local textLabel = notification:FindFirstChild("TextLabel")
    if not textLabel then
        for _, child in ipairs(notification:GetDescendants()) do
            if child:IsA("TextLabel") then textLabel = child break end
        end
    end
    if not textLabel then return end
    local text = textLabel.Text or ""
    if string.find(text, Player.Name, 1, true) then
        textLabel.Text = string.gsub(text, Player.Name, Protect.customName)
    end
    if string.find(text, Player.DisplayName, 1, true) then
        textLabel.Text = string.gsub(textLabel.Text, Player.DisplayName, Protect.customName)
    end
end

Protect.protectPlayerCard = function()
    if not Protect.enabled or Protect.customName == "" then return end
    local playerName = string.upper(Player.Name)
    local displayUpper = string.upper(Player.DisplayName)
    local flashFrame = Player.PlayerGui:FindFirstChild("Interface")
    if flashFrame then
        flashFrame = flashFrame:FindFirstChild("Persistent")
        if flashFrame then flashFrame = flashFrame:FindFirstChild("FlashPlayerCardFrame") end
    end
    if not flashFrame then return end
    -- Procura QUALQUER TextLabel com o nome dentro
    for _, lbl in ipairs(flashFrame:GetDescendants()) do
        if lbl:IsA("TextLabel") or lbl:IsA("TextButton") then
            local txt = lbl.Text or ""
            local up = string.upper(txt)
            if string.find(up, playerName, 1, true) then
                lbl.Text = string.gsub(txt, Player.Name, Protect.customName)
            end
            if string.find(string.upper(lbl.Text), displayUpper, 1, true) then
                lbl.Text = string.gsub(lbl.Text, Player.DisplayName, Protect.customName)
            end
        end
    end
end

Protect.setupNotifications = function()
    if Protect.notifConn then Protect.notifConn:Disconnect() Protect.notifConn = nil end
    if Protect.notifConn2 then Protect.notifConn2:Disconnect() Protect.notifConn2 = nil end
    local gui = Player.PlayerGui:FindFirstChild("Interface")
    if gui then
        gui = gui:FindFirstChild("Persistent")
        if gui then gui = gui:FindFirstChild("Notifications") end
    end
    if not gui then return end
    for _, child in ipairs(gui:GetChildren()) do Protect.processNotification(child) end
    Protect.notifConn = gui.ChildAdded:Connect(function(child)
        task.wait(0.2)
        Protect.processNotification(child)
    end)
    Protect.notifConn2 = gui.DescendantAdded:Connect(function(child)
        if child:IsA("TextLabel") then
            task.wait(0.1)
            local text = child.Text or ""
            if Protect.enabled and Protect.customName ~= "" then
                if string.find(text, Player.Name, 1, true) then
                    child.Text = string.gsub(text, Player.Name, Protect.customName)
                end
                if string.find(child.Text, Player.DisplayName, 1, true) then
                    child.Text = string.gsub(child.Text, Player.DisplayName, Protect.customName)
                end
            end
        end
    end)
end

Protect.stopNotifications = function()
    if Protect.notifConn then Protect.notifConn:Disconnect() Protect.notifConn = nil end
    if Protect.notifConn2 then Protect.notifConn2:Disconnect() Protect.notifConn2 = nil end
end

Protect.apply = function(name)
    Protect.customName = tostring(name or "")
    Protect.enabled = (Protect.customName ~= "")
    Protect.updateNametag()
    Protect.updateTitle()
    if Protect.enabled then
        Protect.setupNotifications()
        Protect.protectPlayerCard()
    else
        Protect.stopNotifications()
    end
end

if Protect.originalName == "" then Protect.originalName = Player.Name end
if Protect.originalTitle == "" then
    local ok, t = pcall(function() return Player:GetAttribute("User_Title") end)
    Protect.originalTitle = ok and t or ""
end

Player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if Protect.enabled then
        Protect.updateNametag()
        Protect.updateTitle()
    end
end)

task.spawn(function()
    while true do
        task.wait(0.3)
        if Protect.enabled and Protect.customName ~= "" then
            pcall(Protect.protectPlayerCard)
        end
    end
end)

-- SEGURANÇA SISTEMA

local AntiKick = { enabled = false, oldNamecall = nil, oldIndex = nil, installed = false }

local antiKickKeywords = {
    "kick", "ban", "anticheat", "anti_cheat", "detect", "hack", "exploit",
    "flag", "punish", "security", "stun", "ragdoll", "verify", "validate",
    "report", "sanity", "integrity", "watchdog", "monitor", "alert",
    "violation", "suspect", "speedcheck", "positioncheck", "velocitycheck",
    "flyhack", "nocliphack", "godmode", "teleport_block", "unauthorized"
}

local function isBlocked(name)
    local n = name:lower():gsub("[%s%-_]", "")
    for _, kw in ipairs(antiKickKeywords) do
        if n:find(kw, 1, true) then return true end
    end
    return false
end

local function installAntiKick()
    if AntiKick.installed then return end
    if not (getrawmetatable and setreadonly and getnamecallmethod and newcclosure) then
        print("[LEPO HUB] Anti-Kick: executor limitado")
        return
    end
    local mt = getrawmetatable(game)
    AntiKick.oldNamecall = mt.__namecall
    AntiKick.oldIndex = mt.__index
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if AntiKick.enabled and method == "Kick" then
            if self == Player or (Player.Character and self == Player.Character) then
                print("[LEPO HUB] Anti-Kick: Kick bloqueado!")
                return nil
            end
        end
        if AntiKick.enabled and (method == "FireServer" or method == "InvokeServer") then
            local name = tostring(self)
            if isBlocked(name) then
                print("[LEPO HUB] Anti-Kick: Remote bloqueado: " .. name:sub(1, 40))
                return nil
            end
        end
        if AntiKick.oldNamecall then return AntiKick.oldNamecall(self, ...) end
        return self[method](self, ...)
    end)
    mt.__index = newcclosure(function(self, key)
        if AntiKick.enabled and (self == Player or (Player.Character and self == Player.Character)) then
            if key == "Kick" or key == "Remove" or key == "Destroy" then
                return function() end
            end
        end
        if AntiKick.oldIndex then return AntiKick.oldIndex(self, key) end
        return nil
    end)
    setreadonly(mt, true)
    AntiKick.installed = true
end

-- Anti Teleport
local AntiTeleport = { enabled = false, connection = nil }

local function startAntiTeleport()
    if AntiTeleport.connection then AntiTeleport.connection:Disconnect() end
    local lastPos = nil
    AntiTeleport.connection = RunService.RenderStepped:Connect(function()
        if not AntiTeleport.enabled then
            if AntiTeleport.connection then AntiTeleport.connection:Disconnect() AntiTeleport.connection = nil end
            return
        end
        local char = Player.Character
        if not char then return end
        local h = char:FindFirstChild("HumanoidRootPart")
        if not h then return end
        if lastPos == nil then lastPos = h.Position return end
        if (h.Position - lastPos).Magnitude > 200 then
            h.CFrame = CFrame.new(lastPos)
        else
            lastPos = h.Position
        end
    end)
end

local function stopAntiTeleport()
    if AntiTeleport.connection then AntiTeleport.connection:Disconnect() AntiTeleport.connection = nil end
end

-- Anti AFK
local AntiAFK = { enabled = false, connection = nil }

local function startAntiAfk()
    local VirtualUser = pcall(function() return game:GetService("VirtualUser") end) and game:GetService("VirtualUser") or nil
    local VirtualInputManager = pcall(function() return game:GetService("VirtualInputManager") end) and game:GetService("VirtualInputManager") or nil
    if not VirtualUser then return end
    if AntiAFK.connection then task.cancel(AntiAFK.connection) end
    AntiAFK.connection = task.spawn(function()
        while AntiAFK.enabled do
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
                local char = Player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    local h = char.HumanoidRootPart
                    local ocf = h.CFrame
                    h.CFrame = ocf + Vector3.new(0, 0, 0.005)
                    task.wait(0.1)
                    h.CFrame = ocf
                end
                if VirtualInputManager then
                    VirtualInputManager:SendKeyEvent(true, "W", false, game)
                    task.wait(0.01)
                    VirtualInputManager:SendKeyEvent(false, "W", false, game)
                end
            end)
            task.wait(50)
        end
    end)
end

local function stopAntiAfk()
    if AntiAFK.connection then task.cancel(AntiAFK.connection) AntiAFK.connection = nil end
end

-- JERSEYS SISTEMA
G.jerseyEnabled = false
G.jerseySelected = "DragonTuxedoJersey"
G.jerseyOriginalClothes = {}
G.jerseyList = {}

local function gpLoadJerseyList()
    G.jerseyList = {}
    local seen = {}
    
    -- Tenta pegar do Content.Item.Entities
    local content = ReplicatedStorage:FindFirstChild("Content")
    local itemFolder = content and content:FindFirstChild("Item")
    local entities = itemFolder and itemFolder:FindFirstChild("Entities")
    
    if entities then
        for _, module in ipairs(entities:GetChildren()) do
            if module:IsA("ModuleScript") then
                local okItem, itemData = pcall(require, module)
                local itemName = module.Name
                local isJersey = string.match(itemName, "Jersey") ~= nil
                    or (okItem and type(itemData) == "table" and itemData.Type == "Jersey")
                if isJersey and not seen[itemName] then
                    seen[itemName] = true
                    table.insert(G.jerseyList, itemName)
                end
            end
        end
    end
    
    -- Fallback: pasta Assets.Jersey
    if #G.jerseyList == 0 then
        local assets = ReplicatedStorage:FindFirstChild("Assets")
        local jerseyFolder = assets and assets:FindFirstChild("Jersey")
        if jerseyFolder then
            for _, child in ipairs(jerseyFolder:GetChildren()) do
                if not seen[child.Name] then
                    seen[child.Name] = true
                    table.insert(G.jerseyList, child.Name)
                end
            end
        end
    end
    
    table.sort(G.jerseyList)
    if #G.jerseyList == 0 then
        table.insert(G.jerseyList, "DragonTuxedoJersey")
    end
    return G.jerseyList
end
gpLoadJerseyList()

-- Salva a roupa original do personagem
local function gpSaveOriginalClothes(char)
    if not char then return end
    local saved = {}
    for _, child in ipairs(char:GetChildren()) do
        if child.Name == "JerseyFront" or child.Name == "JerseyBack"
            or child:IsA("Clothing") or child:IsA("ShirtGraphic") then
            table.insert(saved, child:Clone())
        end
    end
    G.jerseyOriginalClothes[char] = saved
end

-- Restaura a roupa original
local function gpRestoreOriginalClothes(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name == "JerseyFront" or child.Name == "JerseyBack"
            or child:IsA("Clothing") or child:IsA("ShirtGraphic") then
            child:Destroy()
        end
    end
    local saved = G.jerseyOriginalClothes[char]
    if saved then
        for _, item in ipairs(saved) do
            local clone = item:Clone()
            if clone:IsA("SurfaceGui") then
                clone.Adornee = char:FindFirstChild("UpperTorso")
            end
            clone.Parent = char
        end
        G.jerseyOriginalClothes[char] = nil
    end
end

-- Aplica a jersey no personagem
local function gpApplyJersey(jerseyId, teamName)
    local char = Player.Character
    if not char or not char:FindFirstChild("UpperTorso") then return false end
    
    local assets = ReplicatedStorage:FindFirstChild("Assets")
    assets = assets and assets:FindFirstChild("Jersey")
    if not assets then return false end
    
    -- Salva a roupa original se ainda não salvou
    if not G.jerseyOriginalClothes[char] then
        gpSaveOriginalClothes(char)
    end
    
    local okTools, jerseyTools = pcall(require, ReplicatedStorage.Tools.Jersey)
    if not okTools or type(jerseyTools) ~= "table" or not jerseyTools.set then
        return false
    end
    
    local okSet, err = pcall(jerseyTools.set, {
        Player = Player,
        Character = char,
        Id = jerseyId,
        TeamName = teamName,
    })
    
    if not okSet then
        warn("[LEPO HUB] Jersey apply failed: " .. tostring(err))
        return false
    end
    return true
end

-- Função auxiliar que detecta o time da jersey
local function gpDetectJerseyTeam()
    local char = Player.Character
    if not char then return nil end
    local shirt = char:FindFirstChildOfClass("Shirt")
    if not shirt then return nil end
    
    local assets = ReplicatedStorage:FindFirstChild("Assets")
    assets = assets and assets:FindFirstChild("Jersey")
    if not assets then return nil end
    
    for _, folder in ipairs(assets:GetChildren()) do
        for _, item in ipairs(folder:GetChildren()) do
            local shirtItem = item:FindFirstChild("Shirt")
            if shirtItem and shirtItem:IsA("Shirt") and shirtItem.ShirtTemplate == shirt.ShirtTemplate then
                return item.Name
            end
        end
    end
    return nil
end

-- Loop de reaplicação
task.spawn(function()
    while task.wait(2) do
        if G.jerseyEnabled and G.jerseySelected then
            pcall(function()
                local char = Player.Character
                if char and char:FindFirstChild("UpperTorso") then
                    gpApplyJersey(G.jerseySelected, gpDetectJerseyTeam())
                end
            end)
        end
    end
end)

-- Ao respawnar, reaplica se estiver ligado
Player.CharacterAdded:Connect(function(char)
    task.wait(1)
    if G.jerseyEnabled and G.jerseySelected then
        pcall(function()
            gpApplyJersey(G.jerseySelected, gpDetectJerseyTeam())
        end)
    end
end)

-- JERSEYS PAGE
local JerseysTab = Window:AddTab({
    Title = "Jerseys",
    Icon = "clothing",
    Description = "Troca a aparência da jersey."
})


JerseysTab:AddSection("JERSEY", "clothing")

JerseysTab:AddToggle("jerseyEn", {
    Title = "Ativar Jersey",
    Description = "Aplica a jersey visualmente.",
    Icon = "clothing",
    Default = false,
    Callback = function(v)
        G.jerseyEnabled = v
        if not v then pcall(gpRestoreOriginalClothes, Player.Character) end
    end
})

JerseysTab:AddDropdown("jerseySel", {
    Title = "Selecionar Jersey",
    Description = "Escolha uma jersey.",
    Icon = "clothing",
    Values = gpLoadJerseyList(),
    Default = "DragonTuxedoJersey",
    Callback = function(v)
        G.jerseySelected = v
        if G.jerseyEnabled then
            pcall(function() gpApplyJersey(G.jerseySelected, gpDetectJerseyTeam()) end)
        end
    end
})

-- CONFIG PAGE

local ConfigTab = Window:AddTab({
    Title = "Config",
    Icon = "settings",
    Description = "Cores e configurações."
})


ConfigTab:AddSection("NICK", "pencil")
ConfigTab:AddInput("nickCustom", {
    Title = "Nick Personalizado",
    Description = "Digite pra trocar seu nome. Apague pra voltar.",
    Icon = "pencil",
    Placeholder = "Digite o nome...",
    Callback = function(v) Protect.apply(v) end
})

ConfigTab:AddSection("CORES", "pencil")

-- pra Usar se precisar (só apagar os --):
-- ConfigTab:AddColorPicker("Accent", {
--    Title = "Cor do Tema",
--    Description = "Escolha a cor principal.",
--    Icon = "palette",
--    Default = Color3.fromRGB(193, 0, 255),
--    Callback = function(color) Window:SetAccent(color) end
--})

ConfigTab:AddDropdown("Theme", {
    Title = "Tema",
    Description = "Escolha um tema pronto.",
    Icon = "palette",
    Values = Window:GetThemes(),
    Default = "Dark",
    Callback = function(theme) Window:SetTheme(theme) end
})

ConfigTab:AddDropdown("Ambient", {
    Title = "Background Effect",
    Description = "Escolha um efeito de fundo.",
    Icon = "bolt",
    Values = Window:GetAmbientVariants(),
    Default = "particles",
    Callback = function(effect) Window:SetAmbient(effect) end
})

ConfigTab:AddDropdown("BorderFx", {
    Title = "Border Effect",
    Description = "Efeito da borda.",
    Icon = "thunder",
    Values = { "flow", "rgb", "off" },
    Default = "flow",
    Callback = function(fx) Window:SetBorderFx(fx) end
})

-- SEGURANCA PAGE

local SecurityTab = Window:AddTab({
    Title = "Security",
    Icon = "shield",
    Description = "Proteções."
})


SecurityTab:AddSection("SEGURANCA", "shield")

SecurityTab:AddToggle("antiKick", {
    Title = "Anti-Kick",
    Description = "Bloqueia tentativas de kick.",
    Icon = "shield",
    Default = false,
    Callback = function(v)
        AntiKick.enabled = v
        if v then installAntiKick() end
    end
})

SecurityTab:AddToggle("antiAC", {
    Title = "Anti-AC (Anti-Cheat)",
    Description = "Bloqueia remotes suspeitos.",
    Icon = "shield",
    Default = false,
    Callback = function(v)
        AntiKick.enabled = v
        if v then installAntiKick() end
    end
})

SecurityTab:AddToggle("antiTeleport", {
    Title = "Anti-Teleport",
    Description = "Impede teleportes forçados.",
    Icon = "shield",
    Default = false,
    Callback = function(v)
        AntiTeleport.enabled = v
        if v then startAntiTeleport() else stopAntiTeleport() end
    end
})

SecurityTab:AddToggle("antiAfk", {
    Title = "Anti-AFK",
    Description = "Mantém você sempre conectado.",
    Icon = "shield",
    Default = false,
    Callback = function(v)
        AntiAFK.enabled = v
        if v then startAntiAfk() else stopAntiAfk() end
    end
})

SecurityTab:AddButton({
    Title = "Rejoin",
    Description = "Reconecta no servidor.",
    Icon = "home",
    ButtonText = "Rejoin",
    Variant = "ghost",
    Callback = function() TeleportService:Teleport(game.PlaceId) end
})

-- CRÉDITOS PAGE

-- ===== IDIOMAS (PT / EN / FR / IT / 中文) =====
do
    local D = {
        ["Auto Farm XP"]={pt="Auto Farm XP",en="Auto Farm XP",fr="Auto Farm XP",it="Auto Farm XP",zh="自动刷经验"},
        ["Ativar Hitbox"]={pt="Ativar Hitbox",en="Enable Hitbox",fr="Activer Hitbox",it="Attiva Hitbox",zh="开启碰撞箱"},
        ["Ativar Jersey"]={pt="Ativar Jersey",en="Enable Jersey",fr="Activer Maillot",it="Attiva Maglia",zh="开启球衣"},
        ["Hitbox Toggle (Keybind)"]={pt="Hitbox (Tecla)",en="Hitbox (Keybind)",fr="Hitbox (Touche)",it="Hitbox (Tasto)",zh="碰撞箱(热键)"},
        ["Tamanho da Hitbox"]={pt="Tamanho da Hitbox",en="Hitbox Size",fr="Taille Hitbox",it="Dimensione Hitbox",zh="碰撞箱大小"},
        ["Transparência da Hitbox"]={pt="Transparência da Hitbox",en="Hitbox Transparency",fr="Transparence Hitbox",it="Trasparenza Hitbox",zh="碰撞箱透明度"},
        ["Cor da Hitbox"]={pt="Cor da Hitbox",en="Hitbox Color",fr="Couleur Hitbox",it="Colore Hitbox",zh="碰撞箱颜色"},
        ["Auto Style Spin"]={pt="Auto Style Spin",en="Auto Style Spin",fr="Spin Style Auto",it="Spin Stile Auto",zh="自动风格抽取"},
        ["Auto Ability Spin"]={pt="Auto Ability Spin",en="Auto Ability Spin",fr="Spin Capacité Auto",it="Spin Abilità Auto",zh="自动能力抽取"},
        ["Tipo de Spin"]={pt="Tipo de Spin",en="Spin Type",fr="Type de Spin",it="Tipo di Spin",zh="抽取类型"},
        ["Estilo Alvo"]={pt="Estilo Alvo",en="Target Style",fr="Style Cible",it="Stile Obiettivo",zh="目标风格"},
        ["Habilidade Alvo"]={pt="Habilidade Alvo",en="Target Ability",fr="Capacité Cible",it="Abilità Obiettivo",zh="目标能力"},
        ["Auto Rollback"]={pt="Auto Rollback",en="Auto Rollback",fr="Rollback Auto",it="Rollback Auto",zh="自动回滚"},
        ["Data Rollback (Manual)"]={pt="Rollback de Dados (Manual)",en="Data Rollback (Manual)",fr="Rollback Données (Manuel)",it="Rollback Dati (Manuale)",zh="数据回滚(手动)"},
        ["Rollback Style Alvo"]={pt="Rollback Estilo Alvo",en="Rollback Target Style",fr="Rollback Style Cible",it="Rollback Stile Obiettivo",zh="回滚目标风格"},
        ["Rollback Ability Alvo"]={pt="Rollback Habilidade Alvo",en="Rollback Target Ability",fr="Rollback Capacité Cible",it="Rollback Abilità Obiettivo",zh="回滚目标能力"},
        ["Silent Spike"]={pt="Silent Spike",en="Silent Spike",fr="Spike Silencieux",it="Spike Silenzioso",zh="静默扣球"},
        ["Silent Spike (Keybind)"]={pt="Silent Spike (Tecla)",en="Silent Spike (Keybind)",fr="Spike Silencieux (Touche)",it="Spike Silenzioso (Tasto)",zh="静默扣球(热键)"},
        ["Redirect Spike"]={pt="Redirect Spike",en="Redirect Spike",fr="Redirection Spike",it="Reindirizza Spike",zh="重定向扣球"},
        ["Fake Spike"]={pt="Fake Spike",en="Fake Spike",fr="Faux Spike",it="Finta Spike",zh="假扣球"},
        ["Sanju Tilt"]={pt="Sanju Tilt",en="Sanju Tilt",fr="Sanju Tilt",it="Sanju Tilt",zh="Sanju倾斜"},
        ["Max Charges"]={pt="Cargas Máximas",en="Max Charges",fr="Charges Max",it="Cariche Max",zh="最大蓄力"},
        ["Max Serve"]={pt="Saque Máximo",en="Max Serve",fr="Service Max",it="Servizio Max",zh="最大发球"},
        ["Aim Set"]={pt="Aim Set",en="Aim Set",fr="Aim Set",it="Aim Set",zh="瞄准传球"},
        ["Aim Set Mode"]={pt="Modo Aim Set",en="Aim Set Mode",fr="Mode Aim Set",it="Modo Aim Set",zh="瞄准传球模式"},
        ["Aim Set (Keybind)"]={pt="Aim Set (Tecla)",en="Aim Set (Keybind)",fr="Aim Set (Touche)",it="Aim Set (Tasto)",zh="瞄准传球(热键)"},
        ["Auto Set"]={pt="Auto Set",en="Auto Set",fr="Auto Set",it="Auto Set",zh="自动传球"},
        ["Auto Set Mode"]={pt="Modo Auto Set",en="Auto Set Mode",fr="Mode Auto Set",it="Modo Auto Set",zh="自动传球模式"},
        ["Auto Set (Keybind)"]={pt="Auto Set (Tecla)",en="Auto Set (Keybind)",fr="Auto Set (Touche)",it="Auto Set (Tasto)",zh="自动传球(热键)"},
        ["Auto Counter"]={pt="Auto Counter",en="Auto Counter",fr="Auto Contre",it="Auto Contro",zh="自动防守"},
        ["Auto Corner"]={pt="Auto Corner",en="Auto Corner",fr="Auto Corner",it="Auto Corner",zh="自动角球"},
        ["Auto Corner Side"]={pt="Lado do Auto Corner",en="Auto Corner Side",fr="Côté Auto Corner",it="Lato Auto Corner",zh="自动角球方向"},
        ["Auto Corner Depth"]={pt="Profundidade Auto Corner",en="Auto Corner Depth",fr="Profondeur Auto Corner",it="Profondità Auto Corner",zh="自动角球深度"},
        ["Counter Auto Jump"]={pt="Counter Auto Jump",en="Counter Auto Jump",fr="Contre Saut Auto",it="Contro Salto Auto",zh="防守自动跳"},
        ["Counter Move"]={pt="Movimento do Counter",en="Counter Move",fr="Mouvement Contre",it="Movimento Contro",zh="防守移动"},
        ["Auto Tilt"]={pt="Auto Tilt",en="Auto Tilt",fr="Auto Tilt",it="Auto Tilt",zh="自动倾斜"},
        ["Lead Feet"]={pt="Lead Feet",en="Lead Feet",fr="Lead Feet",it="Lead Feet",zh="领先步伐"},
        ["Lead Feet (Keybind)"]={pt="Lead Feet (Tecla)",en="Lead Feet (Keybind)",fr="Lead Feet (Touche)",it="Lead Feet (Tasto)",zh="领先步伐(热键)"},
        ["Akari Dash"]={pt="Akari Dash",en="Akari Dash",fr="Akari Dash",it="Akari Dash",zh="Akari冲刺"},
        ["Akari Dash (Keybind)"]={pt="Akari Dash (Tecla)",en="Akari Dash (Keybind)",fr="Akari Dash (Touche)",it="Akari Dash (Tasto)",zh="Akari冲刺(热键)"},
        ["Kisuki Charge"]={pt="Kisuki Charge",en="Kisuki Charge",fr="Kisuki Charge",it="Kisuki Charge",zh="Kisuki蓄力"},
        ["Kisuki Dive"]={pt="Kisuki Dive",en="Kisuki Dive",fr="Kisuki Dive",it="Kisuki Dive",zh="Kisuki扑救"},
        ["Kazana Jump"]={pt="Kazana Jump",en="Kazana Jump",fr="Kazana Jump",it="Kazana Jump",zh="Kazana跳跃"},
        ["Direcional Jump"]={pt="Salto Direcional",en="Directional Jump",fr="Saut Directionnel",it="Salto Direzionale",zh="定向跳"},
        ["Redirect Jump"]={pt="Salto Redirect",en="Redirect Jump",fr="Saut Redirigé",it="Salto Reindirizzato",zh="重定向跳"},
        ["Color Jump"]={pt="Salto Colorido",en="Color Jump",fr="Saut Couleur",it="Salto Colore",zh="彩色跳"},
        ["Jump Power Multiplier"]={pt="Multiplicador de Salto",en="Jump Power Multiplier",fr="Multiplicateur Saut",it="Moltiplicatore Salto",zh="跳跃倍率"},
        ["Speed Multiplier"]={pt="Multiplicador de Velocidade",en="Speed Multiplier",fr="Multiplicateur Vitesse",it="Moltiplicatore Velocità",zh="速度倍率"},
        ["Dive Speed Multiplier"]={pt="Multiplicador de Mergulho",en="Dive Speed Multiplier",fr="Multiplicateur Plongeon",it="Moltiplicatore Tuffo",zh="扑救速度倍率"},
        ["Animation Spike"]={pt="Animação de Spike",en="Spike Animation",fr="Animation de Spike",it="Animazione Spike",zh="扣球动画"},
        ["Type Spike Animation"]={pt="Tipo de Animação",en="Spike Animation Type",fr="Type d'Animation",it="Tipo Animazione",zh="扣球动画类型"},
        ["ESP Neon"]={pt="ESP Neon",en="Neon ESP",fr="ESP Néon",it="ESP Neon",zh="霓虹透视"},
        ["Cor do ESP"]={pt="Cor do ESP",en="ESP Color",fr="Couleur ESP",it="Colore ESP",zh="透视颜色"},
        ["Distancia do ESP"]={pt="Distância do ESP",en="ESP Distance",fr="Distance ESP",it="Distanza ESP",zh="透视距离"},
        ["Ball Trajectory"]={pt="Trajetória da Bola",en="Ball Trajectory",fr="Trajectoire Balle",it="Traiettoria Palla",zh="球路轨迹"},
        ["Landing Marker"]={pt="Marcador de Queda",en="Landing Marker",fr="Marqueur d'Atterrissage",it="Marcatore Caduta",zh="落点标记"},
        ["Time to Land"]={pt="Tempo para Cair",en="Time to Land",fr="Temps d'Atterrissage",it="Tempo di Caduta",zh="落地时间"},
        ["Look Ahead"]={pt="Olhar à Frente",en="Look Ahead",fr="Regarder Devant",it="Guarda Avanti",zh="预判"},
        ["Ball Skin"]={pt="Skin da Bola",en="Ball Skin",fr="Skin de Balle",it="Skin Palla",zh="球皮肤"},
        ["Ball Changer"]={pt="Trocar Bola",en="Ball Changer",fr="Changeur de Balle",it="Cambia Palla",zh="换球"},
        ["Score Effect"]={pt="Efeito de Ponto",en="Score Effect",fr="Effet de Score",it="Effetto Punteggio",zh="得分特效"},
        ["Score Effect Select"]={pt="Selecionar Efeito",en="Select Score Effect",fr="Choisir Effet",it="Seleziona Effetto",zh="选择得分特效"},
        ["Player Card"]={pt="Player Card",en="Player Card",fr="Carte Joueur",it="Carta Giocatore",zh="球员卡"},
        ["Player Card Select"]={pt="Selecionar Player Card",en="Select Player Card",fr="Choisir Carte",it="Seleziona Carta",zh="选择球员卡"},
        ["Nick Personalizado"]={pt="Nick Personalizado",en="Custom Nick",fr="Pseudo Perso",it="Nick Personalizzato",zh="自定义昵称"},
        ["Jerseys"]={pt="Camisas",en="Jerseys",fr="Maillots",it="Maglie",zh="球衣"},
        ["Selecionar Jersey"]={pt="Selecionar Camisa",en="Select Jersey",fr="Choisir Maillot",it="Seleziona Maglia",zh="选择球衣"},
        ["Background Effect"]={pt="Efeito de Fundo",en="Background Effect",fr="Effet de Fond",it="Effetto Sfondo",zh="背景特效"},
        ["Border Effect"]={pt="Efeito de Borda",en="Border Effect",fr="Effet de Bordure",it="Effetto Bordo",zh="边框特效"},
        ["Cor do Tema"]={pt="Cor do Tema",en="Theme Color",fr="Couleur Thème",it="Colore Tema",zh="主题颜色"},
        ["Tema"]={pt="Tema",en="Theme",fr="Thème",it="Tema",zh="主题"},
        ["Cooldown"]={pt="Recarga",en="Cooldown",fr="Recharge",it="Ricarica",zh="冷却"},
        ["Rejoin"]={pt="Reentrar",en="Rejoin",fr="Rejoindre",it="Rientra",zh="重进"},
        ["Desync"]={pt="Desync",en="Desync",fr="Desync",it="Desync",zh="延迟"},
        ["Anti-Kick"]={pt="Anti-Kick",en="Anti-Kick",fr="Anti-Kick",it="Anti-Kick",zh="防踢"},
        ["Anti-AFK"]={pt="Anti-AFK",en="Anti-AFK",fr="Anti-AFK",it="Anti-AFK",zh="防挂机"},
        ["Anti-Teleport"]={pt="Anti-Teleport",en="Anti-Teleport",fr="Anti-Téléport",it="Anti-Teleport",zh="防传送"},
        ["Anti-AC (Anti-Cheat)"]={pt="Anti-AC (Anti-Cheat)",en="Anti-AC (Anti-Cheat)",fr="Anti-AC (Anti-Triche)",it="Anti-AC (Anti-Cheat)",zh="反作弊"},
        ["Farm"]={pt="Farm",en="Farm",fr="Farm",it="Farm",zh="刷取"},
        ["Hitbox"]={pt="Hitbox",en="Hitbox",fr="Hitbox",it="Hitbox",zh="碰撞箱"},
        ["Spin"]={pt="Spin",en="Spin",fr="Spin",it="Spin",zh="抽取"},
        ["Move"]={pt="Movimento",en="Move",fr="Mouvement",it="Movimento",zh="移动"},
        ["Skills"]={pt="Habilidades",en="Skills",fr="Compétences",it="Abilità",zh="技能"},
        ["Visuals"]={pt="Visual",en="Visuals",fr="Visuels",it="Grafica",zh="视觉"},
        ["Game Modes"]={pt="Modos de Jogo",en="Game Modes",fr="Modes de Jeu",it="Modalità",zh="游戏模式"},
        ["Misc"]={pt="Diversos",en="Misc",fr="Divers",it="Vari",zh="杂项"},
        ["Config"]={pt="Config",en="Config",fr="Config",it="Config",zh="设置"},
        ["Security"]={pt="Segurança",en="Security",fr="Sécurité",it="Sicurezza",zh="安全"},
        ["Créditos"]={pt="Créditos",en="Credits",fr="Crédits",it="Crediti",zh="鸣谢"},
        ["LEPO HUB"]={pt="SHADOW",en="SHADOW",fr="SHADOW",it="SHADOW",zh="SHADOW"},
        ["Volleyball Legends - Shadow"]={pt="Volleyball Legends - Shadow",en="Volleyball Legends - Shadow",fr="Volleyball Legends - Shadow",it="Volleyball Legends - Shadow",zh="Volleyball Legends - Shadow"},
        ["AUTO FARM"]={pt="AUTO FARM",en="AUTO FARM",fr="AUTO FARM",it="AUTO FARM",zh="自动刷取"},
        ["HITBOX"]={pt="HITBOX",en="HITBOX",fr="HITBOX",it="HITBOX",zh="碰撞箱"},
        ["AUTO STYLE SPIN"]={pt="AUTO STYLE SPIN",en="AUTO STYLE SPIN",fr="AUTO STYLE SPIN",it="AUTO STYLE SPIN",zh="自动风格抽取"},
        ["AUTO ABILITY SPIN"]={pt="AUTO ABILITY SPIN",en="AUTO ABILITY SPIN",fr="AUTO ABILITY SPIN",it="AUTO ABILITY SPIN",zh="自动能力抽取"},
        ["MANUAL"]={pt="MANUAL",en="MANUAL",fr="MANUEL",it="MANUALE",zh="手动"},
        ["AUTO ROLLBACK"]={pt="AUTO ROLLBACK",en="AUTO ROLLBACK",fr="AUTO ROLLBACK",it="AUTO ROLLBACK",zh="自动回滚"},
        ["SPIKE"]={pt="SPIKE",en="SPIKE",fr="SPIKE",it="SPIKE",zh="扣球"},
        ["TILT & SETS"]={pt="TILT & SETS",en="TILT & SETS",fr="TILT & SETS",it="TILT & SETS",zh="倾斜与传球"},
        ["AUTO COUNTER"]={pt="AUTO COUNTER",en="AUTO COUNTER",fr="AUTO COUNTER",it="AUTO COUNTER",zh="自动防守"},
        ["AUTO CORNER"]={pt="AUTO CORNER",en="AUTO CORNER",fr="AUTO CORNER",it="AUTO CORNER",zh="自动角球"},
        ["ATRIBUTOS"]={pt="ATRIBUTOS",en="ATTRIBUTES",fr="ATTRIBUTS",it="ATTRIBUTI",zh="属性"},
        ["JUMP"]={pt="SALTO",en="JUMP",fr="SAUT",it="SALTO",zh="跳跃"},
        ["ANIMATIONS"]={pt="ANIMAÇÕES",en="ANIMATIONS",fr="ANIMATIONS",it="ANIMAZIONI",zh="动画"},
        ["HABILIDADES"]={pt="HABILIDADES",en="ABILITIES",fr="CAPACITÉS",it="ABILITÀ",zh="能力"},
        ["BALLS"]={pt="BOLAS",en="BALLS",fr="BALLES",it="PALLE",zh="球"},
        ["SCORE EFFECT"]={pt="EFEITO DE PONTO",en="SCORE EFFECT",fr="EFFET DE SCORE",it="EFFETTO PUNTEGGIO",zh="得分特效"},
        ["PLAYER CARD"]={pt="PLAYER CARD",en="PLAYER CARD",fr="CARTE JOUEUR",it="CARTA GIOCATORE",zh="球员卡"},
        ["NICK"]={pt="NICK",en="NICK",fr="PSEUDO",it="NICK",zh="昵称"},
        ["JERSEY"]={pt="CAMISA",en="JERSEY",fr="MAILLOT",it="MAGLIA",zh="球衣"},
        ["CORES"]={pt="CORES",en="COLORS",fr="COULEURS",it="COLORI",zh="颜色"},
        ["GAMES"]={pt="JOGOS",en="GAMES",fr="JEUX",it="GIOCHI",zh="游戏"},
        ["BUYS"]={pt="COMPRAS",en="BUYS",fr="ACHATS",it="ACQUISTI",zh="购买"},
        ["REWARDS"]={pt="RECOMPENSAS",en="REWARDS",fr="RÉCOMPENSES",it="RICAMBI",zh="奖励"},
        ["MAXES"]={pt="MÁXIMOS",en="MAXES",fr="MAX",it="MAX",zh="最大"},
        ["SEGURANCA"]={pt="SEGURANÇA",en="SECURITY",fr="SÉCURITÉ",it="SICUREZZA",zh="安全"},
        ["DESENVOLVEDORES"]={pt="DESENVOLVEDORES",en="DEVELOPERS",fr="DÉVELOPPEURS",it="SVILUPPATORI",zh="开发者"},
    }
    local L = {["Português"]="pt",["English"]="en",["Français"]="fr",["Italiano"]="it",["中文"]="zh"}
    local _o=setmetatable({},{__mode="k"})
    local function roots()
        local t={}
        pcall(function() local sg=(Window and Window._sg) or (Lib and Lib._activeSG); if sg then table.insert(t,sg) end end)
        pcall(function() if gethui then for _,g in ipairs(gethui():GetChildren()) do if g:IsA("ScreenGui") then table.insert(t,g) end end end end)
        pcall(function() local pg=game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui"); if pg then for _,g in ipairs(pg:GetChildren()) do if g:IsA("ScreenGui") then table.insert(t,g) end end end end)
        return t
    end
    local function apply(lang)
        for _,root in ipairs(roots()) do
            for _,g in ipairs(root:GetDescendants()) do
                if g:IsA("TextLabel") or g:IsA("TextButton") or g:IsA("TextBox") then
                    local o=_o[g]; if o==nil then o=g.Text; _o[g]=o end
                    local e=D[o]; if e and e[lang] then g.Text=e[lang] end
                end
            end
        end
    end
    pcall(function()
        ConfigTab:AddDropdown("idioma", { Title="Idioma / Language", Values={"Português","English","Français","Italiano","中文"}, Default="Português", Callback=function(v) apply(L[v] or "pt") end })
    end)
    task.defer(function() task.wait(1.2); apply("pt") end)
end

end
__runShadow(__LIB)
pcall(function() local w=__LIB._win; if w then for id,o in pairs(w.Options) do pcall(function() local v=o.Get and o:Get(); if type(v)=="boolean" then o:Set(false) end end) end end end)
