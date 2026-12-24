-- LUNAR | VBL Panel (LinoriaLib) | Luau (Delta/Arceus)
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local RS=game:GetService("ReplicatedStorage")
local WS=game:GetService("Workspace")
local LP=Players.LocalPlayer

local CFG={follow=false,tp=false,spike=false,block=false,jump=false,range=18,interval=0.06,tpCd=0,jumpState=false,ballesp=false,chams=false}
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

-- Linoria
local urls={"https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua","https://raw.githubusercontent.com/StormSense-xyz/LinoriaLib/main/Library.lua"}
local Library
for _,u in ipairs(urls) do local ok,res=pcall(function() return loadstring(game:HttpGet(u))() end); if ok and type(res)=="table" then Library=res; break end end
if not Library then return end

local Window=Library:CreateWindow({Title="LUNAR · VBL",Center=true,AutoShow=true,TabPadding=8,MenuFadeTime=0.2})
local Tab=Window:AddTab("BALL")
local gMove=Tab:AddLeftGroupbox("Movimento")
gMove:AddToggle("follow",{Text="Seguir bola",Default=false,Callback=function(v) CFG.follow=v end})
gMove:AddToggle("tp",{Text="TP na bola",Default=false,Callback=function(v) CFG.tp=v end})
local gAtk=Tab:AddLeftGroupbox("Ataque")
gAtk:AddToggle("spike",{Text="Auto Spike (mira adversario)",Default=false,Callback=function(v) CFG.spike=v end})
gAtk:AddToggle("block",{Text="Auto Block",Default=false,Callback=function(v) CFG.block=v end})
gAtk:AddToggle("jump",{Text="Auto Jump",Default=false,Callback=function(v) CFG.jump=v end})
gAtk:AddSlider("range",{Text="Alcance",Default=18,Min=4,Max=60,Rounding=0,Callback=function(v) CFG.range=v end})
gAtk:AddSlider("interval",{Text="Intervalo",Default=0.06,Min=0.02,Max=0.30,Rounding=2,Callback=function(v) CFG.interval=v end})

local TabV=Window:AddTab("VISUAL")
local gEsp=TabV:AddLeftGroupbox("ESP")
gEsp:AddToggle("ballesp",{Text="Ball ESP",Default=false,Callback=function(v) CFG.ballesp=v end})
gEsp:AddToggle("chams",{Text="Player Chams",Default=false,Callback=function(v) CFG.chams=v end})

local TabM=Window:AddTab("MISC")
local gSys=TabM:AddLeftGroupbox("Sistema")
gSys:AddLabel("BallService: "..tostring(BS~=nil).." | Interact: "..tostring(REM.Interact~=nil))
gSys:AddButton({Text="Unload",Func=function() CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false;CFG.ballesp=false;CFG.chams=false; if ballHL then ballHL:Destroy() end; for _,hl in pairs(playerHL) do if hl then hl:Destroy() end end; Library:Unload() end})

Library:Notify("LUNAR · VBL carregado (Linoria)",4)
