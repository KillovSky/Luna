--[[
    ====================================================
    Script: Lua WebSockets and Connections
    Descrição: Este script conecta-se a um WebSocket, realiza a autenticação básica
               e processa as mensagens recebidas. Ele também verifica atualizações
               periodicamente e executa comandos ou funções com base nas mensagens.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Módulos necessários
local base64 = require "base64"
local io = require "io"
local os = require "os"
local json = require "dkjson"
local Indexer = require "Indexer.index"

-- Carrega as configurações de login
local login_settings = Indexer.load_settings()

-- Codifica as credenciais em base64 para autenticação básica
local credentials = login_settings["Auth"]["value"]["username"] .. ":" .. login_settings["Auth"]["value"]["password"]
local credentials_encoded = base64.encode(credentials)

-- Configura os headers de autenticação
local headers = "Authorization: Basic " .. credentials_encoded

-- Comando para executar o websocat com autenticação e conexão insegura (sem verificação de certificado)
local command = string.format('websocat "%s" --header "%s" --insecure', login_settings["WebSocket"]["value"], headers)

--- Processa as mensagens recebidas do WebSocket.
--- @param line string A linha de mensagem recebida do WebSocket.
local function process_message(line)
    local colorfy = Indexer.system_load('colors').colorprint  -- Função para imprimir mensagens coloridas
    local data, err = json.decode(line)  -- Decodifica a mensagem JSON

    if not data then
        print("Erro ao decodificar JSON: ", err)
        return
    end

    -- Verifica se a mensagem contém 'printerMessage'
    if data.printerMessage then
        print(data.printerMessage)

    -- Verifica se é um comando (legado)
    elseif data.isCmd then
        if data.isCmd == true then
            print(colorfy("[LEGACY MODE ~ COMANDO]", "red"), data.command)
        else
            print(colorfy("[LEGACY MODE ~ MENSAGEM]", "red"), data.body)
        end

    -- Verifica se é a mensagem inicial
    elseif data.startlog then
        print(colorfy("Conexão realizada com sucesso, aguardando mensagens...", "green"))

    -- Verifica se não é uma mensagem do WhatsApp ou tipo desconhecido
    elseif not data.startlog then
        print(colorfy("Unknown Response:", "red"), data)
    end

    -- Executa a função para comando
    Indexer.system_load(data).main(data)
end

-- Executa o comando websocat usando io.popen
local handle = io.popen(command)
if not handle then
    print("Falha ao executar websocat")
    return
end

-- Executa a verificação de atualização e configura variáveis para controle do tempo de atualização
Indexer.system_load('update').checkupdates()
local last_check_time = os.time()  -- Armazena o último momento de verificação
local update_interval = login_settings["UpdateInterval"]["value"]  -- Intervalo de verificação de atualizações

-- Loop principal para processar mensagens do WebSocket
while true do
    -- Processa mensagens do WebSocket
    local line = handle:read("*l")
    if line then
        process_message(line)
    end

    -- Verifica se é hora de executar a função de atualização
    local current_time = os.time()
    if current_time >= last_check_time + update_interval then
        Indexer.system_load('update').checkupdates()  -- Executa a função de atualização
        last_check_time = current_time  -- Atualiza o último momento de verificação
    end

    -- Adiciona um pequeno delay para evitar uso excessivo da CPU
    os.execute("sleep 1")
end

-- Fecha o handle do processo (normalmente é impossivel chegar a esse ponto)
handle:close()