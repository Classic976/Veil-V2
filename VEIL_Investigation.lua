-- VEIL v1.7 | INVESTIGATION
-- ServerScriptService > VEIL_Investigation

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:WaitForChild("VEIL_Event")

local folder = workspace:FindFirstChild("VEIL_CLUES")
if folder then folder:Destroy() end

folder = Instance.new("Folder")
folder.Name = "VEIL_CLUES"
folder.Parent = workspace

local clues = {
	{name="Strange Footprints", info="Marks discovered near the mansion grounds.", position=Vector3.new(-35,3,265)},
	{name="Torn Paper", info="A damaged piece of writing.", position=Vector3.new(35,3,265)},
	{name="Broken Clock", info="An old clock with an unusual condition.", position=Vector3.new(-35,3,335)},
	{name="Old Record", info="A forgotten record from the mansion.", position=Vector3.new(35,3,335)},
	{name="Unknown Symbol", info="A strange symbol found in the building.", position=Vector3.new(-20,3,300)},
	{name="Sealed Letter", info="A letter that was left unopened.", position=Vector3.new(20,3,300)}
}

local function attributeName(name)
	return "VEIL_Clue_" .. name:gsub("%s+", "_")
end

local function syncPlayer(player)
	local data = {}

	for _, clue in ipairs(clues) do
		if player:GetAttribute(attributeName(clue.name)) == true then
			data[clue.name] = clue.info
		end
	end

	event:FireClient(player, "ClueSync", data)
end

local function createClue(data, index)
	local part = Instance.new("Part")
	part.Name = "Clue_" .. index
	part.Size = Vector3.new(2,1,2)
	part.Position = data.position
	part.Anchored = true
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromRGB(130,100,180)
	part.Transparency = 0.15
	part.CanCollide = false
	part.Parent = folder

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Investigate"
	prompt.ObjectText = data.name
	prompt.HoldDuration = 1
	prompt.MaxActivationDistance = 10
	prompt.RequiresLineOfSight = false
	prompt.Parent = part

	prompt.Triggered:Connect(function(player)
		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")

		if not root then return end
		if (root.Position - part.Position).Magnitude > 12 then return end

		local attr = attributeName(data.name)

		if player:GetAttribute(attr) then
			event:FireClient(player, "ClueAlreadyCollected", data.name)
			return
		end

		player:SetAttribute(attr, true)

		event:FireClient(player, "Clue", data.name, data.info)
		event:FireClient(player, "ClueCollected", data.name)

		syncPlayer(player)
	end)
end

for index, data in ipairs(clues) do
	createClue(data, index)
end

event.OnServerEvent:Connect(function(player, action)
	if action == "RequestClues" then
		syncPlayer(player)
	end
end)

Players.PlayerAdded:Connect(function(player)
	task.delay(2, function()
		if player.Parent then
			syncPlayer(player)
		end
	end)
end)

for _, player in ipairs(Players:GetPlayers()) do
	task.delay(2, function()
		if player.Parent then
			syncPlayer(player)
		end
	end)
end
