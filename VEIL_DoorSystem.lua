-- VEIL v0.7 DOOR SYSTEM

local TweenService = game:GetService("TweenService")

local world = workspace:WaitForChild("VEIL_WORLD")

local doors = {}

local function setupDoor(door)
	if not door:IsA("BasePart") then return end
	if door:GetAttribute("DoorSetup") then return end

	door:SetAttribute("DoorSetup", true)

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Open / Close"
	prompt.ObjectText = "Door"
	prompt.KeyboardKeyCode = Enum.KeyCode.E
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 10
	prompt.RequiresLineOfSight = false
	prompt.Parent = door

	local closedCFrame = door.CFrame
	local openedCFrame = closedCFrame * CFrame.Angles(0, math.rad(85), 0)

	local isOpen = false
	local busy = false

	local sound = Instance.new("Sound")
	sound.Name = "DoorSound"
	sound.Volume = 0.5
	sound.Parent = door

	doors[door] = true

	prompt.Triggered:Connect(function(player)
		if busy then return end

		busy = true

		isOpen = not isOpen

		prompt.ActionText = isOpen and "Close" or "Open"

		door.CanCollide = not isOpen

		local target = isOpen and openedCFrame or closedCFrame

		local tween = TweenService:Create(
			door,
			TweenInfo.new(
				0.65,
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.Out
			),
			{CFrame = target}
		)

		tween:Play()
		tween.Completed:Wait()

		busy = false
	end)
end

for _, object in ipairs(world:GetDescendants()) do
	if object.Name == "VEIL_Door" then
		setupDoor(object)
	end
end

world.DescendantAdded:Connect(function(object)
	if object.Name == "VEIL_Door" then
		task.wait()
		setupDoor(object)
	end
end)

print("VEIL Door System Loaded")
