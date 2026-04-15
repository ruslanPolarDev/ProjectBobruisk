local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.Knit)

local DropService = Knit.CreateService {
	Name = "DropService",
	Client = {},
}

function DropService:KnitStart()
	task.spawn(function()
		while task.wait(60) do
			self:SpawnRandomDrop()
		end
	end)
end

function DropService:SpawnRandomDrop()
	local drop = Instance.new("Part")
	drop.Size = Vector3.new(2, 2, 2)
	drop.Position = Vector3.new(math.random(-100, 100), 100, math.random(-100, 100))
	drop.Anchored = false
	drop.Parent = workspace

	drop.Touched:Connect(function(hit)
		local humanoid = hit.Parent:FindFirstChild("Humanoid")
		if humanoid then
			drop:Destroy()
		end
	end)
end

return DropService