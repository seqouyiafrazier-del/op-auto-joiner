local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(0.5, -100, 0.5, -25)
button.Text = "Random Server Hop"
button.Parent = screenGui

button.MouseButton1Click:Connect(function()
	local success, result = pcall(function()
		return game:HttpGet(
			"https://games.roblox.com/v1/games/" ..
			game.PlaceId ..
			"/servers/Public?sortOrder=Asc&limit=100"
		)
	end)

	if success then
		local data = HttpService:JSONDecode(result)

		for _, server in ipairs(data.data) do
			if server.playing < server.maxPlayers and server.id ~= game.JobId then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id)
				break
			end
		end
	end
end)
