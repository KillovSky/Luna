local json = require("dkjson")
local commands = require("commands")

commands.register("luamenu", function(client, message)
    local names = {}
    for name in pairs(commands.registry) do names[#names + 1] = message.prefix .. name end
    table.sort(names)
    client:reply(message, "Comandos Luna:\n" .. table.concat(names, "\n"))
end)

commands.register("luaping", function(client, message)
    client:api("react", {
        chatId = message.chatId, msgId = message.id, emoji = "🏓",
        remoteJid = message.key.remoteJid, senderId = message.senderId,
    })
    client:reply(message, "Pong! (Lua)")
end)

commands.register("luainfo", function(client, message)
    client:reply(message, ("%s, %.0f KB de memória"):format(_VERSION, collectgarbage("count")))
end, { owner_only = true })

commands.register("luaenv", function(client, message)
    client:reply(message, json.encode(message, { indent = true }):sub(1, 3500))
end)

commands.register("luagrupo", function(client, message)
    if not message.isGroup then return client:reply(message, "Use em um grupo.") end
    local group = client:api("group", { chatId = message.chatId }).group
    client:reply(message, ("%s: %d membros, prefixo %s"):format(group.name, group.memberCount, group.prefix))
end)
