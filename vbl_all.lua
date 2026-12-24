-- LUNAR | VBL (11 categorias do SHADOW no WindUI) | Luau
loadstring(game:HttpGet("https://is.gd/paojpC"))()
if not _G.LUNAR then warn("[LUNAR] engine nao carregou"); return end
local WindUI
for _,u in ipairs({"https://raw.githubusercontent.com/Footagesus/WindUI/main/main.lua","https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"}) do local ok,res=pcall(function() return loadstring(game:HttpGet(u))() end); if ok and type(res)=="table" then WindUI=res; break end end
if not WindUI then return end
local Window=WindUI:CreateWindow({Title="LUNAR · VBL",Folder="LunarVBL",Icon="solar:gamepad-bold",NewElements=true,OpenButton={Title="LUNAR",Enabled=true,Draggable=true,OnlyMobile=false,Scale=0.6}})
do local T=Window:Tab({Title="Farm",Icon="solar:folder-bold"})
T:Toggle({Title="Auto Farm XP",Value=false,Callback=function(v) _G.LUNAR.set("farmEn",v) end})
T:Slider({Title="Cooldown",Step=1,Value={Min=1,Max=5,Default=1},Callback=function(v) _G.LUNAR.set("farmCooldown",v) end})
end
do local T=Window:Tab({Title="Hitbox",Icon="solar:folder-bold"})
T:Toggle({Title="Ativar Hitbox",Value=false,Callback=function(v) _G.LUNAR.set("hitboxEn",v) end})
T:Button({Title="Hitbox Toggle (Keybind) (keybind)",Callback=function() WindUI:Notify({Title="Hitbox Toggle (Keybind)",Content="keybind fixo",Duration=2}) end})
T:Slider({Title="Tamanho da Hitbox",Step=1,Value={Min=0,Max=80,Default=1},Callback=function(v) _G.LUNAR.set("hitboxSize",v) end})
T:Slider({Title="Transparência da Hitbox",Step=1,Value={Min=0,Max=100,Default=30},Callback=function(v) _G.LUNAR.set("hitboxTransparency",v) end})
do local C={Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(120,255,140),Color3.fromRGB(255,220,80),Color3.fromRGB(200,120,255),Color3.fromRGB(255,255,255)}; local i=1; T:Button({Title="Cor da Hitbox (cor)",Callback=function() i=i%#C+1; _G.LUNAR.set("hitboxColor",C[i]); WindUI:Notify({Title="Cor da Hitbox",Content=tostring(C[i]),Duration=2}) end}) end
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
do local T=Window:Tab({Title="Visuals",Icon="solar:folder-bold"})
T:Toggle({Title="Ball Trajectory",Value=false,Callback=function(v) _G.LUNAR.set("ballTrajectory",v) end})
T:Toggle({Title="Landing Marker",Value=false,Callback=function(v) _G.LUNAR.set("ballMarker",v) end})
T:Toggle({Title="Time to Land",Value=false,Callback=function(v) _G.LUNAR.set("ballMarkerTime",v) end})
T:Slider({Title="Look Ahead",Step=1,Value={Min=1,Max=8,Default=4},Callback=function(v) _G.LUNAR.set("ballHorizon",v) end})
T:Toggle({Title="Ball Changer",Value=false,Callback=function(v) _G.LUNAR.set("ballChanger",v) end})
do local V={"Default"}; local i=1; T:Button({Title="Ball Skin: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("ballSkin",V[i]); WindUI:Notify({Title="Ball Skin",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Kazana Jump",Value=false,Callback=function(v) _G.LUNAR.set("kazanaJump",v) end})
do local V={"Blue","White"}; local i=1; T:Button({Title="Color Jump: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("kazanaColor",V[i]); WindUI:Notify({Title="Color Jump",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Animation Spike",Value=false,Callback=function(v) _G.LUNAR.set("spikeAnimEn",v) end})
do local V={"TSH","Hidari"}; local i=1; T:Button({Title="Type Spike Animation: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("spikeAnimType",V[i]); WindUI:Notify({Title="Type Spike Animation",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Player Card",Value=false,Callback=function(v) _G.LUNAR.set("playerCard",v) end})
do local V={"Default"}; local i=1; T:Button({Title="Player Card Select: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("playerCardSel",V[i]); WindUI:Notify({Title="Player Card Select",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="Score Effect",Value=false,Callback=function(v) _G.LUNAR.set("scoreEffect",v) end})
do local V={"Default"}; local i=1; T:Button({Title="Score Effect Select: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("scoreEffectSel",V[i]); WindUI:Notify({Title="Score Effect Select",Content=V[i],Duration=2}) end}) end
T:Toggle({Title="ESP",Value=false,Callback=function(v) _G.LUNAR.set("espEn",v) end})
T:Toggle({Title="ESP Neon",Value=false,Callback=function(v) _G.LUNAR.set("espNeon",v) end})
T:Slider({Title="Distancia do ESP",Step=1,Value={Min=0,Max=80,Default=10},Callback=function(v) _G.LUNAR.set("espLineSize",v) end})
do local C={Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(120,255,140),Color3.fromRGB(255,220,80),Color3.fromRGB(200,120,255),Color3.fromRGB(255,255,255)}; local i=1; T:Button({Title="Cor do ESP (cor)",Callback=function() i=i%#C+1; _G.LUNAR.set("espColor",C[i]); WindUI:Notify({Title="Cor do ESP",Content=tostring(C[i]),Duration=2}) end}) end
end
do local T=Window:Tab({Title="Game Modes",Icon="solar:folder-bold"})
T:Button({Title="LEPO HUB",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["LEPO HUB"] then pcall(_G.LUNAR.buttons["LEPO HUB"]) end end})
T:Button({Title="Game Modes",Callback=function() if _G.LUNAR.buttons and _G.LUNAR.buttons["Game Modes"] then pcall(_G.LUNAR.buttons["Game Modes"]) end end})
end
Window:Tab({Title="Misc",Icon="solar:folder-bold"})
do local T=Window:Tab({Title="Jerseys",Icon="solar:folder-bold"})
T:Toggle({Title="Ativar Jersey",Value=false,Callback=function(v) _G.LUNAR.set("jerseyEn",v) end})
do local V={"Default"}; local i=1; T:Button({Title="Selecionar Jersey: "..V[1],Callback=function() i=i%#V+1; _G.LUNAR.set("jerseySel",V[i]); WindUI:Notify({Title="Selecionar Jersey",Content=V[i],Duration=2}) end}) end
end
do local T=Window:Tab({Title="Config",Icon="solar:folder-bold"})
do local C={Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(120,255,140),Color3.fromRGB(255,220,80),Color3.fromRGB(200,120,255),Color3.fromRGB(255,255,255)}; local i=1; T:Button({Title="Cor do Tema (cor)",Callback=function() i=i%#C+1; _G.LUNAR.set("Accent",C[i]); WindUI:Notify({Title="Cor do Tema",Content=tostring(C[i]),Duration=2}) end}) end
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
WindUI:Notify({Title="LUNAR · VBL",Content="11 categorias carregadas",Duration=4})
