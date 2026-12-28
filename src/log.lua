local log = {}

local function write(level, message, ...)
    io.stderr:write(("%s %-5s %s\n"):format(os.date("%Y-%m-%d %H:%M:%S"), level, message:format(...)))
end

function log.info(message, ...) write("INFO", message, ...) end
function log.warn(message, ...) write("WARN", message, ...) end
function log.error(message, ...) write("ERROR", message, ...) end

return log
