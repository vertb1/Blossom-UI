local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local LibraryUrl = "https://raw.githubusercontent.com/vertb1/Blossom-UI/refs/heads/main/Int.lua"
local LibrarySource = game:HttpGet(LibraryUrl, true)
local WatermarkName = 'local third = text(("%s (@%s)"):format(player.DisplayName, player.Name), 11, Enum.FontWeight.SemiBold)'
local PrivateWatermark = 'local third = text("ecxp3", 11, Enum.FontWeight.SemiBold)'
local WatermarkStart, WatermarkEnd = string.find(LibrarySource, WatermarkName, 1, true)
if not WatermarkStart or string.find(LibrarySource, WatermarkName, WatermarkEnd + 1, true) then
	error("Could not safely apply the watermark privacy change; the library source may have changed.")
end
LibrarySource = string.sub(LibrarySource, 1, WatermarkStart - 1)
	.. PrivateWatermark
	.. string.sub(LibrarySource, WatermarkEnd + 1)

local Blossom = loadstring(LibrarySource)()

local Window = Blossom.new({
	Title = "ecxp3",
	Script = "ecxp3.lua",
	Build = "Developer Edition",
	Theme = "Neon Mirage",
	MenuKey = Enum.KeyCode.RightShift,
	Font = "Inter",
	Logo = "logo",
	TintLogo = true,
	Size = Vector2.new(640, 520),
	MinSize = Vector2.new(520, 380),
	Resizable = true,
	Instant = true,
	UnlockMouse = true,
	Favourites = true,
	Plugins = false,
})

local PingStat = Stats.Network.ServerStatsItem["Data Ping"]
local PingElapsed = 0
local PingConnection = RunService.Heartbeat:Connect(function(dt)
	PingElapsed += dt
	if PingElapsed < 0.5 then return end
	PingElapsed = 0
	Window:SetWatermarkStats(string.format("%.9f ms", PingStat:GetValue()))
end)
Window.Screen.Destroying:Once(function()
	PingConnection:Disconnect()
end)

-- Resize from code after construction.
Window:SetSize(660, 540)

Window:Category("Core")
local Combat = Window:Tab({ Name = "Combat", Icon = "target" })
local Aimbot = Combat:Section({
	Name = "Aimbot",
	Icon = "target",
	Side = 1,
	Description = "A complete combat control example",
	Collapsible = true,
})

local Enabled = Aimbot:Toggle({
	Name = "Enabled",
	Default = true,
	Keybind = Enum.KeyCode.C,
	KeybindMode = "Toggle",
	Color = Color3.fromRGB(255, 86, 255),
	Warning = "The feature is marked as risky by the library.",
	Description = "A keybound toggle with an inline color.",
	Callback = function(Value)
		print("ecxp3 Aimbot:", Value)
	end,
})

local FOV = Aimbot:Slider({
	Name = "Field of View",
	Min = 20,
	Max = 180,
	Default = 90,
	Decimals = 0,
	Suffix = " deg",
	Description = "Drag the track or edit the value.",
	Callback = function(Value)
		print("ecxp3 FOV:", Value)
	end,
})

local Smoothing = Aimbot:RangeSlider({
	Name = "Smoothing",
	Min = 0,
	Max = 100,
	Default = { 20, 70 },
	Decimals = 0,
	Suffix = "%",
	Description = "A range for minimum and maximum smoothing.",
	Callback = function(Value)
		print("ecxp3 Smoothing:", Value[1], "-", Value[2])
	end,
})

local Priority = Aimbot:Number({
	Name = "Priority",
	Min = 0,
	Max = 10,
	Step = 1,
	Default = 5,
	Description = "A stepped number control.",
	Callback = function(Value)
		print("ecxp3 Priority:", Value)
	end,
})

local TargetPart = Aimbot:Dropdown({
	Name = "Target Part",
	Options = { "Head", "UpperTorso", "HumanoidRootPart", "Closest Point" },
	Default = "Head",
	MaxRows = 4,
	Description = "A normal dropdown.",
	Callback = function(Value)
		print("ecxp3 Target:", Value)
	end,
})

local Risk = Aimbot:Toggle({
	Name = "Experimental",
	Default = false,
	Warning = true,
	Description = "Turning this on demonstrates the first-warning notification.",
	Callback = function(Value)
		print("ecxp3 Experimental:", Value)
	end,
})

local Unbound = Aimbot:Toggle({
	Name = "Right-Click Binding",
	Default = false,
	NoBind = true,
	Description = "No key by default. Right-click this row to bind one.",
	Callback = function(Value)
		print("ecxp3 Right-Click Binding:", Value)
	end,
})

local Targets = Aimbot:Dropdown({
	Name = "Target Groups",
	Options = { "Players", "Friends", "NPCs", "Vehicles" },
	Default = { "Players", "NPCs" },
	Multi = true,
	MaxRows = 4,
	Description = "A multi-select dropdown.",
	Callback = function(Value)
		print("ecxp3 Target Groups:", Value)
	end,
})

local Mode = Aimbot:Segmented({
	Name = "Aim Mode",
	Options = { "Silent", "Camera", "Hybrid" },
	Default = "Camera",
	Description = "A segmented control with a sliding highlight.",
	Callback = function(Value)
		print("ecxp3 Aim Mode:", Value)
	end,
})

local Favourites = Aimbot:Chips({
	Name = "Active Profiles",
	Options = { "Normal", "Sniper", "Close Range", "Stealth" },
	Default = { "Normal", "Close Range" },
	Multi = true,
	Description = "Pill controls that wrap automatically.",
	Callback = function(Value)
		print("ecxp3 Profiles:", Value)
	end,
})

local Row = Aimbot:Row()
local HorizontalFOV = Row:Slider({
	Name = "Horizontal FOV",
	Min = 20,
	Max = 180,
	Default = 90,
	Description = "First cell in a side-by-side row.",
	Callback = function(Value)
		print("ecxp3 Horizontal FOV:", Value)
	end,
})
local VerticalFOV = Row:Slider({
	Name = "Vertical FOV",
	Min = 20,
	Max = 180,
	Default = 75,
	Description = "Second cell in a side-by-side row.",
	Callback = function(Value)
		print("ecxp3 Vertical FOV:", Value)
	end,
})

Aimbot:Divider({ Text = "Keybinds" })

local Panic = Aimbot:Keybind({
	Name = "Panic Key",
	Default = Enum.KeyCode.P,
	Mode = "Toggle",
	Description = "A standalone keybind.",
	Callback = function()
		print("ecxp3 Panic key pressed")
	end,
})

local Duplicate = Aimbot:Toggle({
	Name = "Duplicate Key",
	Default = false,
	Keybind = Enum.KeyCode.C,
	Description = "Rebinding C here demonstrates duplicate-key confirmation.",
	Callback = function(Value)
		print("ecxp3 Duplicate Key:", Value)
	end,
})

local Weapon = Combat:Section({
	Name = "Weapon",
	Icon = "bullet",
	Side = 2,
	Collapsible = true,
})

local Trigger = Weapon:Toggle({
	Name = "Triggerbot",
	Default = false,
	Keybind = Enum.KeyCode.T,
	Warning = "Automatic firing may be restricted.",
	Description = "A triggerbot toggle.",
	Settings = function(Panel)
		Panel:Slider({
			Name = "Trigger Delay",
			Min = 0,
			Max = 500,
			Default = 60,
			Decimals = 0,
			Suffix = " ms",
			Description = "Delay inside the element settings panel.",
		})
		Panel:Toggle({
			Name = "Visible Check",
			Default = true,
			Description = "Extra setting for Triggerbot.",
		})
	end,
	Callback = function(Value)
		print("ecxp3 Triggerbot:", Value)
	end,
})

local Recoil = Weapon:RangeSlider({
	Name = "Recoil Control",
	Min = 0,
	Max = 100,
	Default = { 15, 45 },
	Suffix = "%",
	Description = "Horizontal and vertical recoil range.",
})

local ShotDelay = Weapon:Number({
	Name = "Shot Delay",
	Min = 0,
	Max = 1000,
	Step = 10,
	Default = 100,
	Suffix = " ms",
	Description = "Time between shots.",
})

local AmmoMode = Weapon:Dropdown({
	Name = "Ammo Mode",
	Options = { "Current", "Primary", "Secondary", "Auto" },
	Default = "Current",
	Description = "Select an ammo source.",
})

Window:Category("World")
local Visuals = Window:Tab({ Name = "Visuals", Icon = "globe" })

local PlayersVisual = Visuals:Section({
	Name = "Player Visuals",
	Icon = "user",
	Side = 1,
})

local ESP = PlayersVisual:Toggle({
	Name = "Player ESP",
	Default = true,
	Keybind = Enum.KeyCode.E,
	Color = Color3.fromRGB(86, 219, 255),
	Description = "ESP with inline keybind and color.",
	Callback = function(Value)
		print("ecxp3 ESP:", Value)
	end,
})

local Chams = PlayersVisual:Toggle({
	Name = "Chams",
	Default = false,
	NoBind = true,
	Description = "Right-click to assign a key.",
})

local ESPStyle = PlayersVisual:Segmented({
	Name = "ESP Style",
	Options = { "Boxes", "Corners", "Names", "Skeleton" },
	Default = "Corners",
})

local ESPDistance = PlayersVisual:Slider({
	Name = "Max Distance",
	Min = 100,
	Max = 5000,
	Default = 1500,
	Decimals = 0,
	Suffix = " studs",
})

local VisualColor = PlayersVisual:Colorpicker({
	Name = "ESP Color",
	Default = Color3.fromRGB(255, 86, 255),
	Alpha = 0,
	Description = "HSV, alpha, Rainbow, and Pulse controls.",
	Callback = function(Value, Alpha)
		print("ecxp3 ESP Color:", Value:ToHex(), Alpha)
	end,
})

local World = Visuals:Section({
	Name = "World",
	Icon = "globe",
	Side = 2,
})

World:Toggle({
	Name = "Fullbright",
	Default = false,
	Description = "Example world toggle.",
})

World:Dropdown({
	Name = "Weather",
	Options = { "Default", "Clear", "Rain", "Storm", "Night" },
	Default = "Default",
})

World:Chips({
	Name = "World Elements",
	Options = { "Loot", "Doors", "Crates", "Vehicles" },
	Default = { "Loot", "Crates" },
	Multi = true,
})

World:Paragraph({
	Title = "ecxp3 Visual Notice",
	Text = "This tab demonstrates labels, paragraphs, chips, dropdowns, colors, and segmented controls.",
})

local InlineLabel = World:Label({
	Name = "Inline Controls",
	Text = "Inline Label",
	Keybind = Enum.KeyCode.L,
	KeybindMode = "Toggle",
	Color = Color3.fromRGB(240, 182, 64),
	Description = "A label with inline keybind and color controls.",
})

local PlayerTab = Window:Tab({ Name = "Players", Icon = "user" })

local PlayerSection = PlayerTab:Section({
	Name = "Server Players",
	Icon = "user",
	Side = 1,
	Description = "Live player dropdown and searchable player list",
})

local PlayerDropdown = PlayerSection:PlayerDropdown({
	Name = "Player",
	Default = nil,
	ExcludeSelf = false,
	MaxRows = 8,
	Description = "Updates when players join or leave.",
	Callback = function(Value)
		print("ecxp3 Selected Player:", Value)
	end,
})

local PlayerList = PlayerSection:PlayerList({
	Name = "Player List",
	Height = 180,
	Search = true,
	Placeholder = "Search server players",
	Empty = "No players",
	Actions = { "Whitelist", "Target", "Spectate" },
	Momentary = { "Spectate" },
	Description = "Whitelist and target tags persist by UserId.",
	Callback = function(Player, Action, Momentary)
		if Momentary then
			print("ecxp3 Spectate:", Player.Name)
		else
			print("ecxp3 Player Action:", Player.Name, Action)
		end
	end,
})

Window:Category("Library")
local UtilityTab = Window:Tab({ Name = "Utilities", Icon = "wrench" })

local ServerBrowser = UtilityTab:Section({
	Name = "Server Browser",
	Icon = "globe",
	Side = 1,
	Description = "Join or rejoin public servers",
})

ServerBrowser:Paragraph({
	Text = "Population choices are selected from up to the first 10 pages of public servers. Player matching accepts comma-separated usernames, display names, or user IDs and joins a server containing any match.",
})

local PlayerSearch = ServerBrowser:Textbox({
	Name = "Find Players",
	Placeholder = "username, display name, or user ID",
	Description = "Enter one or more names or IDs, separated by commas.",
})

local ServerSearchBusy = false

local function runServerAction(name, action)
	if ServerSearchBusy then return end
	ServerSearchBusy = true
	Window:Notify({ Text = name .. "...", Icon = "info", Duration = 2 })
	task.spawn(function()
		local success, message = pcall(action)
		ServerSearchBusy = false
		if not success then
			Window:Notify({
				Text = name .. " failed: " .. tostring(message),
				Icon = "info",
				Duration = 5,
			})
		end
	end)
end

local function scanPublicServers(playerNames)
	local servers, cursor = {}, nil

	for _ = 1, 10 do
		local query = "sortOrder=Asc&limit=100"
		if cursor then
			query ..= "&cursor=" .. HttpService:UrlEncode(cursor)
		end

		local url = ("https://games.roblox.com/v1/games/%d/servers/Public?%s"):format(game.PlaceId, query)
		local response = HttpService:JSONDecode(game:HttpGet(url, true))

		for _, server in response.data or {} do
			if type(server.id) == "string" and server.id ~= game.JobId
				and type(server.playing) == "number" and type(server.maxPlayers) == "number"
				and server.playing < server.maxPlayers then
				if playerNames then
					for _, player in server.players or {} do
						local name = string.lower(tostring(player.name or ""))
						local displayName = string.lower(tostring(player.displayName or ""))
						local userId = tostring(player.id or "")
						for _, wanted in playerNames do
							if wanted == name or wanted == displayName or wanted == userId then
								return server
							end
						end
					end
				else
					table.insert(servers, server)
				end
			end
		end

		cursor = response.nextPageCursor
		if not cursor or cursor == "" then break end
		task.wait(0.2)
	end

	if playerNames then return nil end
	return servers
end

local function joinServer(server)
	if not server then
		Window:Notify({
			Text = "No eligible server found in the scanned pages.",
			Icon = "info",
			Duration = 4,
		})
		return
	end

	TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Players.LocalPlayer)
end

local function joinPopulationServer(selection)
	local servers = scanPublicServers()
	if #servers == 0 then
		joinServer(nil)
		return
	end

	local chosen = servers[math.random(1, #servers)]
	for _, server in servers do
		if selection == "Lowest" and server.playing < chosen.playing then
			chosen = server
		elseif selection == "Highest" and server.playing > chosen.playing then
			chosen = server
		end
	end
	joinServer(chosen)
end

ServerBrowser:Button({
	Name = "Rejoin Current Server",
	Description = "Reconnect to this place server.",
	Callback = function()
		runServerAction("Rejoining", function()
			if game.JobId == "" then error("The current server ID is unavailable.") end
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer)
		end)
	end,
})

ServerBrowser:Button({
	Name = "Join Random Server",
	Description = "Join a random eligible server from the sampled pages.",
	Callback = function()
		runServerAction("Searching for a random server", function()
			joinPopulationServer("Random")
		end)
	end,
})

ServerBrowser:Button({
	Name = "Join Least-Populated",
	Description = "Join the server with the fewest players in the sample.",
	Callback = function()
		runServerAction("Searching for the least-populated server", function()
			joinPopulationServer("Lowest")
		end)
	end,
})

ServerBrowser:Button({
	Name = "Join Most-Populated",
	Description = "Join the server with the most players in the sample.",
	Callback = function()
		runServerAction("Searching for the most-populated server", function()
			joinPopulationServer("Highest")
		end)
	end,
})

ServerBrowser:Button({
	Name = "Join Server With Player",
	Description = "Join the first sampled server containing any entered player.",
	Callback = function()
		local playerNames = {}
		for name in string.gmatch(PlayerSearch.Instance.Text, "[^,]+") do
			name = string.lower(string.gsub(name, "^%s*(.-)%s*$", "%1"))
			if name ~= "" then table.insert(playerNames, name) end
		end
		if #playerNames == 0 then
			Window:Notify({ Text = "Enter at least one player name or user ID.", Icon = "info" })
			return
		end

		runServerAction("Searching for the specified players", function()
			joinServer(scanPublicServers(playerNames))
		end)
	end,
})

local Utility = UtilityTab:Section({
	Name = "Interface",
	Icon = "gear",
	Side = 1,
	Description = "Window, notification, dialog, and diagnostics tools",
})

local Instant = Utility:Toggle({
	Name = "Instant Menu",
	Default = true,
	Description = "Disables fades and drag smoothing.",
	Callback = function(Value)
		Window:SetInstant(Value)
	end,
})

local Shadows = Utility:Toggle({
	Name = "Shadows",
	Default = true,
	Description = "Controls library UI shadows.",
	Callback = function(Value)
		Window:SetShadows(Value)
	end,
})

local UnlockMouse = Utility:Toggle({
	Name = "Unlock Mouse",
	Default = true,
	Description = "Frees the cursor while ecxp3 is open.",
	Callback = function(Value)
		Window:SetUnlockMouse(Value)
	end,
})

local TextName = Utility:Textbox({
	Name = "Message",
	Placeholder = "Enter a notification...",
	Default = "ecxp3 ready",
	Description = "A textbox that commits on focus loss.",
	Callback = function(Value)
		print("ecxp3 Message:", Value)
	end,
})

Utility:Button({
	Name = "Show Notification",
	Description = "Creates a timed in-game notification.",
	Callback = function()
		Window:Notify({
			Text = TextName.Value,
			Icon = "check",
			Color = Color3.fromRGB(255, 86, 255),
			Duration = 4,
		})
	end,
})

Utility:Button({
	Name = "Open Dialog",
	Confirm = false,
	Description = "Demonstrates the library dialog queue.",
	Callback = function()
		Window:Dialog({
			Title = "ecxp3",
			Text = "This is a complete Blossom dialog example.",
			Confirm = "Accept",
			Cancel = "Dismiss",
			Callback = function(Accepted)
				Window:Notify({
					Text = Accepted and "Dialog accepted" or "Dialog dismissed",
					Icon = Accepted and "check" or "info",
				})
			end,
		})
	end,
})

Utility:Button({
	Name = "Resize 700 x 560",
	Confirm = "Resize?",
	ConfirmTime = 3,
	Description = "A confirmation button that resizes the window.",
	Callback = function()
		Window:SetSize(700, 560)
	end,
})

local Profiling = false

Utility:Button({
	Name = "Start Diagnostics",
	Callback = function()
		Profiling = not Profiling
		if Profiling then
			Blossom.Profile(Window, 5)
			Window:Notify({ Text = "Diagnostics started", Icon = "info" })
		else
			Blossom.Profile()
			Window:Notify({ Text = "Diagnostics stopped", Icon = "info" })
		end
	end,
})

Utility:Paragraph({
	Title = "Library Features",
	Text = "This example includes tabs, sections, two columns, search, keybinds, dialogs, notifications, favourites, plugins, profiles, theming, and element settings.",
})

local UtilityActions = UtilityTab:Section({
	Name = "Actions",
	Icon = "check",
	Side = 2,
})

local Listbox = UtilityActions:Listbox({
	Name = "Saved Selection",
	Height = 177,
	Empty = "No entries",
	Options = { "Alpha", "Bravo", "Charlie", "Delta", "Echo" },
	Callback = function(Value)
		print("ecxp3 Listbox:", Value)
	end,
})

UtilityActions:Divider({ Text = "Runtime Values" })

UtilityActions:Label({
	Name = "Status",
	Text = "ecxp3 is ready",
	Description = "A plain label.",
})

UtilityActions:Button({
	Name = "Read Values",
	Description = "Reads .Value fields from the controls.",
	Callback = function()
		local Stats = Blossom.Stats(Window)
		Window:Notify({
			Text = "Aimbot="
				.. tostring(Enabled.Value)
				.. " FOV="
				.. tostring(FOV.Value)
				.. " Priority="
				.. tostring(Priority.Value)
				.. " Instances="
				.. tostring(Stats.Instances),
			Icon = "info",
			Duration = 5,
		})
	end,
})

UtilityActions:Button({
	Name = "Set Values Silently",
	Description = "Calls :Set(value, silent) on live objects.",
	Callback = function()
		Enabled:Set(false, true)
		FOV:Set(120, true)
		Smoothing:Set({ 30, 80 }, true)
		Priority:Set(8, true)
		TargetPart:Set("HumanoidRootPart", true)
		Risk:Set(false, true)
		Targets:Set({ "Players", "Vehicles" }, true)
		Mode:Set("Hybrid", true)
		Favourites:Set({ "Sniper", "Stealth" }, true)
		HorizontalFOV:Set(110, true)
		VerticalFOV:Set(85, true)
		Panic:Set(Enum.KeyCode.F10, true)
		Duplicate:Set(false, true)
		ESP:Set(true, true)
		ESPStyle:Set("Skeleton", true)
		ESPDistance:Set(2400, true)
		VisualColor:Set(Color3.fromRGB(86, 219, 255), 0, true)
		InlineLabel:Set("Updated silently")
		TextName:Set("Silent notification", true)
		Listbox:Set("Charlie", true)
		Window:Notify({
			Text = "ecxp3 values updated silently",
			Icon = "check",
		})
	end,
})

UtilityActions:Button({
	Name = "Reset Example",
	Confirm = "Reset?",
	ConfirmTime = 3,
	Description = "Silently restores selected example values.",
	Callback = function()
		Enabled:Set(true, true)
		FOV:Set(90, true)
		Smoothing:Set({ 20, 70 }, true)
		Priority:Set(5, true)
		TargetPart:Set("Head", true)
		Risk:Set(false, true)
		Unbound:Set(false, true)
		Targets:Set({ "Players", "NPCs" }, true)
		Mode:Set("Camera", true)
		Favourites:Set({ "Normal", "Close Range" }, true)
		HorizontalFOV:Set(90, true)
		VerticalFOV:Set(75, true)
		Panic:Set(Enum.KeyCode.P, true)
		Duplicate:Set(false, true)
		ESP:Set(true, true)
		ESPStyle:Set("Corners", true)
		ESPDistance:Set(1500, true)
		VisualColor:Set(Color3.fromRGB(255, 86, 255), 0, true)
		InlineLabel:Set("Inline Label")
		TextName:Set("ecxp3 ready", true)
		Listbox:Set("Alpha", true)
		Window:SetSize(660, 540)
		Window:SetInstant(true)
		Window:SetShadows(true)
		Window:SetUnlockMouse(true)
		Instant:Set(true, true)
		Shadows:Set(true, true)
		UnlockMouse:Set(true, true)
		Window:Notify({
			Text = "ecxp3 reset",
			Icon = "reset",
		})
	end,
})

local SettingsTab = Window:Tab({
	Name = "Settings",
	Icon = "gear",
})
Window:BuildSettings(SettingsTab)
