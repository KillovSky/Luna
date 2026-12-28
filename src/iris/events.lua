-- Eventos da Iris via Socket.IO (Engine.IO v4 sobre WebSocket).
local json = require("dkjson")
local socket = require("socket")
local WebSocket = require("iris.websocket")
local Client = require("iris.client")
local log = require("log")

local events = {}

local function connect(client)
    local session = client:login() -- a Iris pode ter reiniciado desde a última conexão
    local iris = client.config.iris
    local scheme, host, port = iris.url:match("^(https?)://([^/:]+):?(%d*)")
    local secure = scheme == "https"
    return WebSocket.connect({
        host = host, port = tonumber(port) or (secure and 443 or 80), secure = secure,
        verify = iris.verifyTls, path = "/socket.io/?EIO=4&transport=websocket",
        headers = { Cookie = "terminal_sid=" .. session },
    })
end

local function consume(connection, handlers)
    while true do
        local frame = connection:receive()
        local kind = frame:sub(1, 2)
        if frame:sub(1, 1) == "0" then
            connection:send("40")
        elseif frame == "2" then
            connection:send("3")
            if handlers.tick then handlers.tick() end
        elseif kind == "40" then
            log.info("Conectado à Iris.")
        elseif kind == "41" or kind == "44" then
            error("conexão encerrada pela Iris", 0)
        elseif kind == "42" then
            local event = json.decode(frame:sub(3))
            if event and event[1] == "error" then error("sessão recusada", 0) end
            if event and event[1] == "whatsapp:message" then handlers.message(event[2]) end
        end
    end
end

local function stream(client, handlers)
    local connection = connect(client)
    local ok, err = pcall(consume, connection, handlers)
    connection:close()
    if not ok then error(err, 0) end
end

-- handlers.message(payload) a cada mensagem; handlers.tick() a cada ping (~25 s).
-- Só retorna quando interrompido; levanta erro se o login for recusado.
function events.listen(client, handlers)
    local delay = 1
    local wrapped = {
        tick = handlers.tick,
        message = function(payload)
            delay = 1
            handlers.message(payload)
        end,
    }
    while true do
        local _, err = pcall(stream, client, wrapped)
        err = tostring(err)
        if err:find(Client.AUTH_ERROR, 1, true) then error(err:sub(#Client.AUTH_ERROR + 1), 0) end
        if err:find("interrupted") then return end
        log.warn("Sem conexão (%s). Nova tentativa em %ds.", err, delay)
        socket.sleep(delay)
        delay = math.min(delay * 2, 60)
    end
end

return events
