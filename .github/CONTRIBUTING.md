## 🚀 Guia de Contribuição para o Projeto Luna

Estamos felizes que você deseja contribuir para o Projeto Luna! Este guia irá ajudá-lo a entender como fazer uma pull request para o repositório. Agradecemos muito pela sua participação!

### 📚 Passos para Contribuir

1. **Fork do Repositório**
   - Clique no botão "Fork" no canto superior direito da página inicial do Projeto Luna no GitHub para criar uma cópia do repositório na sua conta.
   - Você também pode fazer uma Fork [clicando aqui](https://github.com/KillovSky/Luna/fork).

2. **Clone o SEU Repositório**
   - Abra o terminal.
   - Clone o repositório em sua máquina local com o comando:
     ```bash
     git clone https://github.com/SEU_USUÁRIO/Luna.git
     ```
   - Substitua `SEU_USUÁRIO` pelo seu nome de usuário do GitHub.

3. **Crie uma Branch**
   - Crie uma nova branch para sua contribuição com o comando:
     ```bash
     git checkout -b nome-da-sua-branch
     ```
   - Dê um nome descritivo para sua branch, por exemplo, `nova-feature` ou `correcao-bug`.

4. **Faça Suas Alterações**
   - Realize as alterações e adições necessárias no código.
   - Mantenha o código limpo e siga as diretrizes do projeto.

5. **Commit das Alterações**
   - Adicione suas alterações ao commit com:
     ```bash
     git add .
     git commit -m "Descrição CURTA das suas alterações"
     ```

6. **Push das Alterações**
   - Envie suas alterações para o seu repositório no GitHub com:
     ```bash
     git push origin nome-da-sua-branch
     ```

7. **Crie uma Pull Request**
   - Volte para a página do Projeto Luna no GitHub e clique em "Pull Requests".
   - Clique no botão "Compare & pull request".

8. **Descreva sua Pull Request**
   - Forneça uma descrição DETALHADA do que você fez e por que as alterações são necessárias.

9. **Revisão e Merge**
   - Após a análise por parte de @KillovSky, suas alterações serão mescladas no repositório principal, caso sejam aprovadas.

### ✨ Dicas para uma Boa Pull Request

- Mantenha a Pull Request focada em uma única tarefa ou correção.
- Forneça uma descrição clara e detalhada do que foi feito.
- Mantenha seu código limpo e siga as diretrizes do projeto, incluindo comentários claros e concisos.
- Certifique-se de que os testes foram realizados e que a Pull Request está funcional.
- Inclua diálogos em todos os idiomas suportados, utilizando ferramentas de tradução, mas verifique se o texto traduzido faz sentido.
- Melhorias pequenas podem ser adiadas para serem enviadas junto com correções maiores.
- Em caso de dúvidas, visite nossas [redes sociais](https://linktr.ee/killovsky) para obter ajuda com sua Pull Request.
- Alterações menores, como adições de poucos diálogos, podem ter sua Pull Request negada ou atrasada se não forem urgentes ou essenciais.
- Para edições de idiomas, prefira incluir um número significativo de diálogos em vez de poucos. Isso aumenta a relevância da contribuição.
- Esse guia futuramente será transferido para a Wiki própria do Projeto Luna!

---

### 🛠️ Instalação de Dependências com LuaRocks

Para instalar as dependências necessárias para o projeto, siga os passos abaixo:

1. **Instale o LuaRocks** (se ainda não tiver instalado):
   - No Linux:
     ```bash
     sudo apt-get install luarocks
     ```
   - No macOS (com Homebrew):
     ```bash
     brew install luarocks
     ```
   - No Windows, siga as instruções no site oficial: [LuaRocks](https://luarocks.org/).

2. **Instale as dependências do projeto**:
   - Navegue até a pasta do projeto:
     ```bash
     cd Luna
     ```
   - Instale as dependências listadas no arquivo `rockspec` ou manualmente com:
     ```bash
     luarocks install nome-da-dependencia
     ```

3. **Documente os módulos**
   - Escreva o nome dos módulos no arquivo `modules.txt` e, na descrição de sua atualização, inclua os passos realizados. Assim, os testes serão executados mais rapidamente, e as melhorias poderão ser implementadas de forma mais ágil.

---

### ❤️ Obrigado por contribuir! ❤️

Sua contribuição é muito importante para o crescimento e sucesso do Projeto Luna. Se tiver dúvidas ou precisar de ajuda, não hesite em entrar em contato conosco através das nossas redes sociais ou abrindo uma issue no repositório.

---

### 🆘 Links Úteis:
- [Repositório do Projeto Luna](https://github.com/KillovSky/Luna)
- [Documentação do LuaRocks](https://luarocks.org/)
- [Redes Sociais de KillovSky](https://linktr.ee/killovsky)