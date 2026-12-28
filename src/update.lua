local json = require("dkjson")
local config = require("iris.config")
local log = require("log")

local REMOTE = "https://raw.githubusercontent.com/KillovSky/Luna/main/package.json"

local function fetch()
    local https = require("ssl.https")
    https.TIMEOUT = 10
    local body, status = https.request(REMOTE)
    assert(status == 200, "HTTP " .. tostring(status))
    return assert(json.decode(body))
end

local function check()
    local current, published = config.read_json("package.json"), fetch()
    for _, key in ipairs({ "version", "build_date", "build_name" }) do
        if current[key] ~= published[key] then
            log.info("Versão publicada: %s (%s) %s", published.version, published.build_name, published.homepage)
            return
        end
    end
end

return function()
    local ok, err = pcall(check)
    if not ok then log.warn("Não foi possível verificar a versão: %s", tostring(err)) end
end
