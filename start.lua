-- Insere a pasta src na package.path para puxar todos os módulos
package.path = package.path .. ";./src/?.lua;./src/?/init.lua"

-- Carrega o módulo principal
local initialize = require("Initialize.index")
