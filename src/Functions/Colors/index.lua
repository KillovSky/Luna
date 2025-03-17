--[[
    ====================================================
    Script: Lua Colors
    Descrição: Este script permite exibir mensagens coloridas no terminal
               utilizando códigos ANSI. Ele oferece uma variedade de cores
               e estilos de texto para melhorar a legibilidade e o visual
               das mensagens no console.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Tabela de cores ANSI
local COLORS = {
    reset = {'\27[0m', '\27[0m'},
    bold = {'\27[1m', '\27[22m'},
    dim = {'\27[2m', '\27[22m'},
    italic = {'\27[3m', '\27[23m'},
    underline = {'\27[4m', '\27[24m'},
    inverse = {'\27[7m', '\27[27m'},
    hidden = {'\27[8m', '\27[28m'},
    strikethrough = {'\27[9m', '\27[29m'},
    black = {'\27[30m', '\27[39m'},
    red = {'\27[31m', '\27[39m'},
    green = {'\27[32m', '\27[39m'},
    yellow = {'\27[33m', '\27[39m'},
    blue = {'\27[34m', '\27[39m'},
    magenta = {'\27[35m', '\27[39m'},
    cyan = {'\27[36m', '\27[39m'},
    white = {'\27[37m', '\27[39m'},
    gray = {'\27[90m', '\27[39m'},
    grey = {'\27[90m', '\27[39m'},
    brightRed = {'\27[91m', '\27[39m'},
    brightGreen = {'\27[92m', '\27[39m'},
    brightYellow = {'\27[93m', '\27[39m'},
    brightBlue = {'\27[94m', '\27[39m'},
    brightMagenta = {'\27[95m', '\27[39m'},
    brightCyan = {'\27[96m', '\27[39m'},
    brightWhite = {'\27[97m', '\27[39m'},
    bgBlack = {'\27[40m', '\27[49m'},
    bgRed = {'\27[41m', '\27[49m'},
    bgGreen = {'\27[42m', '\27[49m'},
    bgYellow = {'\27[43m', '\27[49m'},
    bgBlue = {'\27[44m', '\27[49m'},
    bgMagenta = {'\27[45m', '\27[49m'},
    bgCyan = {'\27[46m', '\27[49m'},
    bgWhite = {'\27[47m', '\27[49m'},
    bgGray = {'\27[100m', '\27[49m'},
    bgGrey = {'\27[100m', '\27[49m'},
    bgBrightRed = {'\27[101m', '\27[49m'},
    bgBrightGreen = {'\27[102m', '\27[49m'},
    bgBrightYellow = {'\27[103m', '\27[49m'},
    bgBrightBlue = {'\27[104m', '\27[49m'},
    bgBrightMagenta = {'\27[105m', '\27[49m'},
    bgBrightCyan = {'\27[106m', '\27[49m'},
    bgBrightWhite = {'\27[107m', '\27[49m'},
    blackBG = {'\27[40m', '\27[49m'},
    redBG = {'\27[41m', '\27[49m'},
    greenBG = {'\27[42m', '\27[49m'},
    yellowBG = {'\27[43m', '\27[49m'},
    blueBG = {'\27[44m', '\27[49m'},
    magentaBG = {'\27[45m', '\27[49m'},
    cyanBG = {'\27[46m', '\27[49m'},
    whiteBG = {'\27[47m', '\27[49m'}
}

--- Imprime uma mensagem no console com a cor especificada.
--- @param text string|nil Mensagem a ser impressa. Se nil, exibe uma mensagem padrão.
--- @param color string Nome da cor a ser usada para a mensagem.
--- @return string Mensagem formatada com a cor.
local function colorprint(text, color)
    -- Mensagem padrão
    local default_message = string.format(
        "\27[31m[%s]\27[39m → \27[33mThe operation cannot be completed because no text has been sent.\27[39m",
        string.match(io.popen("cd"):read("*a"), "[^/\\]+$") -- Obtém o nome do diretório atual
    )

    -- Adquire a cor ou usa uma padrão
    local selected_color = COLORS[color] or COLORS['green']

    -- Se for uma string
    if type(text) == "string" then
        -- Define como o texto usado
        return string.format("%s%s%s", selected_color[1], text, selected_color[2])
    else
        -- Faz um aviso de erro
        io.stderr:write("A mensagem deve ser uma string. Mensagem recebida: " .. tostring(text) .. "\n")
        -- E define a mensagem padrão
        return default_message
    end
end

-- Retorna a função para uso externo
return {
    colorprint = colorprint
}