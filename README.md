# Injetor de Mensagens (Extensão)

Uma extensão de bloco de notas poderosa integrada com Autenticação Supabase, projetada para otimizar seu fluxo de trabalho, permitindo salvar notas e injetá-las rapidamente em qualquer campo de texto na web.

## 🚀 Funcionalidades

-   **Sincronização na Nuvem**: Autentique-se com Supabase para salvar suas notas com segurança na nuvem.
-   **Injeção via Menu de Contexto**: Clique com o botão direito em qualquer campo de texto (input/textarea) para inserir instantaneamente uma de suas notas salvas.
-   **Suporte Multi-Navegador**: Compatível com Google Chrome, Edge, Brave e Mozilla Firefox.

## 📦 Instalação (Firefox)

Como este repositório é dedicado à versão Firefox:

1.  Abra o Firefox e navegue até `about:debugging`.
2.  Clique em **Este Firefox** na barra lateral.
3.  Clique em **Carregar Extensão Temporária**.
4.  Navegue até a pasta `firefox_dist/` e selecione o arquivo `manifest.json`.

> **Nota:** Se você deseja instalar permanentemente ou enviar para a loja, use o script de build fornecido.

## 🛠️ Desenvolvimento e Build

Como o Firefox utiliza um formato de manifesto ligeiramente diferente do Chrome (especialmente para envio à loja), este projeto inclui um script auxiliar.

### Pré-requisitos
-   Linux/Mac (ou WSL no Windows)
-   Utilitário `zip` instalado

### Comando de Build

Execute o seguinte comando na raiz do projeto para gerar uma versão pronta para o Firefox:

```bash
./build_firefox.sh
```

Este script irá:
1.  Limpar e recriar o diretório `firefox_dist/`.
2.  Copiar todos os assets necessários.
3.  Usar o `manifest.json` correto.
4.  Criar um arquivo `injetor-de-mensagens-firefox.zip` pronto para upload no Firefox Add-on Developer Hub.

## 📂 Estrutura do Projeto

-   `manifest.json`: Arquivo de configuração da extensão.
-   `background.js`: Gerencia eventos do menu de contexto e lógica de background.
-   `content.js`: Gerencia a injeção de texto nas páginas web.
-   `build_firefox.sh`: Automatiza o processo de build para o Firefox.

## 🔒 Privacidade e Permissões

-   **activeTab**: Para injetar texto na página ativa atual.
-   **storage**: Para salvar notas localmente para acesso rápido.
-   **contextMenus**: Para fornecer a interface do menu de clique direito.
-   **scripting**: Para executar scripts de injeção.
# injetor_de_mensagens-firefox
