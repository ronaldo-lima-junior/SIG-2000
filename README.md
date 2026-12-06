# SIG-2000

Aplicação desktop desenvolvida em Delphi para integração de pedidos de uma plataforma externa com um banco de dados Firebird. O projeto contempla importação de pedidos, controle de estoque, gerenciamento de clientes e produtos, histórico de tentativas de integração e movimentações de estoque.

## Tecnologias

- **Delphi 10.2 Tokyo** — linguagem e ambiente de desenvolvimento.
- **Firebird 4** — banco de dados relacional.
- **FireDAC** — acesso ao banco de dados.
- **VCL** — interface gráfica.
- **DummyJSON API** — serviço externo utilizado para simular a origem dos pedidos.
- **System.JSON** — processamento das respostas JSON.
- **THTTPClient** — comunicação HTTP com a API.

## Funcionalidades

### Integração de pedidos

- Consulta e importação de pedidos da API DummyJSON.
- Validação da existência de clientes e produtos no cadastro local.
- Verificação de pedidos já importados.
- Validação da disponibilidade de estoque.
- Registro do pedido e de seus respectivos itens.
- Reserva de estoque durante a importação.
- Histórico de tentativas de integração.
- Reprocessamento de integrações com criação de uma nova tentativa, preservando o histórico anterior.
- Renovação do token de autenticação quando necessário.

### Gerenciamento de cadastros

- Consulta e manutenção de clientes.
- Consulta e manutenção de produtos.
- Associação dos produtos aos seus respectivos identificadores na plataforma externa.

### Controle de estoque

- Consulta de saldo físico e reservado.
- Registro de movimentações manuais de entrada e saída.
- Validação de disponibilidade antes de realizar saídas.
- Histórico de movimentações com registro de quantidade, data, tipo e motivo.

### Consulta de pedidos

- Listagem de pedidos importados.
- Pesquisa por identificador, código da plataforma e cliente.
- Consulta detalhada dos pedidos e seus itens.
- Visualização do histórico de integração.

## Arquitetura

O projeto utiliza uma organização baseada na separação de responsabilidades, com referências aos princípios de Clean Code, SOLID e Clean Architecture.

A comunicação entre as camadas segue o fluxo:

```text
Form
  |
  v
Service
  |
  v
Repository
  |
  v
Firebird
```

A estrutura de diretórios está organizada da seguinte maneira:

```text
src/
├── application/
│   ├── entities/
│   ├── exceptions/
│   └── interfaces/
│
├── infrastructure/
│   ├── config/
│   ├── database/
│   ├── providers/
│   │   └── order/
│   ├── repositories/
│   └── services/
│
└── client/
```

### Responsabilidades das camadas

| Camada | Responsabilidade |
|---|---|
| `client` | Interface gráfica e interação com o usuário. |
| `application` | Entidades, contratos e exceções da aplicação. |
| `infrastructure` | Implementações de acesso a dados, serviços, configurações e integrações externas. |

**Services:** concentram os fluxos de aplicação e as regras de negócio.

**Repositories:** abstraem o acesso aos dados e executam operações de persistência.

**Providers:** encapsulam a comunicação com serviços externos, incluindo autenticação, requisições HTTP e interpretação das respostas.

**Composition Root:** centraliza a criação dos objetos concretos e a injeção de suas dependências.

## Banco de dados

O banco de dados utilizado é o Firebird 4.

O script de estrutura inicial está localizado em:

```text
src/utils/sql/01_estrutura.sql
```

O script contém a definição das tabelas, relacionamentos e generators utilizados pela aplicação.

### Principais entidades

| Entidade | Descrição |
|---|---|
| `CLIENTE` | Cadastro de clientes. |
| `PRODUTO` | Cadastro de produtos. |
| `ESTOQUE` | Controle de quantidade física e reservada. |
| `PEDIDO` | Cabeçalho dos pedidos importados. |
| `PEDIDO_ITEM` | Produtos e quantidades de cada pedido. |
| `TENTATIVA_INTEGRACAO` | Histórico das tentativas de importação. |
| `MOVIMENTO_ESTOQUE` | Histórico de movimentações manuais de estoque. |

### Transações e concorrência

As operações que envolvem múltiplas alterações no banco utilizam transações para garantir a consistência dos dados.

Na importação de pedidos, o registro do pedido, seus itens e as respectivas reservas de estoque são tratados dentro da mesma transação.

Nas movimentações de estoque, a leitura e a atualização dos saldos são realizadas com controle de bloqueio, evitando que operações concorrentes utilizem informações desatualizadas.

## Integração com a DummyJSON

A aplicação utiliza a API DummyJSON para simular uma plataforma externa de pedidos.

Documentação: https://dummyjson.com/docs

Principais recursos utilizados:

| Recurso | Endpoint |
|---|---|
| Autenticação | `POST /auth/login` |
| Renovação de token | `POST /auth/refresh` |
| Consulta de pedidos | `/carts/{id}` |
| Consulta de usuário | `/users/{id}` |

O provider é responsável por centralizar as requisições, autenticação, tratamento das respostas HTTP e conversão dos dados recebidos para as estruturas utilizadas pela aplicação.

## Configuração e execução

### Pré-requisitos

- Delphi 10.2 Tokyo.
- Firebird 4 instalado e configurado.
- Driver Firebird disponível para o FireDAC.
- Banco de dados criado e acessível pela aplicação.
- Acesso à internet para comunicação com a DummyJSON.

### Configuração do banco de dados

A aplicação utiliza um arquivo INI para armazenar as configurações de conexão com o banco de dados Firebird.

O arquivo deve estar localizado no mesmo diretório do executável, com o nome:

```text
app.ini
```

Estrutura esperada:

```ini
[Database]
Server=127.0.0.1
Port=3050
Path=C:IG-2000\db\DATABASE.FDB
User=SYSDBA
Password=masterkey
CharacterSet=UTF8
ClientLibrary=.\fbclient.dll

[Api]
BaseUrl=https://dummyjson.com
Username=emilys
Password=emilyspass
```

#### Parâmetros

| Parâmetro | Descrição |
|---|---|
| `Server` | Endereço do servidor Firebird. |
| `Port` | Porta de conexão do Firebird. O padrão é `3050`. |
| `Path` | Caminho do arquivo do banco de dados no servidor. |
| `User` | Usuário utilizado para autenticação no banco. |
| `Password` | Senha do usuário do banco de dados. |
| `CharacterSet` | Conjunto de caracteres utilizado na conexão. |
| `ClientLibrary` | DLL para conexão com o Firebird. |

**Importante:** substitua os valores de exemplo pelos dados do ambiente de execução. O arquivo INI não deve ser versionado com credenciais reais.

### Preparação do banco

1. Crie um banco de dados Firebird 4.
2. Execute o script `src/utils/sql/01_estrutura.sql`.
3. Crie o arquivo `app.ini` no diretório do executável.
4. Configure os parâmetros de conexão conforme o ambiente.
5. Verifique se o usuário configurado possui as permissões necessárias para consultar e modificar as tabelas.

### Execução

1. Abra o projeto no Delphi 10.2 Tokyo.
2. Verifique se o arquivo INI está configurado corretamente.
3. Verifique se o servidor Firebird está em execução e acessível.
4. Compile a aplicação.
5. Execute o projeto.

### Segurança

- Não versione arquivos INI contendo credenciais reais.
- Utilize um usuário específico para a aplicação, com permissões adequadas.
- Evite utilizar o usuário administrativo `SYSDBA` em ambientes de produção.
- Mantenha as credenciais protegidas e restrinja o acesso ao arquivo INI.
---

### Preparação do banco

1. Crie um banco de dados Firebird 4.
2. Execute o script `src/utils/sql/01_estrutura.sql`.
3. Configure os dados de conexão utilizados pela aplicação no arquivo INI correspondente.
4. Verifique se o usuário configurado possui as permissões necessárias para consultar e modificar as tabelas.

### Execução

1. Abra o projeto no Delphi 10.2 Tokyo.
2. Verifique as configurações de conexão com o Firebird.
3. Compile a aplicação.
4. Execute o projeto.

## Tratamento de erros

A aplicação utiliza exceções específicas para representar situações de negócio e falhas de integração.

Entre os cenários tratados estão:

- Pedido já importado.
- Pedido não encontrado na plataforma externa.
- Falha de autenticação.
- Falha de comunicação com a API.
- Cliente ou produto inexistente no cadastro local.
- Estoque insuficiente.
- Falha na gravação dos dados.

As tentativas de integração possuem status próprios, permitindo identificar o resultado de cada processamento e manter o histórico das operações.
