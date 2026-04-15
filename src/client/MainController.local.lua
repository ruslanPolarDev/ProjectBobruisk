local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Knit = require(ReplicatedStorage.Packages.Knit)

local QuestService
local WeatherService

Knit.Start():andThen(function()
	QuestService = Knit.GetService("QuestService")
	WeatherService = Knit.GetService("WeatherService")
	
	QuestService.QuestUpdated:Connect(function(questId, progress)
		if questId == "Completed" then
			print("Completed")
		else
			print(questId, progress)
		end
	end)
	
	WeatherService.WeatherChanged:Connect(function(newWeather)
		if newWeather == "Rain" then
			Lighting.ClockTime = 18
			Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
		elseif newWeather == "Fog" then
			Lighting.FogEnd = 150
		else
			Lighting.FogEnd = 100000
			Lighting.ClockTime = 12
			Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
		end
	end)
	
end):catch(warn)