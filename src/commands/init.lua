-- Registro e despacho de comandos.
local commands = { registry = {} }

local TRIGGERS = { "lua test 123 +@", "luatest123+@" }

function commands.register(name, handler, options)
    commands.registry[name] = { handler = handler, owner_only = options and options.owner_only }
end

local function triggered(body)
    for _, trigger in ipairs(TRIGGERS) do
        if body:find(trigger, 1, true) then return true end
    end
    return false
end

function commands.dispatch(client, message)
    if triggered((message.body or ""):lower()) then
        return client:reply(message, "✔️ OK!")
    end
    if not message.isCmd then return end

    local command = commands.registry[message.command]
    if not command then
        if client.config.commands.unknownReply then client:reply(message, "Esse comando não existe ainda!") end
        return
    end
    if command.owner_only and not message.isOwner then return end

    local ok, err = pcall(command.handler, client, message)
    if not ok then client:reply(message, ("❌ " .. tostring(err)):sub(1, 500)) end
end

return commands
