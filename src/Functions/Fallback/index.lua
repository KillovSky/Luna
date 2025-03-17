-- Módulo de fallback onde caem as requisições que não têm função projetada.

--- Função default para caso alguma requisição não registrada caia aqui.
local function main(data)
    return false
end

-- Retorna a função principal para uso externo
return {
    main = main
}