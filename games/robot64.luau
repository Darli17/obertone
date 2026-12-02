--[[
░████████   ░██     ░██    ░██████████░██     ░██ ░██████████    ░███████      ░███    ░█████████  ░██         ░██████
░██    ░██   ░██   ░██         ░██    ░██     ░██ ░██            ░██   ░██    ░██░██   ░██     ░██ ░██           ░██  
░██    ░██    ░██ ░██          ░██    ░██     ░██ ░██            ░██    ░██  ░██  ░██  ░██     ░██ ░██           ░██  
░████████      ░████           ░██    ░██████████ ░█████████     ░██    ░██ ░█████████ ░█████████  ░██           ░██  
░██     ░██     ░██            ░██    ░██     ░██ ░██            ░██    ░██ ░██    ░██ ░██   ░██   ░██           ░██  
░██     ░██     ░██            ░██    ░██     ░██ ░██            ░██   ░██  ░██    ░██ ░██    ░██  ░██           ░██  
░█████████      ░██            ░██    ░██     ░██ ░██████████    ░███████   ░██    ░██ ░██     ░██ ░██████████ ░██████
                                                                                                                      
                                                                                                                      
                                                                                                                      
░██████████ ░███    ░██     ░█████   ░██████   ░██     ░██ ░██                                                        
░██         ░████   ░██       ░██   ░██   ░██   ░██   ░██  ░██                                                        
░██         ░██░██  ░██       ░██  ░██     ░██   ░██ ░██   ░██                                                        
░█████████  ░██ ░██ ░██       ░██  ░██     ░██    ░████    ░██                                                        
░██         ░██  ░██░██ ░██   ░██  ░██     ░██     ░██     ░██                                                        
░██         ░██   ░████ ░██   ░██   ░██   ░██      ░██                                                                
░██████████ ░██    ░███  ░██████     ░██████       ░██     ░██                                                        
                                                                                                                      
                                                                                                                      
]]
-- //STRINGS\\

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()


WindUI:Notify({
    Title = "Obertone",
    Content = "[✅] loading...",
    Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
    Duration = 3,
})

task.wait(3)

WindUI:Notify({
    Title = "Obertone",
    Content = "[✅] loaded! coded by thedarli",
    Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
    Duration = 5,
})

-- //CURSOR FIX\\

local plrgui = game.Players.LocalPlayer.PlayerGui
local coregui = game:GetService("CoreGui")

local cursorClone = plrgui.Cursor:Clone()
local cursor = plrgui.Cursor

cursorClone.Parent = coregui
cursor.UI.ImageTransparency = 1

cursorClone.DisplayOrder = 5555
cursorClone.UI.Visible = true

local version = 1

local Window = WindUI:CreateWindow({
    Title = "Obertone [v1] [release]", -- window title
    Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://" or URL. optional
    Folder = "Obertone",
    Theme = "Amber",
    OpenButton = {
        Title = "Obertone",
        Icon = "rbxassetid://107765095938421",
        CornerRadius = UDim.new(0,16),
        StrokeThickness = 2,
        Color = ColorSequence.new( -- only gradient 
            Color3.fromHex("FF0F7B"), 
            Color3.fromHex("F89B29")
        ),
        OnlyMobile = false,
        Enabled = true,
        Draggable = true,
    },
    BackgroundImageTransparency = 0.42,
})

-- //FUNCTIONS\\

local function outfit(msg)
    local visfolder = game.ReplicatedStorage.Assets.Vis

    local outfit1 = visfolder[msg]
    local outfitDEF = visfolder.Default

    outfitDEF.Name = msg.."2"
    outfit1.Name = "Default"
    outfi1DEF.Name = msg
end

local function room(msg)
    local RS = game.ReplicatedStorage
    local rooms = RS.Assets.mapdebris
    local room = rooms[msg]:Clone()

    workspace.char.Anchored = true
    room.Parent = workspace
    workspace.char.CFrame = room.TeleMap.CFrame
    task.wait(1)
    workspace.char.Anchored = false
    task.wait(2)
    room:Destroy()
end
local function telemap(msg)
    for i,v in ipairs(workspace.hub:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "TeleMap" then
            if v.to.Value == msg then
                workspace.char.Anchored = true
                workspace.char.CFrame = v.CFrame
                task.wait(1)
                workspace.char.Anchored = false
            end
        end
    end
end

-- //SCRIPT\\

local FPSTag = Window:Tag({
    Title = "FPS: 0",
})
local PlayerTag = Window:Tag({
    Title = game.Players.LocalPlayer.Name,
    Color = Color3.fromRGB(255, 128, 0),
})

local Player = Window:Tab({
    Title = "Player",
    Icon = "box", -- optional
})

local Saves = Window:Tab({
    Title = "Progress",
    Icon = "save", -- optional
})

local Maps = Window:Tab({
    Title = "Maps",
    Icon = "earth", -- optional
})

local Spawner = Window:Section({
    Title = "Spawner",
    Icon = "apple", --optional
})

local Obj_Spawner = Spawner:Tab({
    Title = "Object Spawner", 
    Icon = "apple"
})
local Item_Spawner = Spawner:Tab({
    Title = "Item Spawner", 
    Icon = "apple"
})
local Mob_Spawner = Spawner:Tab({
    Title = "Mobs Spawner",
    Icon = "apple"
})

local Preferences = Window:Tab({
    Title = "Preferences",
    Icon = "option", -- optional
})

local Manip = Window:Tab({
    Title = "Fun",
    Icon = "smile", -- optional
})

local Check = Window:Tab({
    Title = "Checkpoints",
    Icon = "coins", --optional
})

local Outfits = Window:Tab({
    Title = "Outfits",
    Icon = "person-standing", --optional
})

local Scripts = Window:Tab({
    Title = "Scripts",
    Icon = "newspaper", --optional
})

Player:Section({
    Title = "Position Buttons +"
})

local Button = Player:Button({
    Title = "+X",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(15, 0, 0)
    end
})
local Button = Player:Button({
    Title = "+Y",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(0, 15, 0)
    end
})
local Button = Player:Button({
    Title = "+Z",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(0, 0, 15)
    end
})

Player:Section({
    Title = "Position Buttons -"
})

local Button = Player:Button({
    Title = "-X",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(-15, 0, 0)
    end
})
local Button = Player:Button({
    Title = "-Y",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(0, -15, 0)
    end
})
local Button = Player:Button({
    Title = "-Z",
    Icon = "arrow-up",
    Callback = function()
        workspace.char.CFrame = workspace.char.CFrame+Vector3.new(0, 0, -15)
    end
})

Player:Section({
    Title = "Attributes"
})

local Toggle = Player:Toggle({
    Title = "Noclip",
    Value = false,
    Callback = function(state)
        if state == false then
            workspace.char.CanCollide = true
        end
        if state == true then
            workspace.char.CanCollide = false
        end
    end
})

Player:Section({
    Title = "Player Editor [UNFINISHED, VERY BUGGY]"
})

local character = workspace.vis

local Colorpicker = Player:Colorpicker({
    Title = "Head Color",
    Default = character.head.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.head.Color = color
    end
})
local Colorpicker = Player:Colorpicker({
    Title = "Torso Color",
    Default = character.torso.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.torso.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Right Sleeve Color",
    Default = character.armA.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.armA.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Left Sleeve Color",
    Default = character.armB.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.armB.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Right Arm Color",
    Default = character.armC.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.armC.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Left Arm Color",
    Default = character.armD.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.armD.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Right Leg Color",
    Default = character.legA.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.legA.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Left Leg Color",
    Default = character.legB.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.legB.Color = color
    end
})

local Colorpicker = Player:Colorpicker({
    Title = "Dot Color",
    Default = character.dot.Color, -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        character.dot.Color = color
    end
})

Saves:Section({
    Title = "Saves"
})

local Button = Saves:Button({
    Title = "100% Save File",
    Icon = "save",
    Callback = function()
        local Popup = WindUI:Popup({
            Title = "Your progress will be deleted. Continue???",
            Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
            Buttons = {
                {
                 Title = "Yes",
                 Icon = "check", -- optional
                 Variant = "Primary", -- "Primary", "Secondary", "Tertiary". optional
                 Callback = function()
                    print("Proceeding...")
                    WindUI:Notify({
                        Title = "Operation has started...",
                        Icon = "rbxassetid://107765095938421",
                        Content = "Please wait...",
                        Duration = 5
                     })
                    task.wait(5)
                    local args = {
                        [1] = {
                            [1] = "42069000000",
                            [2] = "121111111111111111111",
                            [3] = "1111111111111121111111111111111111111110",
                            [4] = "5",
                            [5] = "1111111111111111111111111111111111111111111111111111111111111111",
                            [6] = "420699999",
                            [7] = "1000",
                            [8] = "0,",
                            [9] = "0,",
                            [10] = 3
                        } 
                    }

                    game.ReplicatedStorage.Remotes:WaitForChild("save"):FireServer(unpack(args))

                    local Popup = WindUI:Popup({
                        Title = "Operation success!",
                        Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
                        Content = "You need to rejoin for apply changes. Rejoin???",
                        Buttons = {
                        {
                             Title = "Yes",
                             Icon = "check", -- optional
                             Variant = "Primary", -- "Primary", "Secondary", "Tertiary". optional
                             Callback = function()
                                print("Proceeding...")
                                local TeleportService = game:GetService("TeleportService")
	                            local placeId = 1111083356
	                            local player = game.Players.LocalPlayer

	                            TeleportService:Teleport(placeId, player)
                            end
                        },
                        {
                            Title = "No",
                            Icon = "x", -- optional
                            Variant = "Secondary", -- optional
                            Callback = function()
                               print("Cancelled")
                            end
                        }
                       }
                    })
                 end
                },
                {
                Title = "No",
                 Icon = "x", -- optional
                 Variant = "Secondary", -- "Primary", "Secondary", "Tertiary". optional
                 Callback = function()
                    print("Canceled")
                 end
                }
            }
        })
    end,
})

local Button = Saves:Button({
    Title = "Reset Save File",
    Icon = "save",
    Callback = function()
        local Popup = WindUI:Popup({
            Title = "WARNING: You may lose all your progress. Continue???",
            Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
            Buttons = {
                {
                 Title = "Yes",
                 Icon = "check", -- optional
                 Variant = "Primary", -- "Primary", "Secondary", "Tertiary". optional
                 Callback = function()
                    print("Proceeding...")
                    WindUI:Notify({
                        Title = "Operation has started...",
                        Icon = "rbxassetid://107765095938421",
                        Content = "Please wait...",
                        Duration = 5
                     })
                    task.wait(5)
                    local args = {
                        [1] = {
                            [1] = "0",
                            [2] = "0",
                            [3] = "0",
                            [4] = "0",
                            [5] = "0",
                            [6] = "0",
                            [7] = "0",
                            [8] = "0,",
                            [9] = "0,",
                            [10] = 0
                        } 
                    }

                    game.ReplicatedStorage.Remotes:WaitForChild("save"):FireServer(unpack(args))

                    local Popup = WindUI:Popup({
                        Title = "Operation success!",
                        Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
                        Content = "You need to rejoin for apply changes. Rejoin???",
                        Buttons = {
                        {
                             Title = "Yes",
                             Icon = "check", -- optional
                             Variant = "Primary", -- "Primary", "Secondary", "Tertiary". optional
                             Callback = function()
                                print("Proceeding...")
                                local TeleportService = game:GetService("TeleportService")
	                            local placeId = 1111083356
	                            local player = game.Players.LocalPlayer

	                            TeleportService:Teleport(placeId, player)
                            end
                        },
                        {
                            Title = "No",
                            Icon = "x", -- optional
                            Variant = "Secondary", -- optional
                            Callback = function()
                               print("Cancelled")
                            end
                        }
                       }
                    })
                 end
                },
                {
                Title = "No",
                 Icon = "x", -- optional
                 Variant = "Secondary", -- "Primary", "Secondary", "Tertiary". optional
                 Callback = function()
                    print("Canceled")
                 end
                }
            }
        })
    end,
})


Saves:Section({
    Title = "Progress"
})

local Button = Saves:Button({
    Title = "Collect IceCream On Level",
    Callback = function()
        for i,v in ipairs(workspace:GetDescendants()) do
            if v:IsA("MeshPart") and v.Name == "notcream" then
                local TW = game:GetService("TweenService")
                TW:Create(workspace.char, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    ["CFrame"] = v.CFrame
                }):Play()
            end
        end
    end
})

local Button = Saves:Button({
    Title = "Collect Candy On Level",
    Callback = function()
        for i,v in ipairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name == "candy" or v:IsA("MeshPart") and v.name == "hcandy" then
                workspace.char.CFrame = v.CFrame
            end
        end
    end
})

local Button = Saves:Button({
    Title = "Collect Egg On Level",
    Callback = function()
        for i,v in ipairs(workspace:GetDescendants()) do
            if v:IsA("MeshPart") and v.Name == "egg" then
                workspace.char.CFrame = v.CFrame
            end
        end
    end
})

Maps:Section({
    Title = "Hub Maps"
})

local Button = Maps:Button({
    Title = "Turtle Tops",
    Callback = function()
        room("room1")
    end
})
local Button = Maps:Button({
    Title = "Knoddy's Resort",
    Callback = function()
        room("room2")
    end
})
local Button = Maps:Button({
    Title = "The Hecklands",
    Callback = function()
        room("room3")
    end
})
local Button = Maps:Button({
    Title = "Candy Aquarium",
    Callback = function()
        room("room4")
    end
})
local Button = Maps:Button({
    Title = "New Neocity",
    Callback = function()
        room("room6")
    end
})
local Button = Maps:Button({
    Title = "Tinyhuge Bedroom",
    Callback = function()
        room("room7")
    end
})

local Button = Maps:Button({
    Title = "Planet Kebabulon",
    Callback = function()
        telemap("kebab")
    end
})

Maps:Section({
    Title = "Street Maps"
})

local Button = Maps:Button({
    Title = "MAKE",
    Callback = function()
        telemap("make")
    end
})
local Button = Maps:Button({
    Title = "MODS",
    Callback = function()
        telemap("mods")
    end
})
local Button = Maps:Button({
    Title = "TEST MAP",
    Callback = function()
        telemap("testmap")
    end
})
local Button = Maps:Button({
    Title = "Tutorial",
    Callback = function()
        telemap("tutorial")
    end
})

Maps:Section({
    Title = "Secrets Maps"
})

local Button = Maps:Button({
    Title = "Slide",
    Callback = function()
        telemap("slide")
    end
})

Maps:Section({
    Title = "Bonus Maps"
})

local Button = Maps:Button({
    Title = "Snozone Cave",
    Callback = function()
        telemap("snozone")
    end
})
local Button = Maps:Button({
    Title = "Buzz Factory",
    Callback = function()
        telemap("buzz")
    end
})

Maps:Section({
    Title = "Custom Maps"
})

local Button = Maps:Button({
    Title = "Bob-omb Battlefield",
    Callback = function()
        game:GetObjects("rbxassetid://8255610770")[1].Parent = game.ReplicatedStorage.Assets.maps
        SpawnPos = Vector3.new(0, 0, 0)

        local custportal = game.ReplicatedStorage.Assets.TeleMap:Clone()
        custportal.Parent = workspace
        print(portalvalue)
        custportal.to.Value = "custom"
        custportal.where.Value = SpawnPos
        local attach = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Attachment
        local mesh = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Mesh
        attach:Clone().Parent = custportal
        mesh:Clone().Parent = custportal
        custportal.Color = Color3.fromRGB(80, 48, 127)
        custportal.Transparency = 0
        custportal.CFrame = workspace.char.CFrame+Vector3.new(5, 0, 0)
    end
})

local Button = Maps:Button({
    Title = "Custom Hub",
    Callback = function()
        game:GetObjects("rbxassetid://133270707176687")[1].Parent = game.ReplicatedStorage.Assets.maps
        SpawnPos = Vector3.new(-34.336, 96.371, -72.412)

        local custportal = game.ReplicatedStorage.Assets.TeleMap:Clone()
        custportal.Parent = workspace
        print(portalvalue)
        custportal.to.Value = "customhub"
        custportal.where.Value = SpawnPos
        local attach = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Attachment
        local mesh = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Mesh
        attach:Clone().Parent = custportal
        mesh:Clone().Parent = custportal
        custportal.Color = Color3.fromRGB(80, 48, 127)
        custportal.Transparency = 0
        custportal.CFrame = workspace.char.CFrame+Vector3.new(5, 0, 0)
    end
})

Maps:Section({
    Title = "Make Maps"
})

local map_value = nil
local map_position = Vector3.new(0, -8, 8)

local Input = Maps:Input({
    Title = "Map Model ID",
    Desc = "rbxassetid://yourid",
    Callback = function(text)
        map_value = text
    end
})
local Input = Maps:Input({
    Title = "Spawn Position",
    Callback = function(text)
        map_position = Vector3.new(text)
    end
})

local Button = Maps:Button({
    Title = "Spawn Map",
    Callback = function()
        local mapsq = game:GetObjects(map_value)[1]
        mapsq.Parent = game.ReplicatedStorage.Assets.maps
        SpawnPos = map_position

        local custportal = game.ReplicatedStorage.Assets.TeleMap:Clone()
        custportal.Parent = workspace
        print(portalvalue)
        custportal.to.Value = mapsq.Name
        custportal.where.Value = SpawnPos
        local attach = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Attachment
        local mesh = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Mesh
        attach:Clone().Parent = custportal
        mesh:Clone().Parent = custportal
        custportal.Color = Color3.fromRGB(80, 48, 127)
        custportal.Transparency = 0
        custportal.CFrame = workspace.char.CFrame+Vector3.new(5, 0, 0)
    end
})

-- //SPAWNER\\


-- //OBJECT\\

local block_size = Vector3.new(5, 5, 5)

Obj_Spawner:Section({
    Title = "Custom Block"
})

local Input = Obj_Spawner:Input({
    Title = "Block Size",
    Callback = function(text)
        block_size = Vector3.new(text, text, text)
    end
})

local Button = Obj_Spawner:Button({
    Title = "Spawn Block",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.MAKE.place.P2:Clone()
        it.Parent = workspace
        it.Size = block_size
        it.Name = "block"
        it.CFrame = workspace.char.CFrame+Vector3.new(0, 5, 0)
        it.Anchored = true
        it.CanCollide = true
    end
})

Obj_Spawner:Section({
    Title = "Objects"
})

local Button = Obj_Spawner:Button({
    Title = "Plate",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.MAKE.place.P2:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Obj_Spawner:Button({
    Title = "Platform",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.turtle.moving.platform:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.Anchored = true
        it.CanCollide = triu
    end
})
local Button = Obj_Spawner:Button({
    Title = "Flying Island",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hecklands.splatform:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame+Vector3.new(0,15,0)
        it.Anchored = true
        it.CanCollide = true
    end
})
local Button = Obj_Spawner:Button({
    Title = "House",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.turtle.house:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame+Vector3.new(0, 2, 0)
        it.Anchored = true
        it.CanCollide = true
    end
})
local Button = Obj_Spawner:Button({
    Title = "Lava",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.obby2.lava:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Obj_Spawner:Button({
    Title = "Tree",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.turtle.trees.tree:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame+Vector3.new(0, 4, 0)
        it.Anchored = true
        it.CanCollide = true
    end
})
local Button = Obj_Spawner:Button({
    Title = "Rock",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.turtle.rock:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame+Vector3.new(5, 0.5, 0)
        it.Anchored = true
        it.CanCollide = true
    end
})
local Button = Obj_Spawner:Button({
    Title = "Egg",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.egg:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.Anchored = false
        it.CanCollide = true
    end
})

Obj_Spawner:Section({
    Title = "Custom Portals"
})

Obj_Spawner:Paragraph({
    Title = "Tip",
    Desc = "First, enter the name of the map in the map field, then create the portal."
})
Obj_Spawner:Paragraph({
    Title = "Fact",
    Desc = "I'm too lazy to write out each map name for you, use DEX Explorer for this, go to this path: game.ReplicatedStorage.Assets.maps and view map names",
})

local portalvalue = nil

local Input = Obj_Spawner:Input({
    Title = "Portal Map",
    Callback = function(text)
        portalvalue = text
    end
})
 
local Button = Obj_Spawner:Button({
    Title = "Portal Spawn",
    Callback = function(value)
        local custportal = game.ReplicatedStorage.Assets.TeleMap:Clone()
        custportal.Parent = workspace
        print(portalvalue)
        custportal.to.Value = portalvalue
        local attach = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Attachment
        local mesh = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Mesh
        attach:Clone().Parent = custportal
        mesh:Clone().Parent = custportal
        custportal.Color = Color3.fromRGB(80, 48, 127)
        custportal.Transparency = 0
        custportal.CFrame = workspace.char.CFrame+Vector3.new(5, 0, 0)
    end
})


-- //ITEMS\\

Item_Spawner:Section({
    Title = "Items",
})

local Button = Item_Spawner:Button({
    Title = "Snowball 1",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hub.picks.snowman1:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Item_Spawner:Button({
    Title = "Snowball 2",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hub.picks.snowman2:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Item_Spawner:Button({
    Title = "Flamethrower",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hub.flamethrower:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Item_Spawner:Button({
    Title = "Skateboard",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hub.skateboard:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Item_Spawner:Button({
    Title = "Jetpack",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.hub.jetpack:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
    end
})
local Button = Item_Spawner:Button({
    Title = "Battery",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.battery:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.Anchored = false
        it.CanCollide = true
    end
})

local Button = Item_Spawner:Button({
    Title = "IceCream",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.notcream:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame+Vector3.new(5, 0, 0)
    end
})
local Button = Item_Spawner:Button({
    Title = "Old IceCream",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.testmap.picks.MeshPart:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Cube",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.testmap.picks.Part:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Jar",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.turtle.picks.bottle:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Pot",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.knoddy2.picks.pot:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Plant",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.knoddy2.picks.planty:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Brento",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.candy.picks.brento:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Crayon",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.tiny.picks.crayon:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Dice",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.tiny.picks.dice:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})
local Button = Item_Spawner:Button({
    Title = "Wire",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.maps.tiny.picks.plug:Clone()
        it.Parent = workspace
        it.CFrame = workspace.char.CFrame
        it.CanCollide = true
        it.Anchored = false
    end
})

local Button = Mob_Spawner:Button({
    Title = "Guard",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.guard:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,3,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Manwog",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.manwog:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,1,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Fish",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.fish:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,3,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Snoder",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.snoder:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,5,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Ufo",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.ufo:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,5,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Crab",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.crab:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,4,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Bee",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.bee:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,3,0))
    end
})
local Button = Mob_Spawner:Button({
    Title = "Boss Bee",
    Callback = function()
        local it = game.ReplicatedStorage.Assets.enemies.bossbee:Clone()
        it.Parent = workspace
        it:PivotTo(workspace.char.CFrame+Vector3.new(5,3,0))
    end
})

local ss = game.SoundService

Preferences:Section({
    Title = "Sound"
})

local Slider = Preferences:Slider({
    Title = "Music",
    Value = {
        Min = 0, -- minimum value
        Max = 1, -- maximum value
        Default = 1 -- initial value
    },
    Step = 0.1,
    Callback = function(value)
        ss.Music.Volume = value
    end
})
local Slider = Preferences:Slider({
    Title = "Player Sounds",
    Value = {
        Min = 0, -- minimum value
        Max = 1, -- maximum value
        Default = 1 -- initial value
    },
    Step = 0.1,
    Callback = function(value)
        ss.Sounds.Volume = value
    end
})



local Slider = Preferences:Slider({
    Title = "Sounds",
    Value = {
        Min = 0, -- minimum value
        Max = 1, -- maximum value
        Default = 1 -- initial value
    },
    Step = 0.1,
    Callback = function(value)
        ss.Sounds.Volume = value
    end
})

Preferences:Section({
    Title = "Hub"
})

local Button = Preferences:Button({
    Title = "Unlock 1 Barrier in Hub",
    Callback = function()
        local tw = game:GetService("TweenService")

        local unlock1 = workspace.hub.unlock1

        tw:Create(workspace.char, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            ["CFrame"] = unlock1.CFrame
        }):Play()
        task.wait(0.3)
        unlock1.pcl:Emit(2)
        game.Players.LocalPlayer.PlayerScripts.CharacterScript.unlockdoor:Play()
        unlock1:Destroy()
    end
})

local Button = Preferences:Button({
    Title = "Unlock 2 Barrier in Hub",
    Callback = function()
        local tw = game:GetService("TweenService")

        local unlock2 = workspace.hub.unlock2

        tw:Create(workspace.char, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        ["CFrame"] = unlock2.CFrame
        }):Play()
        task.wait(0.3)
        unlock2.pcl:Emit(2)
        game.Players.LocalPlayer.PlayerScripts.CharacterScript.unlockdoor:Play()
        unlock2:Destroy()
    end
})

local Button = Preferences:Button({
    Title = "Unlock 3 Barrier in Hub",
    Callback = function()
        local tw = game:GetService("TweenService")

        local unlock3 = workspace.hub.unlock3

        tw:Create(workspace.char, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        ["CFrame"] = unlock3.CFrame
        }):Play()
        task.wait(0.3)
        unlock3.pcl:Emit(2)
        game.Players.LocalPlayer.PlayerScripts.CharacterScript.unlockdoor:Play()
        unlock3:Destroy()
    end
})

local Button = Preferences:Button({
    Title = "Unlock 4 Barrier in Hub",
    Callback = function()
        local tw = game:GetService("TweenService")

        local unlock4 = workspace.hub.unlock4

        tw:Create(workspace.char, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        ["CFrame"] = unlock4.CFrame
        }):Play()
        task.wait(0.3)
        unlock4.pcl:Emit(2)
        game.Players.LocalPlayer.PlayerScripts.CharacterScript.unlockdoor:Play()
        unlock4:Destroy()
    end
})

local Button = Preferences:Button({
    Title = "Unlock 5 Barrier in Hub",
    Callback = function()
        local tw = game:GetService("TweenService")

        local unlock5 = workspace.hub.unlock5

        unlock5.pcl:Emit(2)
        game.Players.LocalPlayer.PlayerScripts.CharacterScript.unlockdoor:Play()
        unlock5:Destroy()
    end
})

Preferences:Section({
    Title = "Other"
})

local Toggle = Preferences:Toggle({
    Title = "No Sunbits",
    Value = false,
    Callback = function(state)
        if state == false then
            local sunbits = game.ReplicatedStorage.Assets.push.sunbit
            sunbits.Anchored = false
            sunbits.Transparency = 0
        end
        if state == true then
            local sunbits = game.ReplicatedStorage.Assets.push.sunbit
            sunbits.Anchored = true
            sunbits.Transparency = 0.5
        end
    end
})

Preferences:Section({
    Title = "Character"
})

local Toggle = Preferences:Toggle({
    Title = "Character Debug Mode",
    Value = false,
    Callback = function(state)
        if state == true then
            print("deb")
            local debug = Instance.new("ConeHandleAdornment")
            debug.Adornee = workspace.char
            debug.Parent = workspace.char

            workspace.char.Shape = "Block"
            workspace.char.Transparency = 0.5
            workspace.char.Center.Visible = true
        end
        if state == false then
            workspace.char.ConeHandleAdornment:Destroy()

            workspace.char.Shape = "Ball"
            workspace.char.Transparency = 1
            workspace.char.Center.Visible = false
        end
    end
})

local Input = Preferences:Input({
    Title = "Custom Text Under Head",
    Callback = function(text)
            workspace.vis.head.BillboardGui.Enabled = true
            workspace.vis.head.BillboardGui.AlwaysOnTop = true
            workspace.vis.head.BillboardGui.user.Visible = false
            workspace.vis.head.BillboardGui.display.Text = text

    end
})
local Button = Preferences:Button({
    Title = "Disable Custom Text Under Head",
    Callback = function()
            workspace.vis.head.BillboardGui.Enabled = false
    end
})

Preferences:Section({
    Title = "Game"
})

local Button = Preferences:Button({
    Title = "Rejoin ROBOT64",
    Callback = function()
                    local Popup = WindUI:Popup({
                        Title = "Obertone",
                        Icon = "rbxassetid://107765095938421", -- lucide icon or "rbxassetid://". optional
                        Content = "You really want rejoin???",
                        Buttons = {
                        {
                             Title = "Yes",
                             Icon = "check", -- optional
                             Variant = "Primary", -- "Primary", "Secondary", "Tertiary". optional
                             Callback = function()
                                print("Proceeding...")
                                local TeleportService = game:GetService("TeleportService")
	                            local placeId = 1111083356
	                            local player = game.Players.LocalPlayer

	                            TeleportService:Teleport(placeId, player)
                            end
                        },
                        {
                            Title = "No",
                            Icon = "x", -- optional
                            Variant = "Secondary", -- optional
                            Callback = function()
                               print("Cancelled")
                            end
                        }
                       }
                    })
    end
})

local Button = Manip:Button({
    Title = "Start BFMA [BIG FORCE MIDDLE ABUSING]",
    Callback = function()
        workspace.char.VectorForce.RelativeTo = "Attachment0"
        WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] Operation started!",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
        WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
        workspace.char.VectorForce.Force = Vector3.new(15555,0,0)
        task.wait(0.)
        workspace.char.VectorForce.Force = Vector3.new(0,15555,0)
                workspace.char.VectorForce.Force = Vector3.new(15555,0,0)
        task.wait(0.)
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
        workspace.char.VectorForce.Force = Vector3.new(0,15555,0)
                workspace.char.VectorForce.Force = Vector3.new(15555,0,0)
        task.wait(0.)
        workspace.char.VectorForce.Force = Vector3.new(0,15555,0)
                workspace.char.VectorForce.Force = Vector3.new(15555,0,0)
        task.wait(0.)
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
                WindUI:Notify({
            Title = "Obertone",
            Content = "[✅] 🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙🍙",
            Icon = "rbxassetid://107765095938421",
            Duration = 3,
        })  
        workspace.char.VectorForce.Force = Vector3.new(0,15555,0)
    end
})

local Button = Manip:Button({
    Title = "Disable BFMA Effect",
    Callback = function()
      workspace.char.VectorForce.RelativeTo = "World"
    end
})
local Toggle = Manip:Toggle({
    Title = "Touch Part Abuse",
    Value = false,
    Callback = function(state)
        if state == true then
            local touchpart = workspace.char.Touch
            touchpart.Transparency = 0.3
            touchpart.Size = Vector3.new(5,5,5)
            touchpart.CanCollide = true
        end
        if state == false then
            local touchpart = workspace.char.Touch
            touchpart.Transparency = 1
            touchpart.Size = Vector3.new(0.001,0.001,0.001)
            touchpart.CanCollide = false
        end
    end
})

local checkpointState = 1
local checkpointCreated = nil
local checkpointNumber = nil
local checkpointDeleteNumber = nil

local checkpointColor = Color3.fromRGB(255, 255, 0)

local checkpointNotifications = false

Check:Paragraph({
    Title = "Checkpoints",
    Desc = "Checkpoint Number for first spawned checkpoint is 1, every new spawned checkpoint: +1 number."
})

local Button = Check:Button({
    Title = "Create Checkpoint",
    Callback = function()
    
        if checkpointNotifications == true then
            WindUI:Notify({
                Title = "Checkpoint",
                Icon = "rbxassetid://107765095938421",
                Content = "Created checkpoint under the number "..checkpointState,
                Duration = 3
            })
        end
        local checkpoint = Instance.new("Part")
        checkpoint.Parent = workspace
        checkpoint.Size = Vector3.new(5, 5, 5)
        checkpoint.Color = checkpointColor
        checkpoint.Name = "Checkpoint".. checkpointState
        checkpoint.CanCollide = false
        checkpoint.Anchored = true
        local attach = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Attachment
        local mesh = game.ReplicatedStorage.Assets.maps.slide.TeleMap.Mesh
        attach:Clone().Parent = checkpoint
        mesh:Clone().Parent = checkpoint
        checkpoint.CFrame = workspace.char.CFrame+Vector3.new(0, 0.5, 0)

        checkpointState += 1
    end
})

local Input = Check:Input({
    Title = "Checkpoint Number",
    Callback = function(text)
        checkpointNumber = text
    end
})

local Button = Check:Button({
    Title = "Teleport to Checkpoint",
    Callback = function()
        print("Checkpoint".. checkpointNumber)
        workspace.char.CFrame = workspace["Checkpoint".. checkpointNumber].CFrame
        if checkpointNotifications == true then
            WindUI:Notify({
                Title = "Checkpoint",
                Icon = "rbxassetid://107765095938421",
                Content = "Teleported to checkpoint under the number "..checkpointNumber,
                Duration = 3
            })
        end
    end
})

Check:Section({
    Title = "Delete Checkpoints"
})

local Input = Check:Input({
    Title = "Checkpoint Number",
    Callback = function(text)
        checkpointDeleteNumber = text
    end
})

local Button = Check:Button({
    Title = "Delete Checkpoint",
    Callback = function()
       workspace["Checkpoint".. checkpointDeleteNumber]:Destroy()
        if checkpointNotifications == true then
            WindUI:Notify({
                Title = "Checkpoint",
                Icon = "rbxassetid://107765095938421",
                Content = "Deleted checkpoint under the number "..checkpointDeleteNumber,
                Duration = 3
            })
        end
    end
})

Check:Section({
    Title = "Checkpoint Configuration"
})

local Button = Check:Button({
    Title = "Reset checkpointState",
    Desc = "Explanation: if you delete 5 checkpoint and you create new, his number will be 6, if you click this button, checkpointState reset, and new checkpoint will be not 6, but 1.",
    Callback = function()
       checkpointState = 1
       if checkpointNotifications == true then
            WindUI:Notify({
                Title = "Checkpoint",
                Icon = "rbxassetid://107765095938421",
                Content = "Reseted checkpointState",
                Duration = 3
            })
        end
    end
})


local Colorpicker = Check:Colorpicker({
    Title = "Checkpoint Color",
    Default = Color3.fromRGB(255, 255, 0), -- default color. optional
    Locked = false, -- disable colorpicker. optional
    Flag = "custom_color", -- for config saving. optional
    Callback = function(color)
        checkpointColor = color
        if checkpointNotifications == true then
            WindUI:Notify({
                Title = "Checkpoint",
                Icon = "rbxassetid://107765095938421",
                Content = "Changed checkpoint color to "..checkpointColor,
                Duration = 3
            })
        end
    end
})
local Toggle = Check:Toggle({
    Title = "Enable Checkpoints Configuration",
    Value = false,
    Callback = function(state)
        checkpointNotifications = state  
    end
})

Outfits:Section({
    Title = "Scripts Outfits",
})

local Button = Outfits:Button({
    Title = "Imposter Vis",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/rekitrelt/R64-scripts/refs/heads/main/Custom%20Avatars/imposter.lua"))()
    end
})
local Button = Outfits:Button({
    Title = "Knoddy Vis",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/rekitrelt/R64-scripts/refs/heads/main/Custom%20Avatars/knoddy.lua"))()
    end
})
local Button = Outfits:Button({
    Title = "Roblox Skin Vis ",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/rekitrelt/R64-scripts/refs/heads/main/Custom%20Avatars/roblox.lua"))()
    end
})
local Button = Outfits:Button({
    Title = "Wario",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/rekitrelt/R64-scripts/refs/heads/main/Custom%20Avatars/wario.lua"))()
    end
})

Outfits:Section({
    Title = "Game Files Outfits"
})
Outfits:Paragraph({
    Title = "WARNING!",
    Desc = "To use this Outfits you need quit to title. +This is very bugy theme, whatever, after applying outfit you need TO REJOIN game. to use another outfit from this category"
})

local Button = Outfits:Button({
    Title = "High Quality",
    Callback = function()
        outfit("High Quality")
    end
})
local Button = Outfits:Button({
    Title = "Ice Cream",
    Callback = function()
        outfit("Icecream")
    end
})
local Button = Outfits:Button({
    Title = "Photo Copy",
    Callback = function()
        outfit("Photocopy")
    end
})
local Button = Outfits:Button({
    Title = "Render96",
    Callback = function()
        outfit("Render96")
    end
})
local Button = Outfits:Button({
    Title = "Retro",
    Callback = function()
        outfit("Retro")
    end
})

local RunService = game:GetService("RunService")
local lastUpdate = tick()
local frameCount = 0
 
RunService.RenderStepped:Connect(function()
    
    game.CoreGui.Cursor.UI.Position = game.Players.LocalPlayer.PlayerGui.Cursor.UI.Position
    
    frameCount = frameCount + 1
    local now = tick()
    
    if now - lastUpdate >= 1 then
        local fps = math.floor(frameCount / (now - lastUpdate))
        FPSTag:SetTitle("FPS: " .. fps)
        
        if fps >= 50 then
            FPSTag:SetColor(Color3.fromRGB(0, 255, 0)) -- Green
        elseif fps >= 30 then
            FPSTag:SetColor(Color3.fromRGB(255, 200, 0)) -- Yellow
        else
            FPSTag:SetColor(Color3.fromRGB(255, 0, 0)) -- Red
        end
        
        
        frameCount = 0
        lastUpdate = now
    end
end)

print([[

                                                                                                                        
        _____          _____        ______        _____   _________________       _____  _____   ______        ______   
   ____|\    \    ___|\     \   ___|\     \   ___|\    \ /                 \ ____|\    \|\    \ |\     \   ___|\     \  
  /     /\    \  |    |\     \ |     \     \ |    |\    \\______     ______//     /\    \\\    \| \     \ |     \     \ 
 /     /  \    \ |    | |     ||     ,_____/||    | |    |  \( /    /  )/  /     /  \    \\|    \  \     ||     ,_____/|
|     |    |    ||    | /_ _ / |     \--'\_|/|    |/____/    ' |   |   '  |     |    |    ||     \  |    ||     \--'\_|/
|     |    |    ||    |\    \  |     /___/|  |    |\    \      |   |      |     |    |    ||      \ |    ||     /___/|  
|\     \  /    /||    | |    | |     \____|\ |    | |    |    /   //      |\     \  /    /||    |\ \|    ||     \____|\ 
| \_____\/____/ ||____|/____/| |____ '     /||____| |____|   /___//       | \_____\/____/ ||____||\_____/||____ '     /|
 \ |    ||    | /|    /     || |    /_____/ ||    | |    |  |`   |         \ |    ||    | /|    |/ \|   |||    /_____/ |
  \|____||____|/ |____|_____|/ |____|     | /|____| |____|  |____|          \|____||____|/ |____|   |___|/|____|     | /
     \(    )/      \(    )/      \( |_____|/   \(     )/      \(               \(    )/      \(       )/    \( |_____|/ 
      '    '        '    '        '    )/       '     '        '                '    '        '       '      '    )/    
                                       '                                                                          '                                                                                                                                                           

]] .. "VERSION - " .. version .. [[
   LOADED SUCCESSFULLY
]])
