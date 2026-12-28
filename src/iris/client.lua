-- Cliente REST autenticado, guiado pelo catálogo settings/endpoints.json.
local json = require("dkjson")
local http = require("socket.http")
local ltn12 = require("ltn12")
local config = require("iris.config")

local Client = {}
Client.__index = Client

-- Prefixo dos erros que não devem gerar nova tentativa (a Iris bloqueia o IP).
Client.AUTH_ERROR = "AUTH: "

local function escape(value)
    return (tostring(value):gsub("[^%w%-_%.~]", function(c) return ("%%%02X"):format(c:byte()) end))
end

function Client.new(settings)
    return setmetatable({
        config = settings,
        actions = config.read_json("settings/endpoints.json"),
        session = nil,
    }, Client)
end

-- Requisição sem redirecionamento. Retorna o status e o corpo.
function Client:request(method, path, body, session)
    local url, chunks = self.config.iris.url .. path, {}
    local headers = { ["content-type"] = "application/json", ["content-length"] = tostring(#(body or "")) }
    if session then headers.authorization = "Bearer " .. session end
    local options = {
        url = url, method = method, headers = headers,
        source = body and ltn12.source.string(body), sink = ltn12.sink.table(chunks),
    }
    local transport = http
    if url:find("^https://") then
        transport = require("ssl.https")
        options.verify = self.config.iris.verifyTls and "peer" or "none"
        options.capath = "/etc/ssl/certs"
    else
        options.redirect = false
    end
    transport.TIMEOUT = 60
    local ok, status = transport.request(options)
    if not ok then error("falha de rede: " .. tostring(status), 0) end
    return status, table.concat(chunks)
end

function Client:login()
    local iris = self.config.iris
    if iris.password == "" then error(Client.AUTH_ERROR .. "defina IRIS_PASSWORD ou iris.password.", 0) end
    local credentials = json.encode({ username = iris.username, password = iris.password })
    local status, body = self:request("POST", "/login", credentials)
    if status == 401 then error(Client.AUTH_ERROR .. "login recusado pela Iris: " .. body, 0) end
    local data = json.decode(body)
    assert(data and data.sessionId, "resposta de login inválida: HTTP " .. tostring(status))
    self.session = data.sessionId
    return self.session
end

function Client:prepare(action, params)
    local spec = self.actions[action] or error("Ação desconhecida: " .. tostring(action), 0)
    -- dkjson decodifica null como nil.
    if spec.permission and self.config.permissions[spec.permission] ~= true then
        error(("'%s' exige permissions.%s no config.json"):format(action, spec.permission), 0)
    end
    local rest = {}
    for key, value in pairs(params or {}) do rest[key] = value end
    for _, key in ipairs(spec.required) do
        if rest[key] == nil then error(("'%s' exige: %s"):format(action, key), 0) end
    end
    local path = spec.path:gsub("{(%w+)}", function(key)
        local value = rest[key]
        rest[key] = nil
        return escape(value)
    end)
    if spec.method ~= "GET" and spec.method ~= "DELETE" then
        return spec.method, path, next(rest) and json.encode(rest) or "{}"
    end
    local query = {}
    for key, value in pairs(rest) do query[#query + 1] = escape(key) .. "=" .. escape(value) end
    if #query > 0 then path = path .. "?" .. table.concat(query, "&") end
    return spec.method, path
end

-- Executa uma ação (docs/PARAMETROS.md). Ex.: client:api("send", { chatId = id, text = "oi" })
function Client:api(action, params)
    local method, path, body = self:prepare(action, params)
    local status, response = self:request(method, path, body, self.session or self:login())
    if status == 401 then
        status, response = self:request(method, path, body, self:login())
    end
    if type(status) ~= "number" or status >= 300 then
        error(("%s: HTTP %s %s"):format(action, tostring(status), response:sub(1, 300)), 0)
    end
    if action == "media" then return response end
    return json.decode(response)
end

function Client:reply(message, text)
    return self:api("send", {
        chatId = message.chatId, text = "\226\128\139" .. text, quotedMsgKey = message.key,
        quotedBody = message.body, senderParticipant = message.senderId,
    })
end

return Client
