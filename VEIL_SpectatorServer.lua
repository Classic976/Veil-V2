-- VEIL SPECTATOR SERVER

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:WaitForChild("VEIL_Event")

local function getAlivePlayers()
	local result = {}

	for _, player in ipairs(Players:GetPlayers()) do
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid and humanoid.Health > 0 then
			table.insert(result, player)
		end
	end

	return result
end

local function updateSpectators()
	local alivePlayers = getAlivePlayers()
	local ids = {}

	for _, player in ipairs(alivePlayers) do
		table.insert(ids, player.UserId)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid and humanoid.Health <= 0 then
			event:FireClient(player, "Spectate", ids)
		end
	end
end

local function setupPlayer(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")

		humanoid.Died:Connect(function()
			task.wait(1)
			updateSpectators()
		end)
	end)
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

print("VEIL Spectator system loaded")
