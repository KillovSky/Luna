local json = require("dkjson")
local commands = require("commands")

local OWNER = { owner_only = true }

-- !luaapi <ação> {json}
commands.register("luaapi", function(client, message)
    local action, raw = message.arg:match("^(%S*)%s*(.*)$")
    local params = {}
    if raw ~= "" then
        params = json.decode(raw)
        if type(params) ~= "table" then error("JSON inválido", 0) end
    end
    local result = client:api(action, params)
    local text = type(result) == "string" and (#result .. " bytes") or json.encode(result)
    client:reply(message, text:sub(1, 3500))
end, OWNER)

-- Executa o código em outro processo Lua.
commands.register("evallua", function(client, message)
    if client.config.permissions.eval ~= true then
        return client:reply(message, "Eval desativado (permissions.eval).")
    end
    local path = os.tmpname()
    local file = assert(io.open(path, "w"))
    file:write(message.arg)
    file:close()
    local process = assert(io.popen(('"%s" "%s" 2>&1'):format(arg[-1] or "lua", path)))
    local output = process:read("a")
    process:close()
    os.remove(path)
    client:reply(message, output ~= "" and output:sub(1, 3500) or "(sem saída)")
end, OWNER)
