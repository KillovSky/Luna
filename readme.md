<p align="center">
    <h1 align="center">Projeto Luna</h1>
    <a href="https://github.com/KillovSky/Luna/blob/main/LICENSE"><img alt="GitHub License" src="https://img.shields.io/github/license/KillovSky/Luna?color=blue&label=License&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna"><img alt="GitHub repo size" src="https://img.shields.io/github/repo-size/KillovSky/Luna?label=Size%20%28With%20.git%20folder%29&style=flat-square"></a>
    <a href="https://api.github.com/repos/KillovSky/Luna/languages"><img alt="GitHub Languages" src="https://img.shields.io/github/languages/count/KillovSky/Luna?label=Code%20Languages&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/blob/main/.github/CHANGELOG.md"><img alt="GitHub Version" src="https://img.shields.io/github/package-json/v/KillovSky/Luna?label=Latest%20Version&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/blob/main/.github/CHANGELOG.md"><img alt="Project Codename" src="https://img.shields.io/github/package-json/build_name/KillovSky/Luna?label=Latest%20Codename"></a>
    <a href="https://github.com/KillovSky/Luna/blob/main/.github/CHANGELOG.md"><img alt="Last Update" src="https://img.shields.io/github/package-json/build_date/KillovSky/Luna?label=Latest%20Update"></a>
    <a href="https://github.com/KillovSky/Luna/commits/main"><img alt="GitHub Commits" src="https://img.shields.io/github/commit-activity/y/KillovSky/Luna?label=Commits&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/stargazers/"><img title="GitHub Stars" src="https://img.shields.io/github/stars/KillovSky/Luna?label=Stars&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/network/members"><img title="GitHub Forks" src="https://img.shields.io/github/forks/KillovSky/Luna?label=Forks&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/watchers"><img title="GitHub Watchers" src="https://img.shields.io/github/watchers/KillovSky/Luna?label=Watchers&style=flat-square"></a>
    <a href="http://isitmaintained.com/project/killovsky/Luna"><img alt="Issue Resolution" src="http://isitmaintained.com/badge/resolution/killovsky/Luna.svg"></a>
    <a href="http://isitmaintained.com/project/killovsky/Luna"><img alt="Open Issues" src="http://isitmaintained.com/badge/open/killovsky/Luna.svg"></a>
    <a href="https://hits.seeyoufarm.com"><img src="https://hits.seeyoufarm.com/api/count/incr/badge.svg?url=https%3A%2F%2Fgithub.com%2FKillovSky%2FLuna&count_bg=%2379C83D&title_bg=%23555555&icon=&icon_color=%23E7E7E7&title=Views&edge_flat=false"/></a>
    <a href="https://github.com/KillovSky/Luna/pulls"><img alt="Pull Requests" src="https://img.shields.io/github/issues-pr/KillovSky/Luna?label=Pull%20Requests&style=flat-square"></a>
    <a href="https://github.com/KillovSky/Luna/graphs/contributors"><img alt="Contributors" src="https://img.shields.io/github/contributors/KillovSky/Luna?label=Contribuidores&style=flat-square"></a>
</p>

# O que é o Projeto Luna?

O **Projeto Luna** é um plugin opcional em Lua para o **Projeto Íris**, projetado para facilitar a implementação de **qualquer funcionalidade** em Lua. Com ele, é possível integrar a Íris e Luna em jogos, mods e outros programas que utilizem Lua, sem a necessidade de modificar o código principal do Projeto Íris ou aprender Node.js (JavaScript). Essa integração expande as possibilidades, permitindo que a Íris seja incorporada em diversas aplicações de diferentes tipos.

---

## Requisitos

Para garantir o funcionamento correto do Projeto Luna, certifique-se de atender aos seguintes requisitos:

### 1. Websocat
Ferramenta essencial para conexões WebSocket. Instale conforme o seu sistema operacional:
   - **Linux**:
     ```bash
     sudo apt install websocat
     ```
   - **macOS**:
     ```bash
     brew install websocat
     ```
   - **Windows**: Faça o download [aqui](https://github.com/vi/websocat/releases).

> **Nota:** Optamos pelo Websocat em vez de módulos como Lua-Websockets devido à falta de atualizações deles e incompatibilidade com versões modernas do Lua.

---

### 2. Git Bash (Windows)
Necessário para execução no Windows. Faça o download e instale por meio do site oficial: [Git for Windows](https://git-scm.com/downloads).

---

### 3. cURL
   - **Windows**: O **curl** já vem incluído no Git Bash.
   - **Linux**:
     ```bash
     sudo apt install curl
     ```
   - **macOS**:
     ```bash
     brew install curl
     ```

---

### 4. Luarocks
Gerenciador de pacotes para Lua. Utilize os comandos abaixo para instalar:
   - **Linux**:
     ```bash
     sudo apt install luarocks
     ```
   - **macOS**:
     ```bash
     brew install luarocks
     ```
   - **Windows**: Consulte as instruções no site oficial: [Luarocks](https://luarocks.org/).
   - **Recomendado - Windows**: Baixe a versão do Lua com LuaRocks incluso [aqui](https://github.com/rjpcomputing/luaforwindows/releases).

---

### 5. dkjson
Biblioteca Lua para manipulação de JSON. Instale utilizando o Luarocks:
```bash
luarocks install dkjson
```

---

### 6. Lua
É necessário ter a versão **5.1 ou superior**. Instale conforme o seu sistema operacional:
   - **Linux**:
     ```bash
     sudo apt install lua5.3
     ```
   - **macOS**:
     ```bash
     brew install lua
     ```
   - **Windows**: Utilize a instalação pré-compilada com LuaRocks incluído. Baixe aqui: [Lua com LuaRocks](https://github.com/rjpcomputing/luaforwindows/releases).

---


### 7. [Projeto Iris](https://github.com/KillovSky/Iris)
- Deve estar instalada e em execução.

---

### 8. Dependências do Projeto Íris
- Instale todas as dependências necessárias do Projeto Íris para assegurar o correto funcionamento da Luna.


---


## Instalação

1. Clone o repositório oficial do Projeto Luna:
   ```bash
   git clone https://github.com/KillovSky/Luna.git
   cd Luna
   ```

2. Instale as dependências:
   - **Usando NPM**:
     Mesmo sendo um projeto Lua, o suporte ao NPM foi incluído para facilitar a execução, especialmente para usuários de Node.js.
     Note que nenhum código JS será executado, pois não existem códigos JS nesse projeto.
     ```bash
     npm install
     ```
   - **Instalação Manual**:
     Verifique as dependências listadas no arquivo `modules.txt` e instale-as individualmente:
     ```bash
     luarocks install <NOME-DA-DEPENDENCIA>
     ```

---

## Execução

Você pode executar o Projeto Luna de duas maneiras:

### 1. Usando NPM
Execute o projeto com o comando:
```bash
npm start
```
Isso iniciará automaticamente o script principal em Lua. 
> **Nota:** Não há Node.js ou JavaScript no código, apenas um atalho configurado para execução via NPM.

---

### 2. Execução Manual
Execute o script principal diretamente utilizando Lua:
```bash
lua start.lua
```

---

## Detalhes Adicionais

### Informações da Versão
- **Codinome**: HORSE
- **Versão**: v1.0.0
- **Estado**: BETA
- **Erros Conhecidos**: Nenhum bug crítico identificado
- **Data de Lançamento**: 16/03/2025
- **Observações**:
  - Embora Lua seja uma linguagem leve e poderosa, ela pode apresentar fragilidades em cenários específicos. Ao modificar o código, tome cuidado para evitar manipulações incorretas de dados ou funções, pois isso pode **interromper a execução forçadamente**.
  - O Projeto Luna está em constante evolução, com futuras atualizações prometendo maior robustez e novas funcionalidades.
  - Erros de conexão com o socket não fecharão o projeto, ele tentará reconectar, mas caso a senha ou algum dado esteja incorreto, você pode precisar fechar manualmente e ajustar as configurações para então tentar novamente.

---

## Desenvolvimento Futuro

Estarei trabalhando em novas funcionalidades e atualizações tanto para o Projeto Íris quanto para o Projeto Luna, e eventualmente em versões para outras linguagens de programação. Fique atento às atualizações e acompanhe as redes sociais para mais informações!

Agradecemos pelo seu apoio! Juntos, construímos um ecossistema open-source mais forte. ❤️