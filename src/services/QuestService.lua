local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.Knit)

local QuestService = Knit.CreateService {
	Name = "QuestService",
	Client = {
		QuestUpdated = Knit.CreateSignal(),
	},
}

local activeQuests = {} 

function QuestService:KnitInit()
	game.Players.PlayerRemoving:Connect(function(plr)
		activeQuests[plr.UserId] = nil
	end)
end

function QuestService.Client:AcceptQuest(player, questId)
	return self.Server:StartQuest(player, questId)
end

function QuestService:StartQuest(player, questId)
	if activeQuests[player.UserId] then return false end

	activeQuests[player.UserId] = {
		Id = questId,
		Progress = 0,
		Target = 5 
	}
	
	self.Client.QuestUpdated:Fire(player, questId, 0)
	return true
end

function QuestService:AddProgress(player, amount)
	local data = activeQuests[player.UserId]
	if not data then return end

	data.Progress += amount
	
	if data.Progress >= data.Target then
		activeQuests[player.UserId] = nil
		self.Client.QuestUpdated:Fire(player, "Completed", data.Target)
	else
		self.Client.QuestUpdated:Fire(player, data.Id, data.Progress)
	end
end

return QuestService