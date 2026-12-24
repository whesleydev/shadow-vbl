-- LUNAR | VBL Ball Automation | Luau (Delta/Arceus)
-- ported from real BallService remotes (Knit): CreateHitbox / Interact / Jump
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local RS=game:GetService("ReplicatedStorage")
local UIS=game:GetService("UserInputService")
local WS=game:GetService("Workspace")
local LP=Players.LocalPlayer

local CFG={follow=false,tp=false,spike=false,block=false,jump=false,range=18,interval=0.06,tpCd=0,jumpState=false}

local function hrp() local c=LP.Character; return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso")) end
local function stime() local t=WS:GetServerTimeNow(); return typeof(t)=="number" and t or os.clock() end

local function findBallService()
    local p=RS:FindFirstChild("Packages"); local idx=p and p:FindFirstChild("_Index")
    if idx then
        for _,pkg in ipairs(idx:GetChildren()) do
            local k=pkg:FindFirstChild("knit"); local s=k and k:FindFirstChild("Services")
            local bs=s and s:FindFirstChild("BallService"); if bs then return bs end
        end
    end
    for _,d in ipairs(RS:GetDescendants()) do if d.Name=="BallService" then return d end end
end
local BS=findBallService()
local function rf(name)
    if not BS then return nil end
    local f=BS:FindFirstChild("RF")
    return (f and f:FindFirstChild(name)) or BS:FindFirstChild(name,true)
end
local REM={CreateHitbox=rf("CreateHitbox"),Interact=rf("Interact"),Jump=rf("Jump")}

local function getBall()
    for _,v in ipairs(WS:GetDescendants()) do
        if typeof(v.Name)=="string" and v.Name:sub(1,12)=="CLIENT_BALL_" then
            local part=v:IsA("BasePart") and v or v:FindFirstChildWhichIsA("BasePart",true)
            if part then local id=tonumber(v.Name:sub(13)) or v:GetAttribute("ServerId") or v:GetAttribute("Id"); if id then return part,id end end
        end
    end
end
local function getNet()
    local map=WS:FindFirstChild("Map"); local c=map and map:FindFirstChild("BallCollideOnly"); return c and c:FindFirstChild("Net")
end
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

local function doBlock(ball,bid)
    local c,i=REM.CreateHitbox,REM.Interact; if not (c and i) then return end
    local h=hrp(); if not h then return end
    local look=aimLook(h); local key="Block"..math.random(1000000,9999999); local ts=stime()
    pcall(function() c:InvokeServer({BallId=bid,Charge=1,Key=key,ClientTimestamp=ts,Move="Block"}) end)
    pcall(function() i:InvokeServer({Charge=1,Move="Block",SpecialCharge=0,TiltDirection=Vector3.new(0,1,0),BallId=bid,MoveDirection=look,Key=key,From="Client",LookVector=look,Timestamp=ts,ClientCanRunSpecial=false,CustomClient={}}) end)
end
local function doSpike(ball,bid)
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
            local dist=(b.Position-h.Position).Magnitude
            if dist<=CFG.range then
                if CFG.spike then doSpike(b,bid) end
                if CFG.block then doBlock(b,bid) end
            end
        end
        if CFG.jump and REM.Jump then CFG.jumpState=not CFG.jumpState; pcall(function() REM.Jump:InvokeServer(CFG.jumpState) end) end
        task.wait(CFG.interval)
    end
end)

-- UI
local gui=Instance.new("ScreenGui"); gui.Name="LunarVBLBall"; gui.ResetOnSpawn=false; gui.DisplayOrder=50
local ok=pcall(function() gui.Parent=gethui and gethui() or game:GetService("CoreGui") end); if not ok or not gui.Parent then gui.Parent=LP:WaitForChild("PlayerGui") end
local f=Instance.new("Frame"); f.Size=UDim2.fromOffset(176,300); f.Position=UDim2.new(0,14,0,120); f.BackgroundColor3=Color3.fromRGB(16,16,20); f.BorderSizePixel=0; f.Active=true; f.Parent=gui
Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)
local st=Instance.new("UIStroke"); st.Color=Color3.fromRGB(150,160,185); st.Thickness=1.4; st.Transparency=0.2; st.Parent=f
local fg=Instance.new("UIGradient"); fg.Color=ColorSequence.new(Color3.fromRGB(22,22,30),Color3.fromRGB(12,12,16)); fg.Rotation=90; fg.Parent=f

local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,-28,0,26); title.Position=UDim2.fromOffset(10,2); title.BackgroundTransparency=1; title.Text="LUNAR · BALL"; title.TextColor3=Color3.fromRGB(230,230,240); title.Font=Enum.Font.GothamBold; title.TextSize=12; title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=f
local close=Instance.new("TextButton"); close.Size=UDim2.fromOffset(20,20); close.Position=UDim2.new(1,-24,0,5); close.BackgroundColor3=Color3.fromRGB(60,40,46); close.BorderSizePixel=0; close.Text="x"; close.TextColor3=Color3.fromRGB(240,200,200); close.Font=Enum.Font.GothamBold; close.TextSize=12; close.Parent=f
Instance.new("UICorner",close).CornerRadius=UDim.new(0,6)
local stat=Instance.new("TextLabel"); stat.Size=UDim2.new(1,-16,0,16); stat.Position=UDim2.fromOffset(10,28); stat.BackgroundTransparency=1; stat.Text=""; stat.TextXAlignment=Enum.TextXAlignment.Left; stat.TextColor3=Color3.fromRGB(150,160,185); stat.Font=Enum.Font.Gotham; stat.TextSize=10; stat.Parent=f

local y=48
local function row(label,key)
    local r=Instance.new("TextButton"); r.Size=UDim2.new(1,-16,0,30); r.Position=UDim2.fromOffset(8,y); r.BackgroundColor3=Color3.fromRGB(28,28,36); r.BorderSizePixel=0; r.Text=""; r.AutoButtonColor=false; r.Parent=f
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,7)
    local s=Instance.new("UIStroke"); s.Color=Color3.fromRGB(70,78,100); s.Thickness=1; s.Transparency=0.6; s.Parent=r
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-64,1,0); l.Position=UDim2.fromOffset(10,0); l.BackgroundTransparency=1; l.Text=label; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextColor3=Color3.fromRGB(212,214,228); l.Font=Enum.Font.Gotham; l.TextSize=12; l.Parent=r
    local p=Instance.new("TextLabel"); p.Size=UDim2.fromOffset(40,20); p.Position=UDim2.new(1,-48,0.5,-10); p.TextSize=10; p.Font=Enum.Font.GothamBold; p.Parent=r
    Instance.new("UICorner",p).CornerRadius=UDim.new(1,0)
    local function rd() local on=CFG[key]; p.Text=on and "ON" or "OFF"; p.BackgroundColor3=on and Color3.fromRGB(70,140,90) or Color3.fromRGB(52,54,68); p.TextColor3=on and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,165) end
    r.Activated:Connect(function() CFG[key]=not CFG[key]; rd() end); rd(); y=y+34
end
local function step(label,key,minv,maxv,inc)
    local r=Instance.new("Frame"); r.Size=UDim2.new(1,-16,0,30); r.Position=UDim2.fromOffset(8,y); r.BackgroundColor3=Color3.fromRGB(28,28,36); r.BorderSizePixel=0; r.Parent=f
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,7)
    local s=Instance.new("UIStroke"); s.Color=Color3.fromRGB(70,78,100); s.Thickness=1; s.Transparency=0.6; s.Parent=r
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-120,1,0); l.Position=UDim2.fromOffset(10,0); l.BackgroundTransparency=1; l.Text=label; l.TextXAlignment=Enum.TextXAlignment.Left; l.TextColor3=Color3.fromRGB(212,214,228); l.Font=Enum.Font.Gotham; l.TextSize=12; l.Parent=r
    local v=Instance.new("TextLabel"); v.Size=UDim2.fromOffset(42,20); v.Position=UDim2.new(1,-92,0.5,-10); v.BackgroundColor3=Color3.fromRGB(44,46,60); v.TextColor3=Color3.fromRGB(220,220,235); v.Font=Enum.Font.GothamBold; v.TextSize=11; v.Text=tostring(CFG[key]); v.Parent=r
    Instance.new("UICorner",v).CornerRadius=UDim.new(0,6)
    local safeinc=inc or 1
    local function mk(txt,dx,cb) local b=Instance.new("TextButton"); b.Size=UDim2.fromOffset(24,24); b.Position=UDim2.new(1,dx,0.5,-12); b.BackgroundColor3=Color3.fromRGB(54,54,66); b.BorderSizePixel=0; b.Text=txt; b.TextColor3=Color3.fromRGB(230,230,240); b.Font=Enum.Font.GothamBold; b.TextSize=14; b.Parent=r; Instance.new("UICorner",b).CornerRadius=UDim.new(0,6); b.Activated:Connect(cb) end
    mk("-",-72,function() CFG[key]=math.clamp(CFG[key]-safeinc,minv,maxv); v.Text=tostring(CFG[key]) end)
    mk("+",-42,function() CFG[key]=math.clamp(CFG[key]+safeinc,minv,maxv); v.Text=tostring(CFG[key]) end)
    y=y+34
end
row("Seguir bola","follow"); row("TP na bola","tp"); row("Auto Spike","spike"); row("Auto Block","block"); row("Auto Jump","jump")
step("Alcance",  "range",   4,60,2)
step("Intervalo","interval",0.02,0.3,0.02)

task.spawn(function() while gui.Parent do pcall(function() local b,bid=getBall(); stat.Text="Ball: "..(bid and tostring(bid) or "-").." | remotes: "..((REM.Interact and "ok") or "nil") end) task.wait(0.4) end end)

close.Activated:Connect(function() CFG.follow=false;CFG.tp=false;CFG.spike=false;CFG.block=false;CFG.jump=false; pcall(function() gui:Destroy() end) end)

local drag,start,spos
title.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=i; start=i.Position; spos=f.Position end end)
UIS.InputChanged:Connect(function(i) if drag and i==drag then local d=i.Position-start; f.Position=UDim2.new(spos.X.Scale,spos.X.Offset+d.X,spos.Y.Scale,spos.Y.Offset+d.Y) end end)
UIS.InputEnded:Connect(function(i) if i==drag then drag=nil end end)

print("[LUNAR] VBL Ball loaded | BallService="..tostring(BS~=nil).." | Interact="..tostring(REM.Interact~=nil))
