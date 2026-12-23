VEIL_EvidenceVote.lua-- VEIL v1.3 Evidence Vote Server
-- ServerScriptService > VEIL_EvidenceVote

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:WaitForChild("VEIL_Event")
local evidence = {

	"Strange Footprints",
	"Torn Paper",
	"Broken Clock",
	"Old Record",
	"Unknown Symbol",
	"Sealed Letter"
}

local votes = {}
local lastResults = {}
local roundWasActive = false

local function getRoundPlayers()
	local list = {}

	for _, p in ipairs(Players:GetPlayers()) do
		if p:GetAttribute("VEIL_InRound") == true
			and p:GetAttribute("VEIL_Alive") ~= false then
			table.insert(list, p)
		end
	end

	return list
end

local function resetVotes()
	votes = {}
	lastResults = {}
end

local function countVotes()
	local counts = {}

	for _, name in ipairs(evidence) do
		counts[name] = 0
	end

	for voter, choice in pairs(votes) do
		if voter.Parent and voter:GetAttribute("VEIL_InRound") then
			if counts[choice] then
				counts[choice] += 1
			end
		end
	end

	return counts
end

local function broadcastResults()
	local counts = countVotes()

	event:FireAllClients("EvidenceVoteResults", counts)
end

event.OnServerEvent:Connect(function(player, action, data)
	if action ~= "EvidenceVote" then
		return
	end

	if player:GetAttribute("VEIL_InRound") ~= true then
		return
	end

	if player:GetAttribute("VEIL_Alive") == false then
		return
	end

	if typeof(data) ~= "string" then
		return
	end

	local valid = false

	for _, name in ipairs(evidence) do
		if data == name then
			valid = true
			break
		end
	end

	if not valid then
		return
	end

	votes[player] = data

	event:FireClient(player, "EvidenceVoteSubmitted", data)
	broadcastResults()
end)

Players.PlayerRemoving:Connect(function(player)
	votes[player] = nil
	broadcastResults()
end)

task.spawn(function()
	while true do
		task.wait(2)

		local active = #getRoundPlayers() > 0

		if not active and roundWasActive then
			resetVotes()
		end

		roundWasActive = active
	end
end)
