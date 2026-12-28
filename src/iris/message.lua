local message = {}

local function number(jid)
    return (tostring(jid or ""):match("^[^@:]*"))
end

local function split_command(body, prefixes)
    for _, prefix in ipairs(prefixes) do
        if prefix ~= "" and body:sub(1, #prefix) == prefix then
            local command, arg = body:sub(#prefix + 1):match("^%s*(%S*)%s*(.*)$")
            return prefix, command:lower(), arg
        end
    end
    return "", "", ""
end

-- Acrescenta isCmd, prefix, command, arg, args e isOwner ao evento da Iris.
function message.parse(payload, commands)
    local prefix, command, arg = split_command(payload.body or "", commands.prefixes)
    local args = {}
    for word in arg:gmatch("%S+") do args[#args + 1] = word end

    payload.prefix, payload.command, payload.arg, payload.args = prefix, command, arg, args
    payload.isCmd = command ~= ""
    payload.isOwner = false
    for _, owner in ipairs(commands.owners) do
        if number(owner) == number(payload.senderId) then payload.isOwner = true end
    end
    return payload
end

return message
