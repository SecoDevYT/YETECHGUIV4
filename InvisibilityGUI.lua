-- Monstrum's Gui to Lua\n-- Version: 3.2

-- Instances:

local InvisibilityGUI = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local UIStroke = Instance.new("UIStroke")
local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
local TextLabel = Instance.new("TextLabel")
local UIStroke_2 = Instance.new("UIStroke")
local UICorner_2 = Instance.new("UICorner")
local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
local TextButton = Instance.new("TextButton")
local UIStroke_3 = Instance.new("UIStroke")
local UICorner_3 = Instance.new("UICorner")
local UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")

--Properties:

InvisibilityGUI.Name = "InvisibilityGUI"
InvisibilityGUI.Parent = game.CoreGui
InvisibilityGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
InvisibilityGUI.ResetOnSpawn = false

Frame.Parent = InvisibilityGUI
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.328990221, 0, 0.266187042, 0)
Frame.Size = UDim2.new(0.368892521, 0, 0.407194257, 0)

UICorner.CornerRadius = UDim.new(0.0500000007, 0)
UICorner.Parent = Frame

UIStroke.Parent = Frame
UIStroke.Color = Color3.fromRGB(255, 238, 0)
UIStroke.Thickness = 0.013

UIAspectRatioConstraint.Parent = Frame
UIAspectRatioConstraint.AspectRatio = 1.601

TextLabel.Parent = Frame
TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.BorderSizePixel = 0
TextLabel.Position = UDim2.new(0, 0, -5.3917983e-08, 0)
TextLabel.Size = UDim2.new(1, 0, 0.193865955, 0)
TextLabel.Font = Enum.Font.Unknown
TextLabel.Text = "Invisibility"
TextLabel.TextColor3 = Color3.fromRGB(255, 247, 0)
TextLabel.TextScaled = true
TextLabel.TextSize = 14.000
TextLabel.TextWrapped = true

UIStroke_2.Parent = TextLabel
UIStroke_2.Color = Color3.fromRGB(255, 238, 0)
UIStroke_2.Thickness = 0.090
UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

UICorner_2.CornerRadius = UDim.new(0.150000006, 0)
UICorner_2.Parent = TextLabel

UITextSizeConstraint.Parent = TextLabel
UITextSizeConstraint.MaxTextSize = 55

TextButton.Parent = Frame
TextButton.BackgroundColor3 = Color3.fromRGB(13, 12, 0)
TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton.BorderSizePixel = 0
TextButton.Position = UDim2.new(0.286541879, 0, 0.387128085, 0)
TextButton.Size = UDim2.new(0.409752578, 0, 0.297662199, 0)
TextButton.Font = Enum.Font.Unknown
TextButton.Text = "OFF/ON"
TextButton.TextColor3 = Color3.fromRGB(255, 234, 0)
TextButton.TextScaled = true
TextButton.TextSize = 14.000
TextButton.TextWrapped = true

UIStroke_3.Parent = TextButton
UIStroke_3.Color = Color3.fromRGB(255, 238, 0)
UIStroke_3.Thickness = 0.075
UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

UICorner_3.CornerRadius = UDim.new(0.100000001, 0)
UICorner_3.Parent = TextButton

UITextSizeConstraint_2.Parent = TextButton
UITextSizeConstraint_2.MaxTextSize = 36

-- Scripts:

local function JTLK_script() -- TextButton.LocalScript 
	local script = Instance.new('LocalScript', TextButton)

	local button = script.Parent -- The button in the GUI
	local player = game.Players.LocalPlayer -- Get the player
	local invis = false
	
	button.MouseButton1Click:Connect(function()
		invis = not invis
	
		if invis == true then
			local originalCFrame = player.Character.HumanoidRootPart.CFrame
	
			-- Create the part 9000 studs in the sky
			local part = Instance.new("Part")
			part.Size = Vector3.new(4, 1, 4) -- Customize the size of the part
			part.Position = Vector3.new(0, 1000, 0) -- Position it 9000 studs in the sky
			part.Anchored = true
			part.Parent = workspace
			game.Workspace.Camera.CameraType = Enum.CameraType.Fixed
	
			-- Create a clone of the player's character at the original position and orientation
	
			-- Teleport the player to the part
			player.Character.Archivable = true
			player.Character:SetPrimaryPartCFrame(part.CFrame)
			task.wait(0.2)
			player.Character.HumanoidRootPart.Anchored = true
			task.wait(0.1)
			local clone = player.Character:Clone()
			clone.Parent = workspace
			clone.Name = "CloneChar"
			clone.HumanoidRootPart.CFrame = originalCFrame
			game.Workspace.Camera.CameraSubject = clone.Humanoid
			game.Workspace.Camera.CameraType = Enum.CameraType.Custom
			clone.HumanoidRootPart.Anchored = false
			game.Players.LocalPlayer.Character = clone
			local animcloned = player.Character.Animate:Clone()
			clone.Animate:Destroy()
			animcloned.Parent = clone
			part:Destroy()
			-- parts of clone --
			for _, part in pairs(clone:GetChildren()) do
				if part:IsA("BasePart") then
					if part.Name ~= "HumanoidRootPart" then
						part.Transparency = 0.5
					end
	
				end
			end
		else
	
			local user = game.Players.LocalPlayer.Name
			local realuser = game.Workspace:FindFirstChild(user)
			local currentclone = game.Workspace:WaitForChild("CloneChar")
			local newpart = Instance.new("Part", game.Workspace)
			newpart.Position = currentclone.HumanoidRootPart.Position
			newpart.Anchored = true
			newpart.CanCollide = false
			realuser.HumanoidRootPart.Anchored = false
			currentclone:Destroy()
			player.Character = realuser
			game.Workspace.Camera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid
			task.wait(0.1)
			player.Character:SetPrimaryPartCFrame(newpart.CFrame + Vector3.new(0,5,0))
			task.wait(0.1)
			newpart:Destroy()
		end
	end)
end
coroutine.wrap(JTLK_script)()
local function GKWYP_script() -- Frame.LocalScript 
	local script = Instance.new('LocalScript', Frame)

	script.Parent.Active = true
	script.Parent.Draggable = true
end
coroutine.wrap(GKWYP_script)()
