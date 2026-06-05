local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Window = WindUI:CreateWindow({
    Title = "Slow Hub",
    Author = "Slow Hub Team",
    Folder = "SlowHub",
    Size = UDim2.fromOffset(560, 360),
    Transparent = true,
    Theme = "Dark"
})

local MainTab = Window:Tab({
    Title = "Autofarm",
    Icon = "rbxassetid://10723415903"
})

_G.AutoPerfect = false
_G.AutoLift = false

MainTab:Toggle({
    Title = "Auto Perfect",
    Desc = "Automatically executes the minigame perfectly.",
    Value = false,
    Callback = function(state)
        _G.AutoPerfect = state
        if state then
            task.spawn(function()
                while _G.AutoPerfect do
                    local args = {
                        [1] = "start",
                        [2] = {
                            charge = 1,
                            lucky = true
                        },
                        n = 2,
                    }
                    game:GetService("ReplicatedStorage").Network.Remotes.Minigame:FireServer(unpack(args, 1, args.n or #args))
                    task.wait(0.1)
                end
            end)
        end
    end
})

MainTab:Toggle({
    Title = "Auto Lift",
    Desc = "Continuously lifts weights automatically.",
    Value = false,
    Callback = function(state)
        _G.AutoLift = state
        if state then
            task.spawn(function()
                while _G.AutoLift do
                    local args = {
                        [1] = "lift",
                        [2] = true,
                        n = 2,
                    }
                    game:GetService("ReplicatedStorage").Network.Remotes.Weight:FireServer(unpack(args, 1, args.n or #args))
                    task.wait(0.1)
                end
            end)
        end
    end
})

WindUI:Notify({
    Title = "Slow Hub",
    Content = "Script loaded successfully!",
    Duration = 4
})
