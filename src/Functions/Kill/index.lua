--[[
    ====================================================
    Script: Lua Message Handler
    Descrição: Este script gerencia o envio de mensagens via requisições HTTP POST,
               utilizando cURL para enviar dados em formato JSON. Ele também valida
               parâmetros e fornece funções para enviar mensagens personalizadas.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Módulos necessários
local json = require("dkjson")
local Indexer = require("Indexer.index")
local config = Indexer.load_settings()

--- Valida os parâmetros necessários para o envio de mensagens.
--- @param chatid string|nil O ID do chat.
--- @param msg table|nil A mensagem a ser enviada.
--- @param code any Código opcional.
--- @return boolean Retorna `true` se os parâmetros forem válidos, caso contrário, `false`.
local function validate_params(chatid, msg, code)
    if chatid and msg then
        if type(chatid) ~= "string" then
            print("Parâmetro inválido: chatid deve ser uma string.")
            return false
        end
        if type(msg) ~= "table" then
            print("Parâmetro inválido: msg deve ser uma tabela.")
            return false
        end
        return true
    end

    if chatid and code then
        if type(chatid) ~= "string" then
            print("Parâmetro inválido: chatid deve ser uma string.")
            return false
        end
        if type(code) == "boolean" then
            print("Parâmetro inválido: code não pode ser um boolean.")
            return false
        end
        return true
    end

    print("Parâmetros inválidos: chatid e msg devem existir, ou chatid e code devem existir (code não pode ser boolean).")
    return false
end

--- Envia uma requisição POST usando curl via io.popen.
--- @param url string A URL do servidor e o endpoint.
--- @param data table Dados a serem enviados no corpo da requisição POST.
--- @return table|nil Resposta da requisição ou nil em caso de erro.
--- @return string|nil Mensagem de erro, se houver.
local function postMessage(url, data)
    if type(data) ~= "table" then
        return nil, "Dados devem ser uma tabela"
    end

    local json_data, err = json.encode(data)
    if not json_data then
        return nil, "Erro ao codificar JSON: " .. (err or "desconhecido")
    end

    local command = string.format('curl -s --insecure --max-time 60 -X POST -H "Content-Type: application/json" -d @- %s', url)

    local handle = io.popen(command, "w")
    if not handle then
        return nil, "Falha ao abrir o processo curl para escrita"
    end

    handle:write(json_data)
    handle:close()

    return json_data
end

--- Envia uma mensagem personalizada via requisição POST.
--- @param chatid string ID do chat.
--- @param msg table Mensagem a ser enviada, funciona de maneira semelhante ao Baileys.
--- @param quoted string|nil Mensagem a ser citada.
--- @param code string Código JavaScript a ser executado.
--- @return table|nil Resposta da requisição.
--- @return string|nil Mensagem de erro, se houver.
local function sendRaw(chatid, msg, quoted, code)
    if not validate_params(chatid, msg, code) then
        return nil, "Parâmetros inválidos: chatid deve ser string, msg deve ser tabela, code deve ser string."
    end

    local post_data = {
        username = config["Auth"]["value"]["username"],
        password = config["Auth"]["value"]["password"],
        code = code,
        chatId = chatid,
        quoted = quoted or "",
        message = msg
    }

    local url = config["PostRequest"]["value"]

    local data, err = postMessage(url, post_data)
    if err then
        return nil, "Erro ao enviar mensagem: " .. err
    end

    return data, nil
end

--- Interface simples para enviar uma mensagem via requisição POST.
--- @param chatid string ID do chat.
--- @param msg table Object da mensagem, funciona de maneira semelhante ao Baileys.
--- @param quoted string|nil Mensagem a ser citada.
--- @param code string Código JavaScript a ser executado.
--- @return table|nil Resposta da requisição.
--- @return string|nil Mensagem de erro, se houver.
local function sendMessage(chatid, msg, quoted, code)
    if not validate_params(chatid, msg, code) then
        return nil, "Parâmetros inválidos: chatid deve ser string, msg deve ser tabela, code deve ser string."
    end

    local data, err = sendRaw(chatid, msg, quoted, code)
    if err then
        return nil, err
    end

    return data, nil
end

-- Retorna as funções principais para uso externo
return {
    postMessage = postMessage,
    sendRaw = sendRaw,
    sendMessage = sendMessage,
    validateMessage = validate_params,
}