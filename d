local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()
local player = game.Players.LocalPlayer
local character = player.Character
local humanoid = character:FindFirstChild("Humanoid")
local lumber = game.workspace.Map
local wood 
local bool 
local humseat = humanoid.SeatPart
local Window = Fluent:CreateWindow({
    Title = "Fluent " .. Fluent.Version,
    SubTitle = "by dawid",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true, 
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl 
})

local Tabs = {
    Main = Window:AddTab({ Title = "Main", Icon = "" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

local Options = Fluent.Options

do
    Fluent:Notify({
        Title = "Notification",
        Content = "This is a notification",
        SubContent = "SubContent", 
        Duration = 5 
    })
    Tabs.Main:AddParagraph({
        Title = "Paragraph",
        Content = "This is a paragraph.\nSecond line!"
    })

    local Toggle = Tabs.Main:AddToggle("MyToggle", {Title = "INF Volume", Default = false })
    local enabled = false
	Toggle:OnChanged(function(t)
    	enabled = t
	end)
	task.spawn(function()
    	while true do
        	task.wait()
        	if enabled then
				if humanoid.SeatPart then
					humanoid.SeatPart.Parent:SetAttribute("CurrentVolume", 0)
					humanoid.SeatPart.Parent.VehicleStats:SetAttribute("Volume", 99999)
				end
        	end
			if not enabled then
				humanoid.SeatPart.Parent.VehicleStats:SetAttribute("Volume", 200)
			end
    	end
	end)
    Options.MyToggle:SetValue(false)


  local Toggle = Tabs.Main:AddToggle("MyToggle", {Title = "INF Volume", Default = false })
    local enabled = false
	Toggle:OnChanged(function(t)
    	enabled = t
	end)
	task.spawn(function()
    	while true do
        	task.wait()
        if enabled then
				if lumber then
          for _, log in pairs(lumber:GetChildren() do
            if log:IsA("Model") then
              for _, bool in pairs(wood:GetChildren() do
                if bool.Name  == humanoid.Parent.Name then
                  wood.Trunk1.CFrame = humseat.Parent.Weld.Bedregion
                else return end
              end
            end
          end
        end
				
			    if not enabled then
				    return end
			    end
    	end
	end)
    Options.MyToggle:SetValue(false)
  
end

SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("FluentScriptHub")
SaveManager:SetFolder("FluentScriptHub/specific-game")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
Window:SelectTab(1)
Fluent:Notify({
    Title = "Fluent",
    Content = "The script has been loaded.",
    Duration = 8
})
SaveManager:LoadAutoloadConfig()
