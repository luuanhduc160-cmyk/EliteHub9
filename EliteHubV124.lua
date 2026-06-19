local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players"); local RunService = game:GetService("RunService"); local Lighting = game:GetService("Lighting"); local UIS = game:GetService("UserInputService"); local p = Players.LocalPlayer; local cam = workspace.CurrentCamera

local Window = Rayfield:CreateWindow({ Name = "TÔI YÊU LỢN 🐖 | V124", LoadingTitle = "Loading Engine...", LoadingSubtitle = "iPad Optimized" })
local HomeTab = Window:CreateTab("HOME", "home")
local PlayerTab = Window:CreateTab("PLAYER", "user")
local TPTab = Window:CreateTab("TELEPORT", "map")
local FunTab = Window:CreateTab("FUN", "star")

-- HOME
_G.SpeedV = 50; _G.JumpV = 100
HomeTab:CreateInput({ Name = "Speed Value", PlaceholderText = "50", Callback = function(v) _G.SpeedV = tonumber(v) or 50 end })
HomeTab:CreateToggle({ Name = "Speed Boost", Callback = function(s) _G.SpeedOn = s; while _G.SpeedOn do p.Character.Humanoid.WalkSpeed = _G.SpeedV; task.wait(0.1) end; p.Character.Humanoid.WalkSpeed = 16 end })
HomeTab:CreateInput({ Name = "Jump Value", PlaceholderText = "100", Callback = function(v) _G.JumpV = tonumber(v) or 100 end })
HomeTab:CreateToggle({ Name = "Jump Boost", Callback = function(s) _G.JumpOn = s; while _G.JumpOn do p.Character.Humanoid.JumpPower = _G.JumpV; task.wait(0.1) end; p.Character.Humanoid.JumpPower = 50 end })
HomeTab:CreateToggle({ Name = "Low Gravity", Callback = function(s) workspace.Gravity = s and 50 or 196.2 end })
HomeTab:CreateToggle({ Name = "Infinite Jump", Callback = function(s) _G.IJ = s; UIS.JumpRequest:Connect(function() if _G.IJ then p.Character.Humanoid:ChangeState("Jumping") end end) end })
HomeTab:CreateToggle({ Name = "Auto Fly Up", Callback = function(s) _G.FlyUp = s; while _G.FlyUp do if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then p.Character.HumanoidRootPart.Velocity = Vector3.new(0, 50, 0) end; task.wait(0.1) end end })
HomeTab:CreateToggle({ Name = "Anti Gameplay Paused", Callback = function(s) if s then settings():GetService("NetworkSettings").ShouldThrottle = false; game:GetService("RunService"):Set3dRenderingEnabled(true) end end })
HomeTab:CreateToggle({ Name = "FOV 120", Callback = function(s) cam.FieldOfView = s and 120 or 70 end })
HomeTab:CreateToggle({ Name = "FOV 240", Callback = function(s) cam.FieldOfView = s and 240 or 70 end })
HomeTab:CreateToggle({ Name = "Zoom Vô Hạn", Callback = function(s) p.CameraMaxZoomDistance = s and 99999 or 400 end })
HomeTab:CreateToggle({ Name = "Anti-AFK", Callback = function(s) if s then local VU = game:service'VirtualUser'; p.Idled:connect(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()); end) end end })
HomeTab:CreateToggle({ Name = "Orbit 200", Callback = function(s) _G.O200 = s; RunService.RenderStepped:Connect(function() if _G.O200 then p.Character.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(math.cos(tick())*200, 1000, math.sin(tick())*200)) end end) end })
HomeTab:CreateToggle({ Name = "Orbit 120", Callback = function(s) _G.O120 = s; RunService.RenderStepped:Connect(function() if _G.O120 then p.Character.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(math.cos(tick())*120, 1000, math.sin(tick())*120)) end end) end })
HomeTab:CreateToggle({ Name = "Behind Cam", Callback = function(s) _G.BC = s; RunService.RenderStepped:Connect(function() if _G.BC then cam.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 2, 10) end end) end })

-- PLAYER
PlayerTab:CreateToggle({ Name = "Spectate Player (Random)", Callback = function(s) if s then cam.CameraSubject = Players:GetPlayers()[math.random(1, #Players:GetPlayers())].Character.Humanoid else cam.CameraSubject = p.Character.Humanoid end end })
PlayerTab:CreateToggle({ Name = "Fling Random", Callback = function(s) _G.FR = s; RunService.RenderStepped:Connect(function() if _G.FR then p.Character.HumanoidRootPart.Velocity = Vector3.new(99999,99999,99999) end end) end })
PlayerTab:CreateToggle({ Name = "Anti-Fling", Callback = function(s) if s then p.Character.HumanoidRootPart.Velocity = Vector3.new(0,0,0) end end })
PlayerTab:CreateToggle({ Name = "God Mode", Callback = function(s) _G.God = s; while _G.God do p.Character.Humanoid.Health = 99999; task.wait(1) end end })
PlayerTab:CreateToggle({ Name = "ESP Players", Callback = function(s) _G.ESP = s; RunService.RenderStepped:Connect(function() for _,v in pairs(Players:GetPlayers()) do if v ~= p and v.Character then if _G.ESP and not v.Character:FindFirstChild("EH") then local h = Instance.new("Highlight", v.Character); h.Name = "EH"; h.FillColor = Color3.new(0,1,0) elseif not _G.ESP and v.Character:FindFirstChild("EH") then v.Character.EH:Destroy() end end end end) end })

-- TP & FUN
for i = 1, 10 do TPTab:CreateButton({ Name = "Slot "..i.." [Lưu]", Callback = function() _G["S"..i] = p.Character.HumanoidRootPart.CFrame end }); TPTab:CreateButton({ Name = "Slot "..i.." [TP]", Callback = function() if _G["S"..i] then p.Character.HumanoidRootPart.CFrame = _G["S"..i] end end }) end
local function TS(n, e, c, p) local f = Lighting:FindFirstChild(n) or Instance.new(c, Lighting); f.Name = n; f.Enabled = e; for k,v in pairs(p) do f[k] = v end end
FunTab:CreateToggle({ Name = "🌸 Blossom", Callback = function(s) TS("Blossom", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(255,200,220)}) end })
FunTab:CreateToggle({ Name = "🌿 Nature", Callback = function(s) TS("Nature", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(100,255,150)}) end })
FunTab:CreateToggle({ Name = "💀 Horror", Callback = function(s) TS("Horror", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(100,100,100), Saturation=-0.5}) end })
FunTab:CreateToggle({ Name = "🤪 Funny", Callback = function(s) TS("Funny", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(255,255,0), Saturation=1}) end })
FunTab:CreateToggle({ Name = "☀️ Morning", Callback = function(s) TS("Morning", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(255,255,200)}) end })
FunTab:CreateToggle({ Name = "🌑 Evening", Callback = function(s) TS("Evening", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(150,150,200)}) end })
FunTab:CreateToggle({ Name = "💎 Amethyst", Callback = function(s) TS("Amethyst", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(200,150,255)}) end })
FunTab:CreateToggle({ Name = "💧 Water", Callback = function(s) TS("Water", s, "ColorCorrectionEffect", {TintColor=Color3.fromRGB(100,200,255)}) end })
FunTab:CreateToggle({ Name = "✨ 4K HDR", Callback = function(s) TS("4K", s, "ColorCorrectionEffect", {Contrast=0.2}) end })

icon.Position = UDim2.new(0,20,0.5,0)

icon.AnchorPoint = Vector2.new(0,0.5)

icon.BackgroundColor3 = Color3.fromRGB(35,35,35)

icon.BorderSizePixel = 0

icon.Image = "rbxassetid://6031075938"

icon.Parent = gui

Instance.new("UICorner", icon).CornerRadius = UDim.new(1,0)

local sound = Instance.new("Sound")

sound.SoundId = "rbxassetid://12222225"

sound.Volume = 1

sound.Parent = icon

local shown = true

icon.MouseButton1Click:Connect(function()

	sound:Play()
	local t1 = TweenService:Create(icon, TweenInfo.new(0.1), {Rotation = 25})
	local t2 = TweenService:Create(icon, TweenInfo.new(0.1), {Rotation = 0})
	t1:Play()
	t1.Completed:Wait()
	t2:Play()
	shown = not shown
	frame.Visible = shown

end)

------------------------------------------------

-- 🧲 DRAG ICON

------------------------------------------------

local dragging, dragStart, startPos

icon.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = icon.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end

end)

UIS.InputChanged:Connect(function(input)

	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		icon.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end

end)

------------------------------------------------

-- 🌈 RAINBOW SYSTEM

------------------------------------------------

local hue = 0

RunService.RenderStepped:Connect(function()

	hue = (hue + 0.0035) % 1
	local rainbow = Color3.fromHSV(hue,1,1)
	local bg = Color3.fromHSV(hue,0.25,0.15)
	frame.BackgroundColor3 = bg
	stroke.Color = rainbow
	title.TextColor3 = rainbow

end)
