# Sistema de Gerenciamento de Produtos

Sistema Windows Forms para gerenciamento de produtos com banco de dados MySQL.

## 📋 Funcionalidades

- ✅ **Cadastro de Produtos**: Inserir novos produtos
- ✅ **Alteração de Produtos**: Editar informações existentes
- ✅ **Exclusão de Produtos**: Remover produtos do sistema
- ✅ **Consulta de Produtos**: Buscar e visualizar informações
- ✅ **Visualização de Imagens**: Suporte para URLs de imagens dos produtos

## 🛠️ Tecnologias Utilizadas

- C# (.NET Framework 4.7.2)
- Windows Forms
- MySQL 8.0
- ADO.NET (MySql.Data)

## 📦 Campos do Produto

- ID do Produto
- Nome
- Custo Unitário
- Data da Compra
- URL da Imagem
- Quantidade

## ⚙️ Configuração

### Banco de Dados MySQL

Execute o script SQL abaixo para criar a tabela necessária:

```sql
CREATE DATABASE seu_banco;
USE seu_banco;

CREATE TABLE produtos (
    idProdutos INT PRIMARY KEY,
    Nome VARCHAR(200) NOT NULL,
    CustoUnitario DECIMAL(10,2),
    DataCompra DATE,
    Imagem VARCHAR(500),
    Quantidade INT
);
```

### String de Conexão

Edite o arquivo `App.config` e configure sua conexão MySQL:

```xml
<connectionStrings>
  <add name="MySQLConnectionString" 
       connectionString="Server=localhost;Database=seu_banco;Uid=root;Pwd=sua_senha;" 
       providerName="MySql.Data.MySqlClient" />
</connectionStrings>
```

## 🚀 Como Executar

1. Abra o arquivo `GerenciamentoProdutos.sln` no Visual Studio
2. Restaure os pacotes NuGet (clique com botão direito na solução → Restore NuGet Packages)
3. Configure a string de conexão no `App.config`
4. Pressione F5 para executar

## 📸 Interface

O sistema possui duas abas principais:

### Aba Produtos
- Formulário para cadastro/edição/exclusão de produtos
- Botões coloridos e intuitivos (Verde=Inserir, Amarelo=Alterar, Vermelho=Excluir)

### Aba Pesquisar
- Campo de busca por ID
- Visualização de informações do produto
- Exibição da imagem do produto

## 📝 Observações

- As imagens devem ser fornecidas via URL
- O sistema valida conexões com o banco de dados
- Mensagens de feedback para todas as operações

---

**Desenvolvido com ❤️ usando C# e Windows Forms**
