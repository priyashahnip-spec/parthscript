local correctKey = "PARTHEGO123"

local plr = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", plr.PlayerGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,300,0,150)
frame.Position = UDim2.new(0.5,-150,0.5,-75)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(0.8,0,0,40)
box.Position = UDim2.new(0.1,0,0.3,0)
box.PlaceholderText = "ENTER KEY"

local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(0.5,0,0,40)
btn.Position = UDim2.new(0.25,0,0.65,0)
btn.Text = "SUBMIT"

btn.MouseButton1Click:Connect(function()
	if box.Text == correctKey then
		gui:Destroy()
	else
		box.Text = "WRONG KEY"
	end
end)

repeat task.wait() until gui.Parent == nil
--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
-- PARTH OP PANEL
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local TCS = game:GetService("TextChatService")
local RUN = game:GetService("RunService")

local ADMINS = {["ANDROO15_17"] = true}
local active, waitTime = false, 1.5
local currentPattern = "@#" 
local spinning, copycat, autojumping, following, noclip = false, false, false, false, false
local copyTarget, followTarget, bangTarget, orbitTarget = nil, nil, nil, nil

local rawWords = {"LAAT","HAAT","MUNDI","Juice","Orange","Ball","Apple","Bus","Car","Plane","Run","Fast","Ghost","Fire","Ice","Wind","Storm","Banana","Mango","Kiwi","Chair","Table","Fan","Light","Door","Wall","Roof","Wood","Iron","Gold","Silver","Rock","Sand","River","Lake","Sea","Ship","Boat","Truck","Bike","Cycle","Glass","Cup","Plate","Spoon","Fork","Knife","Pan","Pot","Chef","Food","Rice","Wheat","Corn","Oil","Gas","Fuel","Road","Map","Key","Lock","Safe","Box","Bag"}

local function send(text,mode)
	local finalMsg=""
	if mode=="SPAM" then
		local randomWord=rawWords[math.random(1,#rawWords)]
		local middle=(text~="" and (text.." ") or "")
		local core=middle.."tmkx mei "..randomWord
		local patternStr=""
		local limit=198-#core
		while(#patternStr+#currentPattern)<= (limit-1) do
			patternStr=patternStr..currentPattern
		end
		finalMsg=patternStr.." "..core
	elseif mode=="LOADED" then
		local core=text
		local patternStr=""
		local limit=198-#core
		while(#patternStr+#currentPattern)<= (limit-1) do
			patternStr=patternStr..currentPattern
		end
		finalMsg=patternStr.." "..core
	else
		finalMsg=text
	end
	pcall(function() TCS.TextChannels.RBXGeneral:SendAsync(finalMsg) end)
	pcall(function() RS.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(finalMsg,"All") end)
end

local function executeCmd(text,sender)
	local args=text:split(" ")
	local cmd=args[1]:lower()
	local char=LP.Character
	local hum=char and char:FindFirstChild("Humanoid")
	local root=char and char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end

	if cmd=="!start" then active=true
	elseif cmd=="!stop" then active=false
	elseif cmd=="!pattern" and args[2] then currentPattern=args[2]
	elseif cmd=="!speed" and args[2] then hum.WalkSpeed=tonumber(args[2])
	elseif cmd=="!spin" then spinning=not spinning
	elseif cmd=="!noclip" then noclip=not noclip
	end
end

local function onChat(p,m)
	if ADMINS[p.Name] then executeCmd(m,p) end
end
Players.PlayerAdded:Connect(function(p) p.Chatted:Connect(function(m) onChat(p,m) end) end)
for _,p in pairs(Players:GetPlayers()) do p.Chatted:Connect(function(m) onChat(p,m) end) end

local sg=Instance.new("ScreenGui",LP.PlayerGui)
sg.Name="PARTH_PANEL"
sg.ResetOnSpawn=false

local frame=Instance.new("Frame",sg)
frame.Size=UDim2.new(0,320,0,250)
frame.Position=UDim2.new(0.5,-160,0.4,0)
frame.BackgroundColor3=Color3.new(0,0,0)
frame.Active=true
frame.Draggable=true
Instance.new("UIStroke",frame).Color=Color3.new(1,0,0)
Instance.new("UICorner",frame)

local title=Instance.new("TextLabel",frame)
title.Size=UDim2.new(1,0,0,30)
title.Text="⚡ PARTH OP ⚡"
title.TextColor3=Color3.new(1,0,0)
title.Font=Enum.Font.GothamBold
title.BackgroundTransparency=1

input=Instance.new("TextBox",frame)
input.Size=UDim2.new(0.9,0,0,35)
input.Position=UDim2.new(0.05,0,0.35,0)
input.PlaceholderText="Text"
input.BackgroundColor3=Color3.fromRGB(30,30,30)
input.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",input)

local sBtn=Instance.new("TextButton",frame)
sBtn.Size=UDim2.new(0.43,0,0,40)
sBtn.Position=UDim2.new(0.05,0,0.6,0)
sBtn.Text="START"
sBtn.BackgroundColor3=Color3.fromRGB(0,50,0)
sBtn.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",sBtn)

local stopBtn=Instance.new("TextButton",frame)
stopBtn.Size=UDim2.new(0.43,0,0,40)
stopBtn.Position=UDim2.new(0.52,0,0.6,0)
stopBtn.Text="STOP"
stopBtn.BackgroundColor3=Color3.fromRGB(50,0,0)
stopBtn.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",stopBtn)

sBtn.MouseButton1Click:Connect(function() active=true end)
stopBtn.MouseButton1Click:Connect(function() active=false end)

task.spawn(function()
	while true do
		if active then
			send(input.Text,"SPAM")
			task.wait(waitTime)
		else
			task.wait(0.5)
		end
	end
end)

RUN.RenderStepped:Connect(function()
	local char=LP.Character
	if not char then return end
	if spinning then char.HumanoidRootPart.CFrame*=CFrame.Angles(0,math.rad(25),0) end
	if noclip then for _,v in pairs(char:GetChildren()) do if v:IsA("BasePart") then v.CanCollide=false end end end
end)

send("⚡PARTH [EGO EMOIRE]⚡","LOADED")
