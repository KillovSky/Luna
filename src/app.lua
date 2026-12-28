local config = require("iris.config")
local Client = require("iris.client")
local events = require("iris.events")
local message = require("iris.message")
local commands = require("commands")
local check_for_update = require("update")
local log = require("log")
require("commands.general")
require("commands.owner")

local app = {}

-- Sem threads, a checagem de versão aproveita o ping da Iris.
local function update_ticker(interval)
    local next_check = 0
    return function()
        if interval > 0 and os.time() >= next_check then
            next_check = os.time() + interval
            check_for_update()
        end
    end
end

function app.run()
    math.randomseed()
    local settings = config.load()
    local client = Client.new(settings)

    local ok, err = pcall(events.listen, client, {
        tick = update_ticker(settings.updates.intervalSeconds),
        message = function(payload)
            -- "\226\128\139" é o U+200B que marca as respostas dos parceiros.
            if payload.fromMe and (settings.commands.fromMe ~= true
                or (payload.body or ""):find("^\226\128\139")) then return end
            local handled, failure = pcall(commands.dispatch, client, message.parse(payload, settings.commands))
            if not handled then log.error("Erro ao processar a mensagem: %s", tostring(failure)) end
        end,
    })
    if not ok and not tostring(err):find("interrupted") then
        log.error("%s", tostring(err))
        os.exit(1)
    end
end

return app
