-- LUNAR | VBL Panel MOBILE (Rayfield) | Luau (Delta/Arceus)
-- UI temporaria: Rayfield (bonita, mobile). Funcoes VBL reescritas aqui.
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
        if b and bid and h then
            if (b.Position-h.Position).Magnitude<=CFG.range then
                if CFG.spike then doSpike(bid) end
                if CFG.block then doBlock(bid) end
            end
        end
        if CFG.jump and REM.Jump then CFG.jumpState=not CFG.jumpState; pcall(function() REM.Jump:InvokeServer(CFG.jumpState) end) end
        task.wait(CFG.interval)
    end
end)

-- ESP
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
            else
                for pl,hl in pairs(playerHL) do if hl then hl:Destroy() end; playerHL[pl]=nil end
            end
        end)
        task.wait(0.5)
    end
end)

-- UI Rayfield
local srcs={"https://raw.githubusercontent.com/shlexware/Rayfield/main/source","https://sirius.menu/rayfield"}
local Rayfield
for _,u in ipairs(srcs) do
    local ok,res=pcall(function() return loadstring(game:HttpGet(u))() end)
    if ok and type(res)=="table" then Rayfield=res; break end
end
if not Rayfield then return end

local Win=Rayfield:CreateWindow({Name="LUNAR · VBL",LoadingTitle="LUNAR",LoadingSubtitle="VBL",KeySystem=false})

local Tball=Win:CreateTab("BALL")
Tball:CreateSection("Movimento")
Tball:CreateToggle({Name="Seguir bola",CurrentValue=false,Flag="follow",Callback=function(v) CFG.follow=v end})
Tball:CreateToggle({Name="TP na bola",CurrentValue=false,Flag="tp",Callback=function(v) CFG.tp=v end})
Tball:CreateSection("Ataque")
Tball:CreateToggle({Name="Auto Spike (mira adversario)",CurrentValue=false,Flag="spike",Callback=function(v) CFG.spike=v end})
Tball:CreateToggle({Name="Auto Block",CurrentValue=false,Flag="block",Callback=function(v) CFG.block=v end})
Tball:CreateToggle({Name="Auto Jump",CurrentValue=false,Flag="jump",Callback=function(v) CFG.jump=v end})
Tball:CreateSlider({Name="Alcance",Range={4,60},Increment=2,Suffix="",CurrentValue=18,Flag="range",Callback=function(v) CFG.range=v end})
Tball:CreateSlider({Name="Intervalo",Range={0.02,0.30},Increment=0.02,Suffix="s",CurrentValue=0.06,Flag="interval",Callback=function(v) CFG.interval=v end})

local Tvis=Win:CreateTab("VISUAL")
Tvis:CreateSection("ESP")
Tvis:CreateToggle({Name="Ball ESP",CurrentValue=false,Flag="ballesp",Callback=function(v) CFG.ballesp=v end})
Tvis:CreateToggle({Name="Player Chams",CurrentValue=false,Flag="chams",Callback=function(v) CFG.chams=v end})

local Tmis=Win:CreateTab("MISC")
Tmis:CreateSection("Sistema")
Tmis:CreateToggle({Name="Anti-AFK",CurrentValue=false,Flag="antiafk",Callback=function(v) CFG.antiafk=v end})
Tmis:CreateButton({Name="Status remotes",Callback=function() Rayfield:Notify({Title="LUNAR",Content="BallService: "..tostring(BS~=nil).." | Interact: "..tostring(REM.Interact~=nil),Duration=5}) end})
Tmis:CreateButton({Name="Unload",Callback=function() CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false;CFG.ballesp=false;CFG.chams=false; if ballHL then ballHL:Destroy() end; for _,hl in pairs(playerHL) do if hl then hl:Destroy() end end; pcall(function() Rayfield:Destroy() end) end})

Rayfield:Notify({Title="LUNAR · VBL",Content="Painel carregado (Rayfield)",Duration=4})
