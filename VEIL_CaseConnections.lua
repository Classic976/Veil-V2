-- VEIL v1.7.1 FIX
-- ServerScriptService > VEIL_CaseConnections

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:WaitForChild("VEIL_Event")

local names = {
	"Strange Footprints",
	"Torn Paper",
	"Broken Clock",
	"Old Record",
	"Unknown Symbol",
	"Sealed Letter"
}

local connections = {}

local function attributeName(name)
	return "VEIL_Clue_" .. name:gsub("%s+", "_")
end

local function validClue(name)
	return table.find(names, name) ~= nil
end

local function keyFor(a, b)
	if a < b then
		return a .. "|" .. b
	end
	return b .. "|" .. a
end

local function sync()
	event:FireAllClients("CaseConnectionsSync", connections)
end

event.OnServerEvent:Connect(function(player, action, a, b)

	if action == "CaseConnect" then

		if typeof(a) ~= "string" or typeof(b) ~= "string" then
			return
		end

		if a == b then return end
		if not validClue(a) or not validClue(b) then return end

		if player:GetAttribute(attributeName(a)) ~= true then
			event:FireClient(player, "CaseConnectionError", "You have not collected clue A")
			return
		end

		if player:GetAttribute(attributeName(b)) ~= true then
			event:FireClient(player, "CaseConnectionError", "You have not collected clue B")
			return
		end

		local key = keyFor(a, b)

		if connections[key] then
			event:FireClient(player, "CaseConnectionError", "Connection already exists")
			return
		end

		connections[key] = {
			a = a,
			b = b,
			creator = player.DisplayName,
			creatorUserId = player.UserId
		}

		print("[VEIL] Connection created:", a, "<->", b)

		sync()

	elseif action == "CaseDisconnect" then

		if typeof(a) ~= "string" or typeof(b) ~= "string" then
			return
		end

		local key = keyFor(a, b)
		local connection = connections[key]

		if not connection then return end

		if connection.creatorUserId ~= player.UserId then
			return
		end

		connections[key] = nil
		sync()

	elseif action == "RequestCaseConnections" then

		event:FireClient(player, "CaseConnectionsSync", connections)

	end
end)

print("[VEIL] CaseConnections server loaded")
