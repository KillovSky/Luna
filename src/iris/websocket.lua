-- Cliente WebSocket mínimo (RFC 6455) sobre LuaSocket/LuaSec.
local socket = require("socket")
local mime = require("mime")

local WebSocket = {}
WebSocket.__index = WebSocket

local function random_bytes(count)
    local bytes = {}
    for i = 1, count do bytes[i] = string.char(math.random(0, 255)) end
    return table.concat(bytes)
end

local function read(conn, size)
    if size == 0 then return "" end
    local data, err = conn:receive(size)
    if not data then error("conexão interrompida: " .. tostring(err), 0) end
    return data
end

local function write(self, opcode, data)
    local size, header = #data, string.char(0x80 | opcode)
    if size < 126 then
        header = header .. string.char(0x80 | size)
    elseif size < 65536 then
        header = header .. string.pack(">BI2", 0xFE, size)
    else
        header = header .. string.pack(">BI8", 0xFF, size)
    end
    local mask = random_bytes(4)
    local masked = {}
    for i = 1, size do
        masked[i] = string.char(data:byte(i) ~ mask:byte((i - 1) % 4 + 1))
    end
    assert(self.conn:send(header .. mask .. table.concat(masked)))
end

-- options: host, port, path, secure, verify, headers
function WebSocket.connect(options)
    local conn = assert(socket.tcp())
    conn:settimeout(90) -- a Iris envia ping a cada 25 s
    assert(conn:connect(options.host, options.port))
    if options.secure then
        local ssl = require("ssl")
        -- LuaSec valida a cadeia do certificado, mas não o nome do host.
        conn = assert(ssl.wrap(conn, {
            mode = "client", protocol = "any", capath = "/etc/ssl/certs",
            verify = options.verify and "peer" or "none",
        }))
        conn:sni(options.host)
        conn:settimeout(90)
        assert(conn:dohandshake())
    end
    local lines = {
        "GET " .. options.path .. " HTTP/1.1", "Host: " .. options.host .. ":" .. options.port,
        "Upgrade: websocket", "Connection: Upgrade",
        "Sec-WebSocket-Key: " .. mime.b64(random_bytes(16)), "Sec-WebSocket-Version: 13",
    }
    for name, value in pairs(options.headers) do lines[#lines + 1] = name .. ": " .. value end
    assert(conn:send(table.concat(lines, "\r\n") .. "\r\n\r\n"))
    local status = assert(conn:receive("*l"))
    if not status:find(" 101 ") then error("handshake recusado: " .. status, 0) end
    repeat local line = assert(conn:receive("*l")) until line == ""
    return setmetatable({ conn = conn }, WebSocket)
end

function WebSocket:send(text) write(self, 0x1, text) end

function WebSocket:receive()
    local parts = {}
    while true do
        local first, second = read(self.conn, 2):byte(1, 2)
        local size = second & 0x7F
        if size == 126 then
            size = string.unpack(">I2", read(self.conn, 2))
        elseif size == 127 then
            size = string.unpack(">I8", read(self.conn, 8))
        end
        local payload, opcode = read(self.conn, size), first & 0x0F
        if opcode == 0x8 then
            error("conexão encerrada pelo servidor", 0)
        elseif opcode == 0x9 then
            write(self, 0xA, payload)
        elseif opcode <= 0x1 then
            parts[#parts + 1] = payload
            if first & 0x80 ~= 0 then return table.concat(parts) end
        end
    end
end

function WebSocket:close() self.conn:close() end

return WebSocket
