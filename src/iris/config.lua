local json = require("dkjson")

local config = {}

function config.read_json(path)
    local file = assert(io.open(path, "r"))
    local data, _, err = json.decode(file:read("a"))
    file:close()
    return assert(data, path .. ": " .. tostring(err))
end

-- settings/config.json com as variáveis IRIS_* aplicadas.
function config.load()
    local data = config.read_json("settings/config.json")
    for _, key in ipairs({ "url", "username", "password" }) do
        local value = os.getenv("IRIS_" .. key:upper())
        if value and value ~= "" then data.iris[key] = value end
    end
    data.iris.url = data.iris.url:gsub("/+$", "")
    return data
end

return config
