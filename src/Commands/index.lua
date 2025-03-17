--[[
    ====================================================
    Script: Lua Circle
    Descrição: Este script redireciona os comandos para a pasta que deveriam estar,
               Caso caiam nesse local por alguma razão.
    Autor: KillovSky
    Versão: 1.0
    Data: 16/03/2025
    ====================================================
--]]

-- Importa o módulo de comandos
local commands = require 'src.Commands.Cases.index'

-- Função principal para redirecionar a execução para o módulo de comandos.
--- @param env table Informações da mensagem, dados do comando, envInfo ou demais.
local function main(env)
    -- Executa a função principal do módulo de comandos
    commands.main(env)
end

-- Retorna o módulo
return {
    main = main
}