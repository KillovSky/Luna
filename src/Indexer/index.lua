--[[
    ====================================================
    Script: Lua Module Loader
    Descrição: Este módulo permite o carregamento dinâmico de funções e comandos
               de forma modular, utilizando arquivos JSON para configurações e symlinks.
               Ele suporta a busca por comandos em diretórios específicos e a resolução
               de aliases definidos em um arquivo de symlinks.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Importa os módulos necessários
local json = require 'dkjson'

-- Constantes para os caminhos
local CURRENT_DIR = '.'  -- Diretório atual
local SYMLINKS_PATH = CURRENT_DIR .. '/src/Settings/symlinks.json'
local FUNCTIONS_DIR = CURRENT_DIR .. '/src/Functions'
local COMMANDS_DIR = CURRENT_DIR .. '/src/Commands'
local CONFIG_PATH = CURRENT_DIR .. '/src/Settings/config.json'
local DEFAULT_COMMAND = 'Cases'
local DEFAULT_FUNCTION = 'Fallback'

-- Cache para configurações e symlinks
local config = nil
local symlinks = nil

--- Verifica se um arquivo ou diretório existe.
--- @param path string Caminho do arquivo ou diretório.
--- @return boolean Verdadeiro se o arquivo ou diretório existir, falso caso contrário.
local function exists(path)
    local file = io.open(path, 'r')
    if file then
        file:close()
        return true
    end
    return false
end

--- Verifica se um caminho é um diretório.
--- @param path string Caminho do diretório.
--- @return boolean Verdadeiro se for um diretório, falso caso contrário.
local function is_directory(path)
    if not path then
        return false
    end

    -- Comando para Git Bash
    local command = 'bash -c \'if [ -d "' .. path .. '" ]; then echo "true"; fi\''
    local handle = io.popen(command)
    if not handle then
        return false
    end

    local result = handle:read('*a')
    handle:close()

    return result:match('true') ~= nil
end

--- Carrega as configurações de um arquivo JSON.
--- @return table Configurações carregadas do arquivo JSON.
local function load_settings()
    if config then
        return config
    end

    local file, err = io.open(CONFIG_PATH, 'r')
    if not file then
        error("Arquivo de configuração não encontrado: " .. CONFIG_PATH .. "\n" .. err)
    end

    local content = file:read('*a')
    file:close()

    config = json.decode(content) or {}
    return config
end

--- Carrega o arquivo JSON de symlinks.
--- @return table O conteúdo do arquivo symlinks como uma tabela.
local function load_symlinks()
    if symlinks then
        return symlinks
    end

    local file, err = io.open(SYMLINKS_PATH, 'r')
    if not file then
        error("Arquivo de symlinks não encontrado: " .. SYMLINKS_PATH .. "\n" .. err)
    end

    local content = file:read('*a')
    file:close()

    symlinks = json.decode(content) or {}
    return symlinks
end

--- Recupera um comando pelo seu alias no arquivo 'symlinks.json' ou pelos nomes das pastas.
--- Geralmente localizado em '/src/functions' ou '/src/commands'.
--- @param data string|table Dados da mensagem, que podem ser uma string ou uma tabela.
--- @return table|nil O módulo de comando correspondente ou nil se houver um erro.
local function system_load(data)
    local command_name = DEFAULT_COMMAND

    if type(data) == 'string' then
        command_name = data:lower()
    elseif type(data) == 'table' then
        command_name = (data.command or DEFAULT_COMMAND):lower()
    end

    local command_places = load_symlinks()

    if type(command_places) ~= 'table' then
        error("O conteúdo do arquivo JSON de symlinks não é uma tabela válida.")
    end

    local command_folder = nil

    -- Verifica se o comando existe diretamente nos diretórios de comandos ou funções
    if is_directory(COMMANDS_DIR .. '/' .. command_name) then
        command_folder = COMMANDS_DIR .. '/' .. command_name
    elseif is_directory(FUNCTIONS_DIR .. '/' .. command_name) then
        command_folder = FUNCTIONS_DIR .. '/' .. command_name
    else
        -- Verifica nos symlinks
        for _, v in pairs(command_places) do
            if v.alias and type(v.alias) == 'table' then
                for _, alias in ipairs(v.alias) do
                    if alias == command_name then
                        command_folder = CURRENT_DIR .. '/' .. v.place
                        break
                    end
                end
            end
            if command_folder then break end
        end
    end

    -- Define o diretório padrão se não encontrado
    if not command_folder then
        -- Verifica se a chave 'isCmd' existe e usa o valor adequado
        if data.isCmd ~= nil then
            -- Usa COMMANDS_DIR se isCmd existir
            command_folder = COMMANDS_DIR .. '/' .. DEFAULT_COMMAND
        else
            -- Usa FUNCTIONS_DIR se isCmd não existir
            command_folder = FUNCTIONS_DIR .. '/' .. DEFAULT_FUNCTION
        end
    end

    local command_path = command_folder .. '/index.lua'

    if exists(command_path) then
        local module = dofile(command_path)
        local functions_data = {}

        for name, func in pairs(module) do
            if type(func) == 'function' then
                functions_data[name] = func
            end
        end

        return functions_data
    else
        error("Arquivo do módulo não encontrado em " .. command_path)
    end
end

-- Carrega a configuração JSON ao iniciar
load_settings()

-- Retorna a função principal para uso externo
return {
    system_load = system_load,
    load_settings = load_settings,
    load_symlinks = load_symlinks
}