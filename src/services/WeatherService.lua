local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.Knit)

local WeatherService = Knit.CreateService {
	Name = "WeatherService",
	Client = {
		WeatherChanged = Knit.CreateSignal(),
	},
}

local weatherTypes = {"Clear", "Rain", "Fog"}
local currentWeather = "Clear"

function WeatherService:KnitStart()
	task.spawn(function()
		while task.wait(180) do
			local rand = math.random(1, #weatherTypes)
			currentWeather = weatherTypes[rand]
			
			self.Client.WeatherChanged:FireAll(currentWeather)
		end
	end)
end

function WeatherService.Client:GetCurrentWeather(player)
	return currentWeather
end

return WeatherService