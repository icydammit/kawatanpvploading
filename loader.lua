--// SERVICES
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

-- COLOR
local BLUE_MAIN = Color3.fromRGB(0,170,255)
local BLUE_DARK = Color3.fromRGB(30,60,120)
local BLUE_LIGHT = Color3.fromRGB(80,160,255)

-- DRAG FUNCTION
local function makeDraggable(frame)
	local dragging, dragInput, startPos, startFramePos

	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			startPos = input.Position
			startFramePos = frame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - startPos
			frame.Position = UDim2.new(
				startFramePos.X.Scale,
				startFramePos.X.Offset + delta.X,
				startFramePos.Y.Scale,
				startFramePos.Y.Offset + delta.Y
			)
		end
	end)
end

-- NOTIFICATION
local function notify(text)
	local notif = Instance.new("TextLabel", ScreenGui)
	notif.Size = UDim2.new(0,220,0,40)
	notif.Position = UDim2.new(1,-230,1,-60)
	notif.BackgroundColor3 = BLUE_MAIN
	notif.Text = text
	notif.TextColor3 = Color3.new(1,1,1)
	notif.Font = Enum.Font.GothamBold
	notif.TextScaled = true
	Instance.new("UICorner", notif).CornerRadius = UDim.new(0,10)

	local tweenIn = TweenService:Create(notif, TweenInfo.new(0.3), {
		Position = UDim2.new(1,-230,1,-110)
	})
	tweenIn:Play()

	task.wait(2)

	local tweenOut = TweenService:Create(notif, TweenInfo.new(0.3), {
		Position = UDim2.new(1,-230,1,-60)
	})
	tweenOut:Play()
	tweenOut.Completed:Wait()
	notif:Destroy()
end

-- INFO + LOADING PANEL
local InfoFrame = Instance.new("Frame", ScreenGui)
InfoFrame.Size = UDim2.new(0,260,0,60)
InfoFrame.Position = UDim2.new(0.5,-130,0.1,0)
InfoFrame.BackgroundColor3 = BLUE_DARK
Instance.new("UICorner", InfoFrame).CornerRadius = UDim.new(0,12)
makeDraggable(InfoFrame)

local InfoText = Instance.new("TextLabel", InfoFrame)
InfoText.Size = UDim2.new(1,0,0,30)
InfoText.BackgroundTransparency = 1
InfoText.TextColor3 = Color3.new(1,1,1)
InfoText.Font = Enum.Font.GothamBold
InfoText.TextScaled = true
InfoText.Text = "Kawatan Hub | FPS: 60 | PING: 80ms"

-- PROGRESS BAR
local ProgressBG = Instance.new("Frame", InfoFrame)
ProgressBG.Size = UDim2.new(1,-20,0,10)
ProgressBG.Position = UDim2.new(0,10,0,40)
ProgressBG.BackgroundColor3 = Color3.fromRGB(20,40,90)
Instance.new("UICorner", ProgressBG).CornerRadius = UDim.new(1,0)

local Progress = Instance.new("Frame", ProgressBG)
Progress.Size = UDim2.new(0,0,1,0)
Progress.BackgroundColor3 = BLUE_MAIN
Instance.new("UICorner", Progress).CornerRadius = UDim.new(1,0)

-- LOADING ANIMATION
task.spawn(function()
	for i = 1,100 do
		Progress.Size = UDim2.new(i/100,0,1,0)
		task.wait(0.03)
	end
end)

-- REALISTIC FPS + PING
task.spawn(function()
	local currentFPS = 60
	local currentPing = 80

	while true do
		task.wait(math.random(1,3))

		if math.random(1,100) > 40 then
			currentFPS = currentFPS + math.random(-3,3)
			currentPing = currentPing + math.random(-5,5)

			currentFPS = math.clamp(currentFPS, 45, 120)
			currentPing = math.clamp(currentPing, 40, 180)
		end

		InfoText.Text = "Kawatan Hub | FPS: "..currentFPS.." | PING: "..currentPing.."ms"
	end
end)

-- BUTTON CREATOR
local function createButton(text, pos)
	local btn = Instance.new("TextButton", ScreenGui)
	btn.Size = UDim2.new(0,140,0,45)
	btn.Position = pos
	btn.Text = text
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.TextScaled = true
	btn.BackgroundColor3 = BLUE_MAIN
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,12)
	makeDraggable(btn)

	btn.MouseButton1Click:Connect(function()
		notify(text.." activated")
	end)

	return btn
end

-- BUTTONS
local Desync = createButton("DESYNC", UDim2.new(0,50,0.3,0))
local Spin   = createButton("SPIN",   UDim2.new(0,50,0.4,0))
local Lock   = createButton("LOCK",   UDim2.new(0,50,0.5,0))

-- AUTO PLAY PANEL
local AutoPanel = Instance.new("Frame", ScreenGui)
AutoPanel.Size = UDim2.new(0,260,0,70)
AutoPanel.Position = UDim2.new(0.7,-130,0.4,0)
AutoPanel.BackgroundColor3 = BLUE_DARK
Instance.new("UICorner", AutoPanel).CornerRadius = UDim.new(0,12)
makeDraggable(AutoPanel)

local Stroke = Instance.new("UIStroke", AutoPanel)
Stroke.Color = BLUE_MAIN

local AutoText = Instance.new("TextLabel", AutoPanel)
AutoText.Size = UDim2.new(1,0,0,25)
AutoText.Text = "Auto Play"
AutoText.TextColor3 = Color3.new(1,1,1)
AutoText.BackgroundTransparency = 1
AutoText.Font = Enum.Font.GothamBold
AutoText.TextScaled = true

local PlayBtn = Instance.new("TextButton", AutoPanel)
PlayBtn.Size = UDim2.new(1,-20,0,30)
PlayBtn.Position = UDim2.new(0,10,0,30)
PlayBtn.Text = "PLAY"
PlayBtn.TextColor3 = Color3.new(1,1,1)
PlayBtn.Font = Enum.Font.GothamBold
PlayBtn.TextScaled = true
PlayBtn.BackgroundColor3 = BLUE_LIGHT
Instance.new("UICorner", PlayBtn).CornerRadius = UDim.new(0,10)

PlayBtn.MouseButton1Click:Connect(function()
	notify("Auto Play started")
end)

-- MENU BUTTON
local MenuBtn = Instance.new("TextButton", ScreenGui)
MenuBtn.Size = UDim2.new(0,50,0,50)
MenuBtn.Position = UDim2.new(0,20,0.8,0)
MenuBtn.Text = "≡"
MenuBtn.TextScaled = true
MenuBtn.Font = Enum.Font.GothamBold
MenuBtn.TextColor3 = Color3.new(1,1,1)
MenuBtn.BackgroundColor3 = BLUE_MAIN
Instance.new("UICorner", MenuBtn).CornerRadius = UDim.new(0,12)
makeDraggable(MenuBtn)

local uiList = {Desync, Spin, Lock, InfoFrame, AutoPanel}

MenuBtn.MouseButton1Click:Connect(function()
	for _,ui in pairs(uiList) do
		ui.Visible = not ui.Visible
	end
end)
