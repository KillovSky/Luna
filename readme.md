# Luna

Plugin em Lua para a [Iris](https://github.com/KillovSky/Iris) 2.0. Roda em um processo separado e usa os recursos da Iris pela rede: recebe as mensagens por Socket.IO e age pela API REST. Não é preciso alterar o código da Iris.

## Requisitos

- Lua 5.3 ou superior com `luasocket`, `luasec` e `dkjson`.
- Iris 2.0 em execução, com o plugin `iris/terminal` ativo (porta HTTP 3000 por padrão).

## Instalação

1. Em `settings/config.json`, preencha `commands.owners` com o seu número (DDI e DDD, só dígitos).
2. Informe a senha da Iris (`secretKey`) pela variável `IRIS_PASSWORD`. Se o usuário não for `User`, defina também `IRIS_USERNAME`.
3. Instale e execute:

```bash
export IRIS_PASSWORD='sua-senha'
luarocks install luasocket && luarocks install luasec && luarocks install dkjson
lua start.lua
```

Envie `!luaping` em um chat para testar.

## Comandos

| Comando | O que faz |
|---|---|
| `!luamenu` | Lista os comandos |
| `!luaping` | Reage e responde |
| `!luainfo` | Versão e memória do Lua (dono) |
| `!luaenv` | Mostra os dados da mensagem |
| `!luagrupo` | Resumo do grupo |
| `!luaapi <ação> {json}` | Qualquer ação do catálogo (dono) |
| `!evallua <código>` | Executa código (dono, `permissions.eval`) |

Os comandos de dono exigem que o remetente esteja em `commands.owners`. Em grupos que usam LID, cadastre o número do LID (veja `senderId` em `!luaenv`).

## Criando um comando

```lua
-- src/commands/general.lua
commands.register("ola", function(client, message)
    client:reply(message, "Olá, " .. message.senderName .. "!")
end)
```

Qualquer recurso da Iris é uma chamada do catálogo:

```lua
client:api("presence", { chatId = message.chatId, presence = "composing" })
```

As ações, os campos de cada mensagem e as opções de configuração estão em [docs/PARAMETROS.md](docs/PARAMETROS.md). O funcionamento da conexão está em [docs/PROTOCOLO.md](docs/PROTOCOLO.md).

## Segurança

- Ações que alteram grupos, contas ou configuração ficam bloqueadas até `permissions.admin`.
- `permissions.exec` libera um shell **no servidor da Iris**; `permissions.eval` libera a execução de código na máquina do plugin. Ligue somente se precisar.
- Fora de `localhost`, use HTTPS.

## Estrutura

```
start.lua            ponto de entrada
src/app.lua          ciclo de vida
src/iris/            configuração, cliente REST, WebSocket, eventos e mensagem
src/commands/        registro e comandos
settings/            configuração e catálogo de ações
docs/                referência
```

## Limitações

- As mensagens são tratadas uma por vez. Um comando com mais de 60 s faz a Iris derrubar a conexão.
- Com HTTPS, o LuaSec valida a cadeia do certificado, mas não o nome do host.

## Licença

MIT. Veja [LICENSE](LICENSE).
