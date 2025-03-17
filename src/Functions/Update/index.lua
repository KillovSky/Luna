--[[
    ====================================================
    Script: Lua Update Checker
    Descrição: Este script verifica se há atualizações disponíveis para o Projeto Luna.
               Ele compara a versão local (definida no arquivo `package.json`) com a
               versão remota disponível no repositório do GitHub.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Módulos necessários
local json = require("dkjson")
local Indexer = require("Indexer.index")
local io = require("io")
local os = require("os")
local colorfy = Indexer.system_load('colors').colorprint

--- Verifica se há atualizações disponíveis para o Projeto Luna.
--- A função lê o arquivo `package.json` local e compara com a versão remota disponível no repositório do GitHub.
--- @param timeout number Tempo limite (em segundos) para a requisição HTTP. O valor padrão é 10 segundos.
--- @return boolean|string Retorna `true` se não houver atualizações disponíveis. 
--- Retorna uma mensagem formatada com cores indicando a disponibilidade de uma nova versão ou erros encontrados.
local function checkupdates(timeout)
    timeout = timeout or 10  -- Define o timeout padrão como 10 segundos

    local local_pack, err
    local update_message = colorfy('[VERSION] ', 'cyan')  -- Inicia a mensagem de atualização
    local should_update = true

    -- Abre o arquivo `package.json` local
    local file = io.open('package.json', 'r')
    if not file then
        update_message = update_message .. colorfy("Erro ao abrir o arquivo local: " .. (err or "desconhecido"), 'red')
        return update_message
    end

    -- Lê o conteúdo do arquivo
    local content = file:read("*a")
    file:close()

    -- Decodifica o JSON local
    local_pack, err = json.decode(content)
    if not local_pack then
        update_message = update_message .. colorfy("Erro ao decodificar o arquivo local: " .. (err or "desconhecido"), 'red')
        return update_message
    end

    -- Faz a requisição para obter o `package.json` remoto
    local remote_pack
    local command = string.format('curl -s -m %d "https://raw.githubusercontent.com/KillovSky/Luna/main/package.json"', timeout)
    local handle = io.popen(command)
    if not handle then
        update_message = update_message .. colorfy('Erro ao executar o comando curl', 'red')
        return update_message
    end

    -- Lê a resposta da requisição
    local response = handle:read("*a")
    handle:close()

    -- Verifica se a resposta é válida
    if not response or response == "" then
        update_message = update_message .. colorfy('Erro ao verificar a versão remota: resposta vazia ou falha no curl', 'red')
        return update_message
    end

    -- Decodifica o JSON remoto
    remote_pack, err = json.decode(response)
    if not remote_pack or type(remote_pack) ~= "table" then
        update_message = update_message .. colorfy("Erro ao decodificar o JSON remoto: " .. (err or "desconhecido"), 'red')
        return update_message
    end

    -- Compara as versões local e remota
    if local_pack.version == remote_pack.version and
       local_pack.build_date == remote_pack.build_date and
       local_pack.build_name == remote_pack.build_name then
        update_message = update_message .. colorfy('Valeu por me manter atualizada!', 'green')
        should_update = update_message
    else
        update_message = update_message ..
            colorfy('ATUALIZAÇÃO DISPONÍVEL ', 'red') ..
            "→ [" .. colorfy(remote_pack.version, 'magenta') .. " ~ " ..
            colorfy(remote_pack.build_name:upper(), 'blue') .. " ~ " ..
            colorfy(remote_pack.build_date:upper(), 'yellow') .. "] | " ..
            colorfy(remote_pack.homepage, 'green')
    end

    -- Exibe a mensagem de atualização
    print(update_message)
    return should_update
end

-- Retorna a função para uso externo
return {
    checkupdates = checkupdates
}