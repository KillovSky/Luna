--[[
    ====================================================
    Script: Lua Command Handler
    Descrição: Este script gerencia comandos em um ambiente Lua, 
               permitindo a execução de comandos específicos, 
               envio de informações do ambiente Lua e manipulação 
               de mensagens em um chat.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Importação de módulos necessários
local Indexer = require 'Indexer.index'
local kill = Indexer.system_load('kill')
local config = Indexer.load_settings()

-- Verifica se o módulo 'kill' foi carregado corretamente
if not kill then
    error("Erro: 'Indexer.system_load(\"kill\")' retornou nil!")
end

--- Verifica se um comando corresponde ao nome especificado.
--- @param command string O comando a ser verificado.
--- @param name string O nome do comando a ser comparado.
--- @param onlycmd boolean Se deve verificar apenas o comando exato.
--- @param isCmd boolean Se é um comando.
--- @return boolean Retorna `true` se o comando corresponder, caso contrário, `false`.
local function checkcase(command, name, onlycmd, isCmd)
    if onlycmd and isCmd and command == name then
        return true
    end

    if not onlycmd and command == name then
        return true
    end

    return false
end

--- Envia informações sobre o ambiente Lua para o chat especificado.
--- @param chatId string|number O ID do chat para enviar a mensagem.
--- @param reply boolean|nil Se deve responder à mensagem original.
--- @return table|nil Dados da mensagem enviada ou nil em caso de erro.
local function sendLuaEnvironmentInfo(chatId, reply)
    local luaVersion = _VERSION
    local osName = package.config:sub(1, 1) == "\\" and "Windows" or "Unix-like"
    local currentTime = os.date("%Y-%m-%d %H:%M:%S")
    local luaPath = package.path
    local luaCPath = package.cpath
    local luaGlobalVariables = #(_G)

    local message = string.format("📋 **Informações do Ambiente Lua:**\n" .. "▫️ **Versão do Lua:** %s\n" ..
    "▫️ **Sistema Operacional:** %s\n" .. "▫️ **Data e Hora Atuais:** %s\n" ..
    "▫️ **Caminho dos Módulos (package.path):**\n%s\n" ..
    "▫️ **Caminho das Bibliotecas C (package.cpath):**\n%s\n" ..
    "▫️ **Número de Variáveis Globais (_G):** %d", luaVersion, osName, currentTime, luaPath, luaCPath, luaGlobalVariables)

    local data = kill.sendMessage(chatId, {
        text = message
    }, reply, false)
    return data
end

--- Função principal para executar comandos com base nos parâmetros fornecidos.
--- @param env table Informações da mensagem, dados do comando, envInfo ou demais.
local function main(env)
    local ok, err = pcall(function()
        if type(env) == "table" then
            local chatId = env.chatId
            local isOwner = env.isOwner or false
            local isCmd = env.isCmd or false
            local reply = env.reply or false
            local arg = env.arg
            local command = env.command

            if not isCmd then
                command = env.body or ""
            end

            -- Verifica e executa comandos específicos
            if checkcase(command, "luatest123+@", false, isCmd) or checkcase(command, "lua test 123 +@", false, isCmd) or
                checkcase(command, "LUA TEST 123 +@", false, isCmd) then
                local data = kill.sendMessage(chatId, {
                    text = "✔️ OK!"
                }, reply, false)
                return data
            end

            -- Executa comandos de avaliação de código Lua (apenas para o dono)
            if isOwner and checkcase(command, "evallua", true, isCmd) then
                ---@diagnostic disable-next-line: deprecated
                local func, err = loadstring(arg)
                if func then
                    local success, result = pcall(func)
                    if not success then
                        error("Erro ao executar eval: " .. (result or "desconhecido"))
                    else
                        print(result)
                    end
                else
                    error("Erro ao compilar eval: " .. (err or "desconhecido"))
                end
            end

            -- Envia informações do ambiente Lua (apenas para o dono)
            if isOwner and checkcase(command, "luainfo", false, isCmd) then
                sendLuaEnvironmentInfo(chatId, reply)
            end

            -- Responde a comandos não reconhecidos se permitido
            if isCmd and config.Cases.value then
                local data = kill.sendRaw(chatId, {
                    text = "Esse comando não existe ainda!"
                }, reply, false)
                if not data then
                    print("Erro: kill.sendraw retornou nil!")
                    return nil
                end
                return data
            end
        end
    end)

    -- Tratamento de erros
    if not ok then
        print("Erro:", err)
        error(err)
    end
end

-- Retorna as funções principais para uso externo
return {
    checkcase = checkcase,
    main = main
}
